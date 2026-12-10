# Dev environment covering every tool referenced by this dotfiles repo.
#
# Usage:
#   nix develop            # enter a shell with everything
#   nix build .#waybind    # build the GitHub-only tools individually
#
{
  description = "Tooling referenced by ~mehdix's dotfiles";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

  outputs = { self, nixpkgs }:
    let
      # All tooling here is Linux-only (Wayland/X11 session stack).
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forAllSystems = nixpkgs.lib.genAttrs systems;

      tooling = final: prev: {
        # Key remapper for .config/waybind/config.yml (not in nixpkgs)
        waybind = final.stdenv.mkDerivation {
          pname = "waybind";
          version = "2020-12-25";
          src = final.fetchzip {
            url = "https://github.com/arnarg/waybind/archive/f3520718d75460a045ea4eb0984b5800fc02a46f.tar.gz";
            hash = "sha256-KlLcYBd6Xfvwx4CId5iOrBaOSDr6aokpADNX35s32+U=";
          };
          nativeBuildInputs = [ final.go ];
          buildPhase = ''
            runHook preBuild
            export GOCACHE=$TMPDIR/go-cache GOFLAGS="-mod=vendor"
            go build -o waybind ./src
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            install -Dm755 waybind -t $out/bin
            runHook postInstall
          '';
        };

        # swayidle DBus-inhibit helper for Firefox/Chromium video playback
        # (started as `idlehint` by the swayidle block in .config/sway/config)
        idlehack = final.stdenv.mkDerivation {
          pname = "idlehack";
          version = "2025-04-21";
          src = final.fetchzip {
            url = "https://github.com/loops/idlehack/archive/4f7c11a56cfc4346fee6f710419122b460ed65a4.tar.gz";
            hash = "sha256-6s32IGWPjka3g+fOnvXwQyUNjYrYqMLbuJzeVSlfrhc=";
          };
          nativeBuildInputs = [ final.cmake final.pkg-config ];
          buildInputs = [ final.dbus final.systemd final.libx11 ];
          # Upstream installs a systemd unit into /etc; keep the binaries only.
          installPhase = ''
            runHook preInstall
            install -Dm755 idlehack -t $out/bin
            install -Dm755 $src/swayidle-inhibit -t $out/bin
            runHook postInstall
          '';
        };
      };

      tools = pkgs: with pkgs; [
        # --- shells & prompt (.bashrc, .zshrc, .profile, .env, ~/.local/bin/prompt)
        bash
        zsh
        bash-completion # dynamic completion loader in .bashrc
        ncurses # tput, used to colour PS1
        git
        gnupg # gpg-connect-agent in .env
        openssh # ssh-agent / ssh-add in .env
        wget # `mirror` alias in .env

        # --- navigation & search (shell configs)
        fzf
        broot
        jq # used by ~/.local/bin/any_position_wrapper.sh

        # --- editors & terminals
        vim # EDITOR in .profile, .vimrc
        foot # $term in .config/sway/config
        w3m # BROWSER in .profile

        # --- Wayland session (.config/sway, kanshi, waybind, i3status)
        sway # provides swaymsg, swaybar and swaynag
        swayidle
        swaylock
        kanshi
        i3status # status bar (wrapped by any_position_wrapper.sh)
        alsa-utils # amixer: `volume master` module in i3status config
        grim # screenshots
        slurp # region selection
        wl-clipboard # wl-copy
        playerctl # swayidle before-sleep hook
        wmenu # wmenu-run: $menu in sway config
        fuzzel # $mod+x launcher
        # Screen recording. wf-recorder was dropped: it needs the deprecated
        # wlr-screencopy-unstable-v1 protocol, which sway 1.12 no longer serves.
        wl-screenrec
        idlehack # swayidle video-inhibit (built from GitHub above)
        waybind # key remapper (built from GitHub above)
        dbus # dbus-update-activation-environment in .config/sway/xdpw

        # --- X11 sessions (.xinitrc); plasma's startplasma-x11 has no
        # nixpkgs package, so it is intentionally omitted.
        i3
        openbox
        xfce4-session

        # --- mail (mutt, mbsync systemd units, sendemail in .gitconfig)
        mutt
        isync # provides mbsync
        syncthing

        # --- openers (xdg-open / xdg-user-dir in sway config)
        xdg-utils
        firefox
        aerc
        amfora

        # --- misc
        python3
        kubectl # ~/.local/bin/kill-kube-ns
      ];
    in
    {
      packages = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; overlays = [ tooling ]; };
        in
        {
          default = pkgs.buildEnv {
            name = "dotfiles-tools";
            paths = tools pkgs;
          };
          inherit (pkgs) waybind idlehack;
        });

      devShells = forAllSystems (system:
        let
          pkgs = import nixpkgs { inherit system; overlays = [ tooling ]; };
        in
        {
          default = pkgs.mkShell { packages = tools pkgs; };
        });
    };
}
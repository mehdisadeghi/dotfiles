# bash and sh login shells read /etc/profile natively; only zsh skips it
[ -n "$ZSH_VERSION" ] && . /etc/profile
# Warn if .bash_profile exists (since it will prevent loading .profile)
[ -n "$BASH_VERSION" -a -f ~/.bash_profile ] && echo WARN: .bash_profile exists

export ENV=~/.env
export LANG=C.UTF-8
export LC_TIME=C
export EDITOR=vim
export BROWSER=w3m

export HOSTNAME=${HOSTNAME:-$(hostname -s)}
export PLATFORM=$(uname | tr '[:upper:]' '[:lower:]')
export ARCH=$(uname -m)

CPUS=$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 1)
export MAKEFLAGS=-j$CPUS
export CFLAGS="-O2 -pipe -march=native"
export CXXFLAGS="$CFLAGS"

export GOPATH=~/.local/share/go
export VOLTA_HOME=~/.volta

# The order is deliberate
PATH=/opt/local/bin:$PATH
PATH=/opt/local/sbin:$PATH
PATH=~/.cargo/bin:$PATH
PATH=$GOPATH/bin:$PATH
PATH=$VOLTA_HOME/bin:$PATH
PATH=~/.local/bin:$PATH
PATH=~/.local/bin/$ARCH:$PATH
PATH=~/.local/bin/$PLATFORM:$PATH
PATH=~/.local/bin/$HOSTNAME:$PATH
export PATH

# Try wayland for GTK apps first, allow x11 fallback
export GDK_BACKEND=wayland,x11
# Sway compatiblity https://github.com/swaywm/sway/issues/595
export _JAVA_AWT_WM_NONREPARENTING=1

# Null keyring for python - avoids problems with wallets
# And causes problems too! Gajim was unable to use kwallet
# See https://github.com/philipn/python-keyring-lib/blob/master/README.rst
# for more options to configure python keyring
#export PYTHON_KEYRING_BACKEND=keyring.backends.null.Keyring
#export PYTHON_KEYRING_BACKEND=keyring.backends.kwallet.DBusKeyring

[ -f ~/.cargo/env ] && . ~/.cargo/env
[ -f ~/.nix-profile/etc/profile.d/nix.sh ] && . ~/.nix-profile/etc/profile.d/nix.sh

[ -f ~/.profile."$ARCH" ] && . ~/.profile."$ARCH"
[ -f ~/.profile."$PLATFORM" ] && . ~/.profile."$PLATFORM"
[ -f ~/.profile."$HOSTNAME" ] && . ~/.profile."$HOSTNAME"
[ -n "$BASH_VERSION" ] && [ -z "${_BASHRC:-}" ] && . ~/.bashrc

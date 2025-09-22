# .profile
echo .profile
. /etc/profile

export ENV=~/.env
export LANG=C.UTF-8
export LC_TIME=C
export EDITOR=vim
export BROWSER=w3m

CPUS=$(nproc 2>/dev/null || sysctl -n hw.ncpu 2>/dev/null || echo 1)
export MAKEFLAGS=-j$CPUS
export CFLAGS="-O2 -pipe -march=native"
export CXXFLAGS="$CFLAGS"

export GOPATH=~/.local/share/go
export VOLTA_HOME=~/.volta
HOSTNAME=$(hostname -s)

PATH=/opt/local/bin:$PATH
PATH=$VOLTA_HOME/bin:$PATH
PATH=$GOPATH/bin:$PATH
PATH=~/.cargo/bin:$PATH
PATH=~/.local/bin:$PATH
PATH=~/.local/bin/$HOSTNAME:$PATH
PATH=~/.local/bin/$(uname -m):$PATH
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

[ -f /tmp/ssh-agent-$USER ] && ssh-agent >/tmp/ssh-agent-$USER
. /tmp/ssh-agent-$USER >/dev/null

HOSTNAME=${HOSTNAME:-$(hostname -s)}
[ -f ~/.profile.$HOSTNAME ] && . ~/.profile.$HOSTNAME
#[ -f ~/.nix-profile/etc/profile.d/nix.sh ] && . ~/.nix-profile/etc/profile.d/nix.sh
[ -n "$BASH_VERSION" ] && . ~.bashrc

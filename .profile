# .profile
source /etc/profile

export PATH=/opt/local/bin:$PATH
export TERM=xterm-256color
export ENV=~/.env
export LANG=en_GB.UTF-8
export LANGUAGE=en
export LC_ALL=en_GB.UTF-8
export EDITOR=vim

# Try wayland for GTK apps first, allow x11 fallback
export GDK_BACKEND=wayland,x11

export MAKEFLAGS=-j`lscpu | grep '^CPU(s):' | awk -F' ' '{ print $2 }'`
export CFLAGS="-O2 -pipe -march=native"
export CXXFLAGS="${CFLAGS}"

# Sway compatiblity https://github.com/swaywm/sway/issues/595
export _JAVA_AWT_WM_NONREPARENTING=1

HOSTNAME=$(hostname -s)
[ -e .config/$HOSTNAME.profile ] && . .config/$HOSTNAME.profile

# Load .bashrc in login shells for bash
[ $0 != sh ] && [ -n "$BASH_VERSION" ] \
	&& shopt login_shell 2>&1 > /dev/null \
	&& [ -f ~/.bashrc ] && . ~/.bashrc \
	&& echo "$(date): .bashrc loaded from .profile" >> ~/debug_logs

export VOLTA_HOME="$HOME/.volta"
export PATH="$VOLTA_HOME/bin:$PATH"

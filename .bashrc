# Note
# Read the INVOCATION section of the bash manual to understand
# how bash loads this file specially when run over ssh.
# Uncomment to ignore the rest over ssh
case $- in
    *i*) ;;
      *) return;;
esac

if [ -r /etc/bashrc ]; then
  . /etc/bashrc
fi

# Non-login shells (spawned by apps, editors, agent harnesses, ...) never read
# ~/.profile; pull it in. _BASHRC marks that .bashrc is the caller, so .profile's
# trailing ". ~/.bashrc" is skipped and nothing runs twice.
[ -z "$ENV" ] && { export ENV=~/.env; _BASHRC=1; . ~/.profile; unset _BASHRC; }

[ -f "$ENV" ] && . "$ENV"
COL=$(($(echo bash$HOSTNAME | fold -w 1 | sum | awk '{print $1}') % 7 + 1))
# Must be single-quoted, otherwise won't be evaluated per-prompt
tput=$(which tput)
if [ -n "$tput" ]; then
    PS1='\[$(tput setaf ${COL:-2})\]$(~/.local/bin/prompt bash ~/.bash_history)\[$(tput sgr0)\]'
else
    PS1='$(prompt bash ~/.bash_history)'
fi

# Make a history backup since history is lost sometimes
BACKUPS=~/Backups/$(date +%Y)/bash_hist
mkdir -p "$BACKUPS"
[ -s ~/.bash_history ] && cp ~/.bash_history "$BACKUPS/$(date +%Y%m%d)" 2>/dev/null

HISTCONTROL=ignoreboth:erasedups
# see man strftime
HISTTIMEFORMAT="%F "

# Shell integration for jumping between prompts. See:
# https://codeberg.org/dnkl/foot/wiki#jumping-between-prompts
prompt_marker() {
    printf '\e]133;A\e\\'
}

# Uncomment this line and remove `histappend' to enable shared history.
# bash < 4 stops appending with `history -a` after `history -c`; fall back to -n
if [ "${BASH_VERSINFO[0]}" -ge 4 ]; then
    _hist_sync='history -a; history -c; history -r'
else
    shopt -s histappend
    _hist_sync='history -a; history -n'
fi
PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND$'\n'}$_hist_sync;prompt_marker"
# Enable recursive search including hidden subs
shopt -s dotglob
shopt -s globstar 2>/dev/null # bash >= 4.0

# Only define fallback completion loader if the OS (like NixOS) hasn't already loaded one
if ! type _completion_loader >/dev/null 2>&1; then
  _completion_loader () {
    . "/usr/share/bash-completion/completions/$1" >/dev/null 2>&1 && return 124
  }
  complete -D -F _completion_loader -o bashdefault -o default
fi


[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br

[ -f ~/.bashrc."$ARCH" ] && . ~/.bashrc."$ARCH"
[ -f ~/.bashrc."$PLATFORM" ] && . ~/.bashrc."$PLATFORM"
[ -f ~/.bashrc."$HOSTNAME" ] && . ~/.bashrc."$HOSTNAME"

# Loading comes at the end to allow the definitions to be overriden
# complete -D needs bash >= 4.1 (macOS ships 3.2)
[ "${BASH_VERSINFO[0]}${BASH_VERSINFO[1]}" -ge 41 ] && complete -D -F _completion_loader -o bashdefault -o default

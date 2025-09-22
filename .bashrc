# .bashrc
echo .bashrc

# Note
# Read the INVOCATION section of the bash manual to understand
# how bash loads this file specially when run over ssh.
# Uncomment to ignore the rest over ssh
#case $- in
#    *i*) ;;
#      *) return;;
#esac

# Make a history backup since history is lost sometimes
BACKUPS=~/Backups/$(date +%Y)/bash_hist/
[ ! -d $BACKUPS ] && mkdir -p $BACKUPS
cp ~/.bash_history $BACKUPS/$(date +%Y%m%d)

# ENV file is shared with POSIX shell & co.
[ -f "$ENV" ] && . "$ENV"

if command -v fold >/dev/null && command -v sum >/dev/null; then
	COL=$(($(echo $(hostname -s) | fold -w 1 | sum | awk '{print $1}') % 256))
else
	COL=$(($(echo $(hostname -s) | wc -c) % 256))
fi
if command -v tput >/dev/null && tput setaf 1 >/dev/null 2>&1; then
	PS1='\[$(tput setaf $COL)\]$($HOME/.local/bin/prompt)\[$(tput sgr0)\]'
else
	PS1='$($HOME/.local/bin/prompt)'
fi

[ -f ~/.bash_profile ] && echo WARN: .bash_profile exists

# Bash history config
HISTSIZE=65535
HISTFILE=$HOME/.bash_history
HISTCONTROL=ignoreboth:erasedups
HISTIGNORE="gst"
# see man strftime
HISTTIMEFORMAT="%F "
# Uncomment this line and remove `histappend' to enable shared history.
PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND$'\n'}history -a; history -c; history -r;"
#shopt -s histappend
# Enable recursive search including hidden subs
shopt -s globstar dotglob

# See Bash manual
_completion_loader()
{
	# Completion files on Arch
	. "/usr/share/bash-completion/completions/$1" >/dev/null 2>&1 && return 124
}
complete -D -F _completion_loader -o bashdefault -o default

# Load if available
[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br
[ -f ~/.local/src/z.sh ] && . ~/.local/src/z.sh

_direnv_hook() {
  local previous_exit_status=$?;
  trap -- '' SIGINT;
  eval "$("direnv" export bash)";
  trap - SIGINT;
  return $previous_exit_status;
};
if ! [[ "${PROMPT_COMMAND:-}" =~ _direnv_hook ]]; then
  PROMPT_COMMAND="_direnv_hook${PROMPT_COMMAND:+;$PROMPT_COMMAND}"
fi

HOSTBASHRC=~/.bashrc.$(hostname -s)
test -e "$HOSTBASHRC" && source $HOSTBASHRC
# test -x "$(which fastfetch)"  && fastfetch

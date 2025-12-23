# Note
# Read the INVOCATION section of the bash manual to understand
# how bash loads this file specially when run over ssh.
# Uncomment to ignore the rest over ssh
#case $- in
#    *i*) ;;
#      *) return;;
#esac

[ -f "$ENV" ] && . "$ENV"
COL=$(($(echo bash$HOSTNAME | fold -w 1 | sum | awk '{print $1}') % 7 + 1))
# Must be single-quoted, otherwise won't be evaluated per-prompt
tput=$(which tput)
if [ -n "$tput" ]; then
    PS1='\[$(tput setaf ${COL:-2})\]$(prompt bash ~/.bash_history)\[$(tput sgr0)\]'
else
    PS1='$(prompt bash ~/.bash_history)'
fi

# Make a history backup since history is lost sometimes
BACKUPS=~/Backups/$(date +%Y)/bash_hist/
[ ! -d $BACKUPS ] && mkdir -p $BACKUPS
cp ~/.bash_history $BACKUPS/$(date +%Y%m%d) 2>/dev/null

HISTCONTROL=ignoreboth:erasedups
# see man strftime
HISTTIMEFORMAT="%F "

# Shell integration for jumping between prompts. See:
# https://codeberg.org/dnkl/foot/wiki#jumping-between-prompts
prompt_marker() {
    printf '\e]133;A\e\\'
}

# Uncomment this line and remove `histappend' to enable shared history.
PROMPT_COMMAND="${PROMPT_COMMAND:+$PROMPT_COMMAND$'\n'}history -a; history -c; history -r;prompt_marker"
# Enable recursive search including hidden subs
shopt -s globstar dotglob

_completion_loader () {
	. "/usr/share/bash-completion/completions/$1" >/dev/null 2>&1 && return 124
}

[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br

[ -f ~/.bashrc.$ARCH ] && . ~/.bashrc.$ARCH
[ -f ~/.bashrc.$PLATFORM ] && . ~/.bashrc.$PLATFORM
[ -f ~/.bashrc.$HOSTNAME ] && . ~/.bashrc.$HOSTNAME

# Loading comes at the end to allow the definitions to be overriden
complete -D -F _completion_loader -o bashdefault -o default

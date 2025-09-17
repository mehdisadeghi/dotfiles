# Path to your oh-my-zsh installation.
if [ ! -d "/usr/share/oh-my-zsh" ]; then
	export ZSH=$HOME/.oh-my-zsh
else
	export ZSH="/usr/share/oh-my-zsh"
fi

test -e "${HOME}/.iterm2_shell_integration.zsh" && source "${HOME}/.iterm2_shell_integration.zsh"

# simple, arrow, edvardm, random 
ZSH_THEME=arrow

# Uncomment the following line to use case-sensitive completion.
CASE_SENSITIVE="false"

# HYPHEN_INSENSITIVE="true"
DISABLE_AUTO_UPDATE="true"

# Standard plugins can be found in ~/.oh-my-zsh/plugins/*
# Custom plugins may be added to ~/.oh-my-zsh/custom/plugins/
plugins=(git autojump history-substring-search)# timer gem rust cargo)

# Activate oh-my-zsh
source $ZSH/oh-my-zsh.sh

# Add direnv hook
_direnv_hook() {
  eval "$("direnv" export zsh)";
}
typeset -ag precmd_functions;
if [[ -z ${precmd_functions[(r)_direnv_hook]} ]]; then
  precmd_functions+=_direnv_hook;
fi

# nvm settings (good)
#export NVM_DIR="$([ -z "${XDG_CONFIG_HOME-}" ] && printf %s "${HOME}/.nvm" || printf %s "${XDG_CONFIG_HOME}/nvm")"
#[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh" # This loads nvm

# Enable kubectl completion if present
if [[ -a `which kubectl` ]]; then
	source <(kubectl completion zsh 2> /dev/null);
fi

# Add X.org keyboard mapping (of no use on Wayland)
#setxkbmap \
#  -layout de,ir \
#  -variant nodeadkeys,pes_keypad \
#  -option '' \
#  -option 'grp:alt_shift_toggle' \
#  -option 'shift:both_shiftlock' \
#  -option 'lv3:caps_switch' \
#  -option 'terminate:ctrl_alt_bkspc' \
#  -option 'eurosign:e'

[ -f ~/.fzf.zsh ] && source ~/.fzf.zsh

export PATH="/opt/homebrew/opt/php@8.2/bin:$PATH"

# Save each command immediately after execution
setopt INC_APPEND_HISTORY

# Share history between all sessions
setopt SHARE_HISTORY

# Don't store duplicate entries
setopt HIST_IGNORE_ALL_DUPS

# Remove leading/trailing spaces before saving
setopt HIST_REDUCE_BLANKS

# Append to the history file rather than overwrite it
setopt APPEND_HISTORY


grep alias ~/.env | source /dev/stdin
[ -f ~/.cargo/env ] && . "$HOME/.cargo/env"

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(/Users/t14s/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions


# .zshrc
echo .zshrc

setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt APPEND_HISTORY

ZSH=$HOME/.oh-my-zsh
ZSH_THEME=arrow # simple, arrow, edvardm, random
CASE_SENSITIVE="false"
# HYPHEN_INSENSITIVE="true"
DISABLE_AUTO_UPDATE="true"
plugins=(git autojump history-substring-search)# timer gem rust cargo)
. $ZSH/oh-my-zsh.sh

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

export PATH="/opt/homebrew/opt/php@8.2/bin:$PATH"

grep alias ~/.env | . /dev/stdin
[ -f ~/.cargo/env ] && . ~/.cargo/env
[ -f ~/.fzf.zsh ] && . ~/.fzf.zsh
[ -f ~/.iterm2_shell_integration.zsh ] && . ~/.iterm2_shell_integration.zsh

if [[ -a `which kubectl` ]]; then
	. <(kubectl completion zsh 2> /dev/null);
fi

# The following lines have been added by Docker Desktop to enable Docker CLI completions.
fpath=(~/.docker/completions $fpath)
autoload -Uz compinit
compinit
# End of Docker CLI completions

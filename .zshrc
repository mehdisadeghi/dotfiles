[ -f ~/.env ] && . ~/.env

COL=$(($(echo zsh$HOSTNAME | fold -w 1 | sum | awk '{print $1}') % 7 + 1))
# Must be single-quoted, otherwise won't be evaluated per-prompt
PROMPT='%F{$COL}$($HOME/.local/bin/prompt zsh)%f'

# See https://zsh.sourceforge.io/Doc/Release/Options.html#Options
setopt INC_APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_ALL_DUPS
setopt HIST_REDUCE_BLANKS
setopt APPEND_HISTORY
setopt PROMPT_SUBST

bindkey -v

autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^P' up-line-or-beginning-search
bindkey '^N' down-line-or-beginning-search

[ -f ~/.fzf.zsh ] && . ~/.fzf.zsh
[ -f ~/.zshrc.$ARCH ] && . ~/.zshrc.$ARCH
[ -f ~/.zshrc.$PLATFORM ] && . ~/.zshrc.$PLATFORM
[ -f ~/.zshrc.$HOSTNAME ] && . ~/.zshrc.$HOSTNAME

# Functions might be extended in above scripts, hence the late calls
fpath=(~/.zsh/completions ~/.zsh/functions $fpath)
autoload -Uz compinit
compinit

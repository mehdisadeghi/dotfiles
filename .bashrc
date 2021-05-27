[ -n "$ENV" ] && . "$ENV" || [ -e ~/.env ] && . ~/.env

export PS1="\[\033[1;33m\]\u@\h:\W\$ \[\033[0m\]"

[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br

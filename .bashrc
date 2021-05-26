[ -n "$ENV" ] && . "$ENV" || [ -e .env ] && . .env

PS1="\e[1;33m\u@\h:\W \e[0m"

[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br

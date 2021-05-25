[ -n $ENV ] && . $ENV

PS1="\u@\h:\W "

[ -f ~/.fzf.bash ] && . ~/.fzf.bash
[ -f ~/.config/broot/launcher/bash/br ] && . ~/.config/broot/launcher/bash/br

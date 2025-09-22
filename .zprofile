# .zprofile
echo .zprofile
emulate sh -c '. ~/.profile'

test ! -e ~/.oh-my-zsh && git clone https://github.com/ohmyzsh/ohmyzsh .oh-my-zsh

export PATH="/opt/local/bin:/opt/local/sbin:$PATH"

eval "$(/opt/homebrew/bin/brew shellenv)"

_direnv_hook() {
  eval "$("direnv" export zsh)";
}
typeset -ag precmd_functions;
if [[ -z ${precmd_functions[(r)_direnv_hook]} ]]; then
  precmd_functions+=_direnv_hook;
fi

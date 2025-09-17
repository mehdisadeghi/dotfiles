# .zprofile is loaded on login shells, e.g. when doing ssh.
# or when running with --shell flag.

## Read bash profile if present.
emulate sh -c '. ~/.profile'

# Clone oh-my-zsh if not present.
test ! -e ~/.oh-my-zsh && git clone https://github.com/ohmyzsh/ohmyzsh .oh-my-zsh

# MacPorts Installer addition on 2025-06-20_at_14:58:48: adding an appropriate PATH variable for use with MacPorts.
export PATH="/opt/local/bin:/opt/local/sbin:$PATH"
# Finished adapting your PATH environment variable for use with MacPorts.


eval "$(/opt/homebrew/bin/brew shellenv)"

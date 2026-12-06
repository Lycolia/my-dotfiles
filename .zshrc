# config for interactive shell
ZSH_HOME="${HOME}/.zsh"

## for sakura internet
# export LANG=ja_JP.UTF-8
# export MAILCHECK=0
# PATH=${HOME}/local/bin:$PATH

if [[ $OSTYPE != 'msys' ]]; then
    export GPG_TTY=$(tty)
fi

## load configs
source $ZSH_HOME/option.zsh

source $ZSH_HOME/prompt.zsh

source $ZSH_HOME/plugin.zsh
source $ZSH_HOME/history.zsh
source $ZSH_HOME/alias.zsh
source $ZSH_HOME/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source $ZSH_HOME/keybind.zsh
# Required nvm
#   https://github.com/nvm-sh/nvm#readme
# source $ZSH_HOME/nvm-integration.zsh

# Required keychain
#   https://blog.lycolia.info/0146
# keychain -q --nogui --agents ssh,gpg $HOME/.ssh/<SSH秘密鍵のパス> <GPG鍵のkeyid>

## paths
export PATH="$PATH:$HOME/bin"

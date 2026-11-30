# config for interactive shell
[[ $- != *i* ]] && return

BASH_HOME="${HOME}/.bash"

## ble.sh (must be loaded first, attached last)
##   https://github.com/akinomyoga/ble.sh
BLESH="${XDG_DATA_HOME:-$HOME/.local/share}/blesh/ble.sh"
[[ -f $BLESH ]] && source "$BLESH" --noattach

## for sakura internet
# export LANG=ja_JP.UTF-8
# export MAILCHECK=0
# PATH=${HOME}/local/bin:$PATH

if [[ $OSTYPE != 'msys' ]]; then
    export GPG_TTY=$(tty)
fi

## load configs
source "$BASH_HOME/colors.sh"
source "$BASH_HOME/option.sh"

if [[ $OSTYPE = 'msys' ]]; then
    source "$BASH_HOME/prompt_msys2.sh"
else
    source "$BASH_HOME/prompt.sh"
fi

source "$BASH_HOME/plugin.sh"
source "$BASH_HOME/history.sh"
source "$BASH_HOME/alias.sh"
source "$BASH_HOME/keybind.sh"
# Required nvm
#   https://github.com/nvm-sh/nvm#readme
# source "$BASH_HOME/nvm-integration.sh"

## paths
export PATH="$PATH:$HOME/bin"

## attach ble.sh
[[ ${BLE_VERSION-} ]] && ble-attach

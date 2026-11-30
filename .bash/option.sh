# reference
# https://www.gnu.org/software/bash/manual/html_node/The-Shopt-Builtin.html

# PRINT_EIGHT_BIT: bash prints 8bit chars by default -> nothing to do
# PROMPT_SUBST:    bash always expands PS1          -> nothing to do

# ignore duplicate history / ignore /^ .+/ history
HISTCONTROL=ignoreboth:erasedups
# append instead of overwrite on exit
shopt -s histappend
# history sharing for multiple instance (ble.sh)
[[ ${BLE_VERSION-} ]] && bleopt history_share=1
# check window size after each command
shopt -s checkwinsize

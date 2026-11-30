# for common
## Del
bind '"\e[3~": delete-char'

if [[ $OSTYPE =~ msys|cygwin|freebsd* ]]; then
    # for MSYS2 or sakura internet
    ## arrow up / down (zsh up-line-or-search)
    bind '"\e[A": history-search-backward'
    bind '"\e[B": history-search-forward'
    ## Home / End
    bind '"\e[H": beginning-of-line'
    bind '"\e[F": end-of-line'
else
    # for Linux
    bind '"\eOA": history-search-backward'
    bind '"\eOB": history-search-forward'
    bind '"\eOH": beginning-of-line'
    bind '"\eOF": end-of-line'
fi

# ble.sh: up/down = prefix search like zsh up-line-or-search
if [[ ${BLE_VERSION-} ]]; then
  ble-bind -m emacs -f up   'history-search-backward'
  ble-bind -m emacs -f down 'history-search-forward'
fi

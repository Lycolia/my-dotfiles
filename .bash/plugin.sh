# completion
if ! shopt -oq posix; then
  if [[ -f /usr/share/bash-completion/bash_completion ]]; then
    source /usr/share/bash-completion/bash_completion
  elif [[ -f /etc/bash_completion ]]; then
    source /etc/bash_completion
  fi
fi

# zstyle matcher-list 'm:{a-z}={A-Z}' ... -> case-insensitive matching
bind 'set completion-ignore-case on'
# treat - and _ as the same
bind 'set completion-map-case on'
# zstyle list-colors -> colored completion list
eval "$(dircolors -b)"
bind 'set colored-stats on'
bind 'set colored-completion-prefix on'
# zstyle verbose / auto-description
bind 'set show-all-if-ambiguous on'
bind 'set show-all-if-unmodified on'
bind 'set mark-symlinked-directories on'

# ble.sh: menu select / ambiguous(approximate) completion
if [[ ${BLE_VERSION-} ]]; then
  # zstyle menu select
  bleopt complete_menu_complete=1
  bleopt complete_menu_style=align-nowrap
  # zstyle _approximate / matcher-list -> ambiguous & substring match
  bleopt complete_ambiguous=1
  # zsh-syntax-highlighting equivalent
  bleopt highlight_syntax=1
  bleopt highlight_filename=1
  bleopt highlight_variable=1
fi

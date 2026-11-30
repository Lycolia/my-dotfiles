# replacement for zsh `autoload -Uz colors; colors`
# usage: ${fg_bold[red]} ... ${reset_color}
declare -A fg fg_bold
for _c in black:30 red:31 green:32 yellow:33 blue:34 magenta:35 cyan:36 white:37; do
  fg[${_c%%:*}]=$'\e['"${_c##*:}m"
  fg_bold[${_c%%:*}]=$'\e[1;'"${_c##*:}m"
done
unset _c
reset_color=$'\e[0m'

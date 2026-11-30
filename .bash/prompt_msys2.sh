## git functions

current_git_branch() {
  msys2_git branch --show-current 2> /dev/null
}

parse_git_dirty() {
  local DIRTY=$(msys2_git status -s 2> /dev/null | tail -1)
  if [[ -n $DIRTY ]]; then
    echo "\[${fg_bold[magenta]}\])\[${fg_bold[red]}\]✗"
  else
    echo "\[${fg_bold[magenta]}\])\[${fg_bold[blue]}\]✓"
  fi
}

print_git_prompt() {
  local FIND_BRANCH=$(msys2_git branch 2> /dev/null | tail -1)
  if [[ -n $FIND_BRANCH ]]; then
    echo "\[${fg_bold[magenta]}\](\[${reset_color}\]\[${fg_bold[yellow]}\]$(current_git_branch)$(parse_git_dirty) \[${reset_color}\] "
  else
    echo ""
  fi
}

## setting prompt

if [ "$USER" = "root" ]; then
  CARETCOLOR="red";
else
  CARETCOLOR="magenta";
fi

# bash's PS1 can't branch on exit status like zsh %(?..), so rebuild PS1 in PROMPT_COMMAND
__build_prompt() {
  local ec=$?
  local status='' arrow
  if (( ec != 0 )); then
    status="\[${fg_bold[red]}\][ $ec ] \[${reset_color}\]"
    arrow="\[${fg_bold[red]}\]➜"
  else
    arrow="\[${fg_bold[green]}\]➜"
  fi
  PS1="
${status}\D{%y-%m-%d} - \t
\[${fg_bold[cyan]}\]\u\[${reset_color}\]\[${fg_bold[blue]}\]@\h\[${reset_color}\]:\[${fg_bold[green]}\]\w\[${reset_color}\]
${arrow}  \[${reset_color}\]$(print_git_prompt)"
}
PROMPT_COMMAND="__build_prompt${PROMPT_COMMAND:+;$PROMPT_COMMAND}"

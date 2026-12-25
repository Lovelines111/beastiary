export STARSHIP_CONFIG=/usr/local/etc/starship.toml
eval "$(starship init zsh)"



_prompt_events() {
  socat -u UNIX-CONNECT:/var/run/devd.seqpacket.pipe,type=5 - |
    grep --line-buffered -E 'system=ACPI subsystem=(ACAD|CMBAT)' &
  while sleep $((60 - $(date +%s) % 60)); do echo tick; done
}


_prompt_redraw() {
  [[ -n $PREBUFFER || $LBUFFER == *$'\n'* ]] && return  # skip multiline input
  local full=$(print -rP -- "$PROMPT")
  local -a lines=("${(@f)full}")
  local up=$(( 1 + (${#LBUFFER} + 2) / COLUMNS ))
  # save cursor, go up, rewrite line, restore cursor
  printf '\0337\033[%dA\r%s\033[K\0338' $up "$lines[-2]" > $TTY
}

_prompt_event() {
  local line
  read -r -u $1 line || { zle -F $1; return }
  while read -t 0 -u $1 line; do :; done   # drop backlog
  _prompt_redraw
}

_prompt_retry() {
  zle -F $1
  exec {_retry_fd}<&-
  _retry_fd=
  _prompt_redraw
}

zle -N _prompt_event
zle -N _prompt_retry
exec {_event_fd}< <(_prompt_events)
zle -F -w $_event_fd _prompt_event

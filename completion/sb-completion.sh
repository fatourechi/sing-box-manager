#!/bin/bash
# sb completion - works for both bash and zsh (via bashcompinit)

_sb_configs() {
  ls "$HOME/.sing-box/configs" 2>/dev/null | sed 's/\.json$//'
}

_sb_complete() {
  local cur prev words cword
  _init_completion 2>/dev/null || {
    cur="${COMP_WORDS[COMP_CWORD]}"
    prev="${COMP_WORDS[COMP_CWORD-1]}"
  }

  local top_cmds="start stop restart status running logs config"
  local config_subs="ls add edit rm"

  case "$prev" in
    sb)
      COMPREPLY=( $(compgen -W "$top_cmds" -- "$cur") )
      return
      ;;
    start|stop|restart|logs)
      COMPREPLY=( $(compgen -W "$(_sb_configs)" -- "$cur") )
      return
      ;;
    config)
      COMPREPLY=( $(compgen -W "$config_subs" -- "$cur") )
      return
      ;;
    add|edit|rm)
      if [[ "${COMP_WORDS[COMP_CWORD-2]}" == "config" ]]; then
        COMPREPLY=( $(compgen -W "$(_sb_configs)" -- "$cur") )
      fi
      return
      ;;
  esac
}

complete -F _sb_complete sb

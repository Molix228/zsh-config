eval "$(fnm env --shell zsh)"

# Wrapper to keep nvm muscle memory
nvm() {
  case "$1" in
    list)
      fnm ls ;;
    alias)
      if [[ "$2" == "default" && -n "$3" ]]; then
        fnm default "$3"
      else
        fnm "$@"
      fi ;;
    *)
      fnm "$@" ;;
  esac
}

autoload -Uz add-zsh-hook

_fnm_autoload_hook() {
  if [[ -f .nvmrc || -f .node-version ]]; then
    fnm use --install-if-missing --silent-if-unchanged
  fi
}

add-zsh-hook chpwd _fnm_autoload_hook
_fnm_autoload_hook

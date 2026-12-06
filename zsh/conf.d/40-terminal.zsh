autoload -Uz add-zsh-hook

# Report CWD via OSC 7 for native macOS terminals
function update_terminal_cwd() {
  printf '\e]7;file://%s%s\a' "${HOST}" "${PWD}"
}
add-zsh-hook precmd update_terminal_cwd

# Persist last working directory for Hyper tabs
if [[ "$TERM_PROGRAM" == "Hyper" ]]; then
  _hyper_save_cwd() {
    print -r -- "$PWD" > "$HOME/.hyper_last_cwd"
  }
  add-zsh-hook chpwd _hyper_save_cwd

  if [[ -f "$HOME/.hyper_last_cwd" ]]; then
    local last_dir
    last_dir=$(<"$HOME/.hyper_last_cwd")
    [[ -d "$last_dir" ]] && cd "$last_dir"
  fi
fi

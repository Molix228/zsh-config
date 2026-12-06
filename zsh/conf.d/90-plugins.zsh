source "$HOME/.zsh/fast-syntax-highlighting/F-Sy-H.plugin.zsh"

if [[ -o interactive && -t 1 && -n "$TERM" && "$TERM" != "dumb" ]]; then
  [[ -f "$HOME/.local/share/inshellisense/init/zsh/init.zsh" ]] && source "$HOME/.local/share/inshellisense/init/zsh/init.zsh"
fi

# Load modular zsh configs in numerical order
if [[ -d "$HOME/.zsh/conf.d" ]]; then
  for config_file in "$HOME/.zsh/conf.d"/*.zsh(N); do
    source "$config_file"
  done
fi

#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

link_item() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  # Back up existing regular file or directory before replacing
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mkdir -p "$BACKUP_DIR"
    mv "$dest" "$BACKUP_DIR/"
    echo "Backed up $dest ->$BACKUP_DIR/"
  fi

  ln -sfn "$src" "$dest"
  echo "Linked $dest ->$src"
}

link_item "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_item "$DOTFILES_DIR/zsh/conf.d" "$HOME/.zsh/conf.d"

echo "Done. Run 'source ~/.zshrc' or restart your terminal."

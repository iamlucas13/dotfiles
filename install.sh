#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Error: '$1' is not installed." >&2
    exit 1
  fi
}

require_dir() {
  if [ ! -d "$1" ]; then
    echo "Error: missing directory: $1" >&2
    exit 1
  fi
}

require_cmd stow

cd "$DOTFILES_DIR"

# Ensure target dirs exist
mkdir -p "$HOME/.config/alacritty"
mkdir -p "$HOME/.config/tmux"

# Validate expected package dirs exist in repo
require_dir "$DOTFILES_DIR/tmux"
require_dir "$DOTFILES_DIR/alacritty"

echo "Installing tmux -> ~/.config/tmux"
stow -v -R -t "$HOME/.config/tmux" tmux

echo "Installing alacritty -> ~/.config/alacritty"
stow -v -R -t "$HOME/.config/alacritty" alacritty

echo "Linking ~/.tmux.conf -> ~/.config/tmux/tmux.conf (fallback for tmux defaults)"
ln -sf "$HOME/.config/tmux/tmux.conf" "$HOME/.tmux.conf"

echo "Configs installed successfully!"

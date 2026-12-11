#!/usr/bin/env bash
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TIMESTAMP="$(date +%Y%m%d%H%M%S)"

link_file() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
    echo "ok    $dest -> $src"
    return
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    local backup="${dest}.backup.${TIMESTAMP}"
    echo "bak   $dest -> $backup"
    mv "$dest" "$backup"
  fi

  ln -s "$src" "$dest"
  echo "link  $dest -> $src"
}

link_file "$DOTFILES_DIR/tmux/.tmux.conf" "$HOME/.tmux.conf"
link_file "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link_file "$DOTFILES_DIR/pi/settings.json" "$HOME/.pi/agent/settings.json"

link_file "$DOTFILES_DIR/ghostty/config" "$HOME/.config/ghostty/config"
link_file "$DOTFILES_DIR/ghostty/shaders" "$HOME/.config/ghostty/shaders"

link_file "$DOTFILES_DIR/fish/config.fish" "$HOME/.config/fish/config.fish"
link_file "$DOTFILES_DIR/fish/fish_plugins" "$HOME/.config/fish/fish_plugins"
link_file "$DOTFILES_DIR/fish/functions/claude.fish" "$HOME/.config/fish/functions/claude.fish"
link_file "$DOTFILES_DIR/fish/functions/vim.fish" "$HOME/.config/fish/functions/vim.fish"

link_file "$DOTFILES_DIR/zed/settings.json" "$HOME/.config/zed/settings.json"
link_file "$DOTFILES_DIR/zed/keymap.json" "$HOME/.config/zed/keymap.json"
link_file "$DOTFILES_DIR/zed/tasks.json" "$HOME/.config/zed/tasks.json"

link_file "$DOTFILES_DIR/git/.gitconfig" "$HOME/.gitconfig"
link_file "$DOTFILES_DIR/git/ignore" "$HOME/.config/git/ignore"

link_file "$DOTFILES_DIR/gh/config.yml" "$HOME/.config/gh/config.yml"

link_file "$DOTFILES_DIR/zsh/.zshrc" "$HOME/.zshrc"
link_file "$DOTFILES_DIR/zsh/.zprofile" "$HOME/.zprofile"

echo "Done."

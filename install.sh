#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Existing files are backed up, not deleted.
# Usage: ./install.sh            link everything
#        ./install.sh --packages also install packages from pkglist.txt / aur.txt
set -euo pipefail

DOTS="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP="$HOME/.dotfiles_backup/$(date +%Y%m%d_%H%M%S)"

# Folders in ~/dotfiles that go to ~/.config/<name>
CONFIG_DIRS=(
  hypr hyprlock rofi waybar swaync quickshell waypaper nwg-look
  kitty nvim gtk-3.0 gtk-4.0 xsettingsd paru
)

# Single files in ~/dotfiles/zsh that go to ~/<name>
HOME_FILES=(.zshrc .zprofile .p10k.zsh)

link() {
  local src="$1" dest="$2"

  if [ ! -e "$src" ]; then
    echo "skip   $src (not in repo)"
    return
  fi

  mkdir -p "$(dirname "$dest")"

  if [ -L "$dest" ] && [ "$(readlink -f "$dest")" = "$(readlink -f "$src")" ]; then
    echo "ok     $dest"
    return
  fi

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    mkdir -p "$BACKUP"
    mv "$dest" "$BACKUP/$(basename "$dest")"
    echo "backup $dest -> $BACKUP/"
  fi

  ln -s "$src" "$dest"
  echo "link   $dest -> $src"
}

echo "==> ~/.config"
for name in "${CONFIG_DIRS[@]}"; do
  link "$DOTS/$name" "$HOME/.config/$name"
done

echo "==> home files"
for file in "${HOME_FILES[@]}"; do
  link "$DOTS/zsh/$file" "$HOME/$file"
done

echo "==> scripts, wallpapers, fonts"
link "$DOTS/bin"        "$HOME/.local/bin"
link "$DOTS/wallpapers" "$HOME/Pictures/wallpapers"
link "$DOTS/fonts"      "$HOME/.local/share/fonts"

if [ -d "$DOTS/fonts" ]; then
  fc-cache -f >/dev/null 2>&1 && echo "font cache refreshed"
fi

if [ "${1:-}" = "--packages" ]; then
  echo "==> packages"
  [ -f "$DOTS/pkglist.txt" ] && sudo pacman -S --needed - < "$DOTS/pkglist.txt"
  if [ -f "$DOTS/aur.txt" ] && command -v paru >/dev/null 2>&1; then
    paru -S --needed - < "$DOTS/aur.txt"
  fi
fi

echo "Done. Backups (if any): $BACKUP"

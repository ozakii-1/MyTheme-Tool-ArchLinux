#!/usr/bin/env bash
# Install script for terminal-theme backup
# Run from the repo root: ./install.sh

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_DIR="$HOME/.config"
LOCAL_BIN="$HOME/.local/bin"

echo "Installing terminal-theme configs..."

# Create directories
mkdir -p "$CONFIG_DIR"/{kitty,wezterm/hash,hypr,waybar/themes,rofi,dunst,starship,gtk-3.0,gtk-4.0}
mkdir -p "$LOCAL_BIN"

# Copy configs
echo "Copying Kitty configs..."
cp -r "$REPO_DIR/kitty/"* "$CONFIG_DIR/kitty/"

echo "Copying WezTerm configs..."
cp -r "$REPO_DIR/wezterm/"* "$CONFIG_DIR/wezterm/"

echo "Copying Hyprland configs..."
cp -r "$REPO_DIR/hypr/"* "$CONFIG_DIR/hypr/"

echo "Copying Waybar configs..."
cp -r "$REPO_DIR/waybar/"* "$CONFIG_DIR/waybar/"

echo "Copying Rofi configs..."
cp -r "$REPO_DIR/rofi/"* "$CONFIG_DIR/rofi/"

echo "Copying Dunst configs..."
cp -r "$REPO_DIR/dunst/"* "$CONFIG_DIR/dunst/"

echo "Copying Starship config..."
cp -r "$REPO_DIR/starship/"* "$CONFIG_DIR/"

echo "Copying scripts to ~/.local/bin..."
cp "$REPO_DIR/scripts/"* "$LOCAL_BIN/"
chmod +x "$LOCAL_BIN"/*

# Fix symlinks in scripts directory
ln -sf "$LOCAL_BIN/theme" "$LOCAL_BIN/customize" 2>/dev/null || true
ln -sf "$LOCAL_BIN/theme" "$LOCAL_BIN/rice" 2>/dev/null || true
ln -sf "$LOCAL_BIN/theme" "$LOCAL_BIN/style" 2>/dev/null || true
ln -sf "$LOCAL_BIN/sddm-theme" "$LOCAL_BIN/sddmtheme" 2>/dev/null || true
ln -sf "$LOCAL_BIN/navbar" "$LOCAL_BIN/waybar-theme" 2>/dev/null || true

echo ""
echo "✅ User configs installed!"
echo ""
echo "📋 Next steps:"
echo "1. Add ~/.local/bin to PATH in your shell config (.bashrc/.zshrc):"
echo '   export PATH="$HOME/.local/bin:$PATH"'
echo ""
echo "2. Install required fonts:"
echo "   sudo pacman -S ttf-jetbrains-mono-nerd ttf-ubuntu-nerd"
echo ""
echo "3. Install SDDM themes (optional, requires sudo):"
echo "   sudo ./scripts/install-sddm-themes.sh"
echo "   # Then: theme sddm-theme sddm-astronaut-theme astronaut"
echo ""
echo "4. Restart Hyprland (Mod+Shift+R) or re-login"
echo ""
echo "5. Run 'theme' to open the interactive menu"
#!/usr/bin/env bash
# One-command full restore from GitHub
# Usage: curl -fsSL https://raw.githubusercontent.com/ozakii-1/MyTheme-Tool-ArchLinux/main/full-install.sh | bash

set -euo pipefail

REPO_URL="https://github.com/ozakii-1/MyTheme-Tool-ArchLinux.git"
REPO_DIR="$HOME/MyTheme-Tool-ArchLinux"

echo "╔══════════════════════════════════════════════════════════╗"
echo "║  MyTheme-Tool-ArchLinux - Full System Restore            ║"
echo "╚══════════════════════════════════════════════════════════╝"
echo ""

# 1. Install base packages
echo "📦 Installing packages..."
sudo pacman -S --needed --noconfirm \
    hyprland waybar kitty wezterm rofi-wayland dunst \
    hyprpaper hyprlock starship gum python-pillow \
    sddm qt6-base ttf-jetbrains-mono-nerd ttf-ubuntu-nerd \
    git base-devel wget curl

# 2. Enable SDDM
echo "🔐 Enabling SDDM..."
sudo systemctl enable sddm

# 3. Install yay (AUR helper) if not present
if ! command -v yay &>/dev/null; then
    echo "📦 Installing yay (AUR helper)..."
    cd /tmp
    git clone https://aur.archlinux.org/yay-bin.git
    cd yay-bin
    makepkg -si --noconfirm
    cd "$HOME"
fi

# 4. Install additional AUR packages for SDDM themes
echo "🎨 Installing SDDM theme dependencies..."
yay -S --needed --noconfirm \
    sddm-astronaut-theme \
    sddm-theme-archlinux-simple \
    sddm-theme-midnight-current \
    sddm-theme-nebula \
    sddm-theme-phantom-red \
    sddm-theme-greenshift \
    sddm-theme-orangeshift \
    sddm-theme-golden-horizon \
    sddm-theme-maldives \
    sddm-theme-ltmnight \
    sddm-theme-simple-sddm-2 2>/dev/null || true

# 5. Clone theme repo
echo "📥 Cloning theme repository..."
rm -rf "$REPO_DIR"
git clone "$REPO_URL" "$REPO_DIR"
cd "$REPO_DIR"

# 6. Run installer
chmod +x install.sh
./install.sh

# 7. Install SDDM themes from backup
echo "🎨 Installing SDDM themes from backup..."
sudo ./scripts/install-sddm-themes.sh

# 8. Apply default theme
echo "🎯 Applying default theme..."
export PATH="$HOME/.local/bin:$PATH"
theme reset

# 9. Add PATH to shell configs
for rc in ~/.bashrc ~/.zshrc ~/.config/fish/config.fish; do
    if [ -f "$rc" ] || [ "$rc" = ~/.bashrc ]; then
        if ! grep -q 'export PATH="$HOME/.local/bin:$PATH"' "$rc" 2>/dev/null; then
            echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$rc"
        fi
    fi
done

echo ""
echo "╔══════════════════════════════════════════════════════════╗"
echo "║  ✅ INSTALLATION COMPLETE                                ║"
echo "╠══════════════════════════════════════════════════════════╣"
echo "║  Reboot now: sudo reboot                                 ║"
echo "║  After reboot: run 'theme' for interactive menu          ║"
echo "╚══════════════════════════════════════════════════════════╝"
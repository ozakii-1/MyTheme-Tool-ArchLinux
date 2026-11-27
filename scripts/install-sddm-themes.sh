#!/usr/bin/env bash
# Install SDDM themes from backup to /usr/share/sddm/themes/
# Run with sudo: sudo ./install-sddm-themes.sh

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SDDM_SOURCE="$SCRIPT_DIR/sddm"
SDDM_DEST="/usr/share/sddm/themes"

if [ "$EUID" -ne 0 ]; then
    echo "Run with sudo: sudo ./install-sddm-themes.sh"
    exit 1
fi

if [ ! -d "$SDDM_SOURCE" ]; then
    echo "SDDM themes not found in $SDDM_SOURCE"
    exit 1
fi

echo "Installing SDDM themes to $SDDM_DEST..."
mkdir -p "$SDDM_DEST"

for theme in "$SDDM_SOURCE"/*/; do
    theme_name=$(basename "$theme")
    echo "  Installing $theme_name..."
    cp -r "$theme" "$SDDM_DEST/"
done

echo "✅ SDDM themes installed"
echo "Then run: theme sddm-theme sddm-astronaut-theme astronaut"
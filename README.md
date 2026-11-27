# Terminal & Desktop Theme Backup

Complete backup of my **Hyprland + Waybar + Kitty + WezTerm + Rofi + Dunst** theming setup with custom `theme` CLI tool.

## Structure

```
terminal-theme/
├── kitty/                    # Kitty terminal configs
│   ├── kitty.conf
│   ├── nord-dark.conf
│   ├── nord-light.conf
│   └── themes/
│       └── Matugen.conf
├── wezterm/                  # WezTerm terminal configs
│   ├── wezterm.lua
│   └── hash/
│       ├── colors.lua        # Dark theme
│       ├── colors_light.lua  # Light theme
│       └── keys.lua
├── hypr/                     # Hyprland window manager configs
│   ├── hyprland.lua          # Main config (Lua)
│   ├── hyprpaper.conf        # Wallpaper daemon
│   └── hyprlock.conf         # Lock screen
├── waybar/                   # Waybar status bar configs
│   ├── config.jsonc
│   ├── style.css
│   ├── colors.css            # Dynamic colors (generated)
│   └── themes/               # Pre-made themes
│       ├── transparent.css
│       ├── connected-panel.css
│       ├── candy-pills.css
│       └── ...
├── rofi/                     # Rofi launcher configs
│   ├── modern.rasi
│   ├── colors-dark.rasi
│   └── colors-light.rasi
├── dunst/                    # Notification daemon
│   └── dunstrc
├── starship/                 # Shell prompt
│   └── starship.toml
├── sddm/                     # Login screen themes (manual install)
└── scripts/                  # Custom CLI tools (add to PATH)
    ├── theme                 # Main theme manager (1000+ lines)
    ├── wallpaper-color       # Python: extract accent from wallpaper
    ├── waybar-colors         # Python: dynamic waybar color modes
    ├── toggletheme           # Wrapper: theme toggle
    └── wallpaper             # Wrapper: theme wallpaper "$@"
```

## The `theme` CLI Tool

**Location:** `~/.local/bin/theme` (symlinks: `customize`, `rice`, `style`)

### Commands

| Command | Description |
|---------|-------------|
| `theme` | Interactive main menu (gum-based) |
| `theme color <hex>` | Set accent color (updates Hyprland, Waybar, Kitty, WezTerm, GTK, Rofi, Dunst, Starship) |
| `theme wallpaper <path>` | Set wallpaper (hyprpaper + hyprlock + SDDM sync) |
| `theme autocolor` | Auto-detect best accent from current wallpaper |
| `theme blur <0-15>` | Window blur (0 = disable) |
| `theme opacity <0.5-1.0>` | Window opacity |
| `theme shadow <range> [power]` | Window shadows |
| `theme shadow-color <hex>` | Shadow color |
| `theme radius <px>` | Corner rounding |
| `theme animation <preset> [speed]` | Animations: smooth, bouncy, jelly, slide, snappy, disabled |
| `theme navbar-theme <name>` | Waybar theme (transparent, connected-panel, candy-pills...) |
| `theme navbar-position <top\|bottom>` | Waybar position |
| `theme navbar-height <20-80>` | Waybar height |
| `theme sddm-theme <name> [variant]` | SDDM login theme (astronaut variants, nebula, phantom-red, etc.) |
| `theme sddm-wallpaper <path>` | SDDM login wallpaper |
| `theme sync-sddm` | Sync desktop wallpaper from active SDDM theme |
| `theme cursor <theme> [size]` | Cursor theme |
| `theme mode light\|dark\|toggle` | Light/dark mode switch |
| `theme reset` | Reset all to defaults |

### Interactive Menu

Run `theme` without args for full interactive menu with live preview.

## Installation

### Fresh Arch Install → Restore Exact Theme (Copy-Paste)

```bash
# 1. Install base packages
sudo pacman -S hyprland waybar kitty wezterm rofi-wayland dunst hyprpaper hyprlock starship gum python-pillow sddm qt6-base ttf-jetbrains-mono-nerd ttf-ubuntu-nerd git base-devel

# 2. Enable SDDM
sudo systemctl enable sddm

# 3. Clone & install theme
git clone https://github.com/ozakii-1/MyTheme-Tool-ArchLinux.git ~/MyTheme-Tool-ArchLinux
cd ~/MyTheme-Tool-ArchLinux
chmod +x install.sh
./install.sh

# 4. Add scripts to PATH
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc

# 5. Reboot
reboot
```

### Quick Install (Already Have Arch + Hyprland)

```bash
git clone https://github.com/ozakii-1/MyTheme-Tool-ArchLinux.git ~/MyTheme-Tool-ArchLinux
cd ~/MyTheme-Tool-ArchLinux
chmod +x install.sh
./install.sh
echo 'export PATH="$HOME/.local/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```

### Manual Install

```bash
# Configs
mkdir -p ~/.config
cp -r kitty/* ~/.config/kitty/
cp -r wezterm/* ~/.config/wezterm/
cp -r hypr/* ~/.config/hypr/
cp -r waybar/* ~/.config/waybar/
cp -r rofi/* ~/.config/rofi/
cp -r dunst/* ~/.config/dunst/
cp starship/starship.toml ~/.config/

# Scripts (add ~/.local/bin to PATH in .bashrc/.zshrc)
mkdir -p ~/.local/bin
cp scripts/* ~/.local/bin/
chmod +x ~/.local/bin/*

# GTK dirs
mkdir -p ~/.config/gtk-3.0 ~/.config/gtk-4.0
```

## Dependencies

| Package | Purpose |
|---------|---------|
| `hyprland` | Window manager |
| `waybar` | Status bar |
| `kitty` / `wezterm` | Terminals |
| `rofi-wayland` | App launcher |
| `dunst` | Notifications |
| `hyprpaper` | Wallpaper daemon |
| `hyprlock` | Lock screen |
| `starship` | Shell prompt |
| `gum` | Interactive menus |
| `python3-pillow` | Color extraction (wallpaper-color, waybar-colors) |
| `sddm` + `qt6` | Login screen |
| `ttf-jetbrains-mono-nerd` `ttf-ubuntu-nerd` | Fonts |

```bash
# Arch/Manjaro
sudo pacman -S hyprland waybar kitty wezterm rofi-wayland dunst hyprpaper hyprlock starship gum python-pillow sddm qt6-base ttf-jetbrains-mono-nerd ttf-ubuntu-nerd

# Enable SDDM
sudo systemctl enable sddm
```

## Key Features

- **One-command theming:** `theme color #88c0d0` updates everything
- **Wallpaper-aware:** `theme autocolor` extracts accent from wallpaper
- **Multiple color modes:** Waybar supports accent, monochrome, normal (candy), adaptive (wallpaper-based)
- **Light/Dark mode:** Complete system toggle with matching wallpapers
- **SDDM integration:** Login screen matches desktop theme + wallpaper
- **Live reload:** No restart needed for most changes
- **GTK theming:** Generates GTK3/GTK4 CSS for consistent app appearance

## Screenshots

*(Add screenshots here)*

## License

Personal backup - adapt freely for your own setup.
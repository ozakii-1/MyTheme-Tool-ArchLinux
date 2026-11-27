local wezterm = require "wezterm"
local config = wezterm.config_builder()
local theme_mode = "dark"
local f = io.open(wezterm.home_dir .. "/.config/theme_mode", "r")
if f then
  theme_mode = f:read("*a"):gsub("%s+", "")
  f:close()
end

if theme_mode == "light" then
  config.colors = require("hash.colors_light")
  config.window_background_opacity = 1.0
else
  config.colors = require("hash.colors")
  config.window_background_opacity = 0.90
end

config.font = wezterm.font_with_fallback({
  "JetBrainsMono Nerd Font",
  "Ubuntu Nerd Font",
})

config.font_size = 13.0
config.window_background_opacity = 0.90

config.window_close_confirmation = "NeverPrompt"
config.use_fancy_tab_bar = false
config.hide_tab_bar_if_only_one_tab = true

-- Performance & Startup Optimizations
config.enable_wayland = true
config.front_end = "OpenGL"
config.check_for_updates = false

config.keys = require("hash.keys")

return config

-- ==============================================================================
-- Hyprland Lua Configuration - Nord Minimalist Focus & Study Setup
-- ==============================================================================

------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "eDP-1",
    mode     = "1920x1200@60",
    position = "auto",
    scale    = 1,
})

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = 1,
})

---------------------
---- MY PROGRAMS ----
---------------------

local terminal         = "wezterm"
local fallbackTerminal = "kitty"
local fileManager      = "nemo"
local menu             = "rofi -show drun"
local powerMenu        = "/home/wassim/.local/bin/powermenu.sh"
local clipMenu         = "cliphist list | rofi -dmenu -p 'Clipboard' | cliphist decode | wl-copy"

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function ()
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")
    hl.exec_cmd("waybar")
    hl.exec_cmd("systemctl --user start hyprpaper.service")
    hl.exec_cmd("dunst")
    hl.exec_cmd("hypridle")
    hl.exec_cmd("nm-applet --indicator")
    hl.exec_cmd("blueman-applet")
    hl.exec_cmd("wl-paste --type text --watch cliphist store")
    hl.exec_cmd("wl-paste --type image --watch cliphist store")
end)

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "22")
hl.env("XCURSOR_THEME", "Bibata-Modern-Ice")
hl.env("HYPRCURSOR_SIZE", "22")
hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("QT_QPA_PLATFORMTHEME", "qt5ct")
hl.env("QT_WAYLAND_DISABLE_WINDOWDECORATION", "1")
hl.env("QT_AUTO_SCREEN_SCALE_FACTOR", "1")
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 5,
        gaps_out = 10,
        border_size = 2,

        col = {
            active_border   = "rgba(c25afeee)",
            inactive_border = "rgba(22242ecc)",
        },

        resize_on_border = false,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 16,
        rounding_power = 2,

        active_opacity = 0.85,
        inactive_opacity = 0.78,

        shadow = {
            enabled      = true,
            range        = 12,
            render_power = 3,
            color        = "rgba(050508bb)",
        },

        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            vibrancy = 0.2,
        },
    },

    animations = {
        enabled = true,
    },
})

-- Animation Curves
hl.curve("easeOutQuint", { type = "bezier", points = { {0.23, 1}, {0.32, 1} } })
hl.curve("quick",        { type = "bezier", points = { {0.15, 0}, {0.1, 1} } })
hl.curve("smooth",       { type = "bezier", points = { {0.16, 1}, {0.3, 1} } })
hl.curve("bouncy",       { type = "bezier", points = { {0.05, 0.9}, {0.1, 1.1} } })
hl.curve("jelly",        { type = "bezier", points = { {0.34, 1.56}, {0.64, 1} } })
hl.curve("snappy",       { type = "bezier", points = { {0.2, 0.9}, {0.1, 1.0} } })

-- ANIMATION_SETTINGS_START
hl.animation({ leaf = "global",     enabled = true, speed = 5,   bezier = "smooth" })
hl.animation({ leaf = "windows",    enabled = true, speed = 5,   bezier = "smooth" })
hl.animation({ leaf = "windowsIn",  enabled = true, speed = 5,   bezier = "smooth", style = "popin 80%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 4.0, bezier = "smooth", style = "popin 80%" })
hl.animation({ leaf = "windowsMove",enabled = true, speed = 5,   bezier = "smooth" })
hl.animation({ leaf = "border",     enabled = true, speed = 4.0, bezier = "smooth" })
hl.animation({ leaf = "fade",       enabled = true, speed = 4.0, bezier = "smooth" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 5,   bezier = "smooth", style = "slide" })
-- ANIMATION_SETTINGS_END

hl.config({
    dwindle = {
        preserve_split = true,
    },
    master = {
        new_status = "master",
    },
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo   = true,
	disable_splash_rendering = true,
    },
})

---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout = "us",
        follow_mouse = 1,
        sensitivity = 0,

        touchpad = {
            natural_scroll = true,
            tap_to_click   = true,
            scroll_factor  = 0.8,
        },
    },
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Core Application Binds
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + Return", hl.dsp.exec_cmd(fallbackTerminal))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("rofi -show run"))
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(powerMenu))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(clipMenu))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd("/home/wassim/.local/bin/toggletheme"))

-- Window Management
hl.bind(mainMod .. " + Q", hl.dsp.window.close())
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + SHIFT + Q", hl.dsp.exit())

-- Focus Navigation (Arrows)
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Focus Navigation (Vim keys)
hl.bind(mainMod .. " + H", hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + L", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + K", hl.dsp.focus({ direction = "up" }))

-- Move Windows (Arrows)
hl.bind(mainMod .. " + SHIFT + left",  hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",    hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",  hl.dsp.window.move({ direction = "down" }))

-- Move Windows (Vim keys)
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + J", hl.dsp.window.move({ direction = "down" }))

-- Workspaces 1-9
for i = 1, 9 do
    hl.bind(mainMod .. " + " .. i,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. i, hl.dsp.window.move({ workspace = i }))
end

-- Mouse workspace scrolling
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move and resize windows with mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Screenshots
hl.bind("Print", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && dunstify 'Screenshot' 'Area copied to clipboard' -i camera-photo"))
hl.bind("SHIFT + Print", hl.dsp.exec_cmd("grim - | wl-copy && dunstify 'Screenshot' 'Full screen copied to clipboard' -i camera-photo"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("grim -g \"$(slurp)\" - | wl-copy && dunstify 'Screenshot' 'Area copied to clipboard' -i camera-photo"))

-- Laptop Multimedia & Hardware keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("pamixer -i 5"),                     { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("pamixer -d 5"),                     { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("pamixer -t"),                        { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("pamixer --default-source -t"),       { locked = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl set 5%+"),            { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl set 5%-"),            { locked = true, repeating = true })

hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })

--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    name  = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    name  = "pavucontrol-float",
    match = { class = "pavucontrol" },
    float = true,
})

hl.window_rule({
    name  = "nm-connection-editor-float",
    match = { class = "nm-connection-editor" },
    float = true,
})

hl.window_rule({
    name  = "blueman-manager-float",
    match = { class = "blueman-manager" },
    float = true,
})

hl.window_rule({
    name  = "file-roller-float",
    match = { class = "file-roller" },
    float = true,
})

hl.window_rule({
    name   = "google-calendar-float",
    match  = { class = "^chrome-calendar.*" },
    float  = true,
    size   = { 1100, 720 },
    center = true,
})

---------------------
---- LAYER RULES ----
---------------------

hl.layer_rule({
    name  = "dunst-blur",
    match = { namespace = "^dunst$" },
    blur  = true,
})

hl.layer_rule({
    name  = "rofi-blur",
    match = { namespace = "^rofi$" },
    blur  = true,
    ignore_alpha = 0.2,
})

-------------------------------------------------
---- AUTOMATIC WORKSPACE COMPACTION / ORDER ----
-------------------------------------------------

local is_compacting = false

local function compact_workspaces()
    if is_compacting then return end
    is_compacting = true

    local status, err = pcall(function()
        local windows = hl.get_windows()
        local ws_counts = {}
        for _, w in ipairs(windows) do
            if w.workspace and w.workspace.id and w.workspace.id > 0 then
                ws_counts[w.workspace.id] = (ws_counts[w.workspace.id] or 0) + 1
            end
        end

        local active_ids = {}
        for id, count in pairs(ws_counts) do
            if count > 0 then
                table.insert(active_ids, id)
            end
        end
        table.sort(active_ids)

        if #active_ids == 0 then
            return
        end

        local cur_ws = hl.get_active_workspace()
        local cur_active_id = cur_ws and cur_ws.id
        local max_active_id = active_ids[#active_ids]

        local needs_compact = false
        for idx, id in ipairs(active_ids) do
            if id ~= idx then
                needs_compact = true
                break
            end
        end

        if not needs_compact then
            if cur_active_id and cur_active_id > max_active_id and (ws_counts[cur_active_id] or 0) == 0 then
                hl.dispatch(hl.dsp.focus({ workspace = max_active_id }))
            end
            return
        end

        -- Compute target focus ID
        local target_focus = nil
        if cur_active_id then
            local id_map = {}
            for new_id, old_id in ipairs(active_ids) do
                id_map[old_id] = new_id
            end

            if id_map[cur_active_id] then
                target_focus = id_map[cur_active_id]
            else
                for _, old_id in ipairs(active_ids) do
                    if old_id >= cur_active_id then
                        target_focus = id_map[old_id]
                        break
                    end
                end
                if not target_focus then
                    target_focus = #active_ids
                end
            end
        end

        -- Relocate any empty workspaces occupying target IDs to temporary high IDs
        local all_ws = hl.get_workspaces()
        for _, ws in ipairs(all_ws) do
            if ws.id > 0 and (ws_counts[ws.id] or 0) == 0 and ws.id <= #active_ids then
                hl.dispatch(hl.dsp.workspace.change_id({ workspace = ws.id, id = 8000 + ws.id }))
            end
        end

        -- Compact workspaces in sequential order
        for new_id = 1, #active_ids do
            local old_id = active_ids[new_id]
            if old_id ~= new_id then
                hl.dispatch(hl.dsp.workspace.change_id({ workspace = old_id, id = new_id }))
                hl.dispatch(hl.dsp.workspace.rename({ workspace = new_id, name = tostring(new_id) }))
            end
        end

        -- Update focus
        if target_focus then
            hl.dispatch(hl.dsp.focus({ workspace = target_focus }))
        end
    end)

    if not status then
        print("[Hyprland Compact Workspaces Error]: " .. tostring(err))
    end

    is_compacting = false
end

local function schedule_compact()
    hl.timer(compact_workspaces, { timeout = 80, type = "oneshot" })
end

hl.on("window.destroy", function() schedule_compact() end)
hl.on("window.close", function() schedule_compact() end)
hl.on("workspace.removed", function() schedule_compact() end)



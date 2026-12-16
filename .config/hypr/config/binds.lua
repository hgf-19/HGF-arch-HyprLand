local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- " -- if you are not using UWSM, make this empty (e.g. "")


------------------
---- LAUNCHER ----
------------------

-- 1. Applications
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(TERMINAL),{description="Terminal"})
hl.bind(mainMod .. " + E",	hl.dsp.exec_cmd(FILES),{desc="File Manager"})
hl.bind(mainMod .. " + X",	hl.dsp.exec_cmd(EDITOR), {desc="Text Editor"})
hl.bind(mainMod .. " + C",	hl.dsp.exec_cmd(CALCULATOR),{desc="Calculator"})
hl.bind(mainMod .. " + W",	hl.dsp.exec_cmd(BROWSER),{desc="Brave Browser"})
hl.bind(mainMod .. " + F",	hl.dsp.exec_cmd(launchPrefix .."firefox"),{desc="Firefox"})
hl.bind(mainMod .. " + G",     hl.dsp.exec_cmd(PHOTO),{desc = "PhotoCraft"})
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"),{desc="Btop"})
hl.bind(mainMod .. " + ALT + T",     hl.dsp.exec_cmd(launchPrefix .. "Telegram"),{desc="Telegram"})

-- 2. Noctalia
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd("hyprctl reload"),{desc="Hyprland Reload"})
hl.bind(mainMod .. " + Grave", hl.dsp.exec_cmd(noctCall .. "settings-toggle"),{desc="Noctalia Settings"})
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(noctCall .. "panel-toggle omerfuyar/overview:panel"),{Overview})
hl.bind(mainMod .. " + Space", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"),{desc="Control Center"})
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"),{desc="Applications Launcher"})
hl.bind(mainMod .. " + Shift + D", hl.dsp.exec_cmd(launchPrefix .. "fuzzel"),{desc="Search Applications"})
hl.bind(mainMod .. " + period", hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"),{desc="Show Emoji"})
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(noctCall .. "wallpaper-next"),{desc="Random Wallpaper"})
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(noctCall .. "session lock"),{desc="Lock Screen"})
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"),{desc="Notification Center"})
hl.bind(mainMod .. " + Z",    hl.dsp.exec_cmd(noctCall .. "panel-toggle session"),{desc="Sessions"})
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"),{desc="Clipboard Toggle"})
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(noctCall .. "theme-mode-toggle"),{desc="Light/Dark Toggle"})
hl.bind(mainMod .. " + F1", hl.dsp.exec_cmd(noctCall .. "panel-toggle kenn/keybind-cheatsheet:cheatsheet"),{description = "CheatSheet"})
hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd(noctCall .. "panel-toggle linux-fertxo/hyprland-visual-editor:hve-panel"),{desc="HyprLand Visual Editor"})
hl.bind(mainMod .. " + Slash", hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"))
hl.bind(mainMod .. "+Shift+N", hl.dsp.exec_cmd(noctCall .. "panel-toggle noctalia/notes:panel"))

-- 3. Winboat - Windows Applications
-- Word, Excel, PowerPoint
hl.bind(mainMod .. " + CONTROL + W", hl.dsp.exec_cmd(launchPrefix .. "wordcraft %F"),{desc="Microsoft Word"})
hl.bind(mainMod .. " + CONTROL + E", hl.dsp.exec_cmd(launchPrefix .. "gridcraft %F"),{desc="Microsoft Excel"})
hl.bind(mainMod .. " + CONTROL + P", hl.dsp.exec_cmd(launchPrefix .. "deckcraft %F"),{desc="Microsoft PowerPoint"})

-- 4. Window Management
hl.bind(mainMod .. " + Escape",      hl.dsp.exec_cmd("tux-manager"))
hl.bind(mainMod .. " + Q",           hl.dsp.window.close(),{desc="Close Window"})
--hl.bind(mainMod, "Q", function() hl.dsp.window.close() end,{desc="Close Window"})
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }),{desc="Floating toggle"})
hl.bind(mainMod .. " + SHIFT + F",           hl.dsp.window.fullscreen(),{desc="Fullscreen"})
hl.bind(mainMod .. " + J",           hl.dsp.layout("togglesplit"),{desc="Split Toggle"})

-- Change focus
hl.bind(" ALT + Tab",   hl.dsp.exec_cmd(noctCall .. "window-switcher"),{desc="Change window"})
hl.bind(mainMod .. " + Tab", hl.dsp.focus({workspace = "previous"}),{desc="Change to previous workspace"})
hl.bind(mainMod .. " + Left",  hl.dsp.focus({ direction = "left" }),{desc="Change focus to left"})
hl.bind(mainMod .. " + Right", hl.dsp.focus({ direction = "right" }),{desc="Change focus to right"})
hl.bind(mainMod .. " + Up",    hl.dsp.focus({ direction = "up" }),{desc="Change focus to up"})
hl.bind(mainMod .. " + Down",  hl.dsp.focus({ direction = "down" }),{desc="Change focus to down"})
hl.bind("CONTROL + Tab",       hl.dsp.window.cycle_next()) -- change focus in acgive workspace
-- Special workspace (scratchpad)
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special" }),{desc="Move window to Special Workspace"})
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special(),{desc="Workspace Special"})


-- Move active window around workspaces & monitors
hl.bind(mainMod .. " + SHIFT + Up",                   hl.dsp.window.move({ direction = "u" }),{desc="Move window to upside"})
hl.bind(mainMod .. " + SHIFT + Right",                hl.dsp.window.move({ direction = "r" }),{desc="Move window to rightside"})
hl.bind(mainMod .. " + SHIFT + Left",                 hl.dsp.window.move({ direction = "l" }),{desc="Move window to leftside"})
hl.bind(mainMod .. " + SHIFT + Down",                 hl.dsp.window.move({ direction = "d" }),{desc="Move window to downside"})
--hl.bind(mainMod .. " + SHIFT + 1",                    hl.dsp.window.move({ monitor = MONITOR1 }))
--hl.bind(mainMod .. " + SHIFT + 2",                    hl.dsp.window.move({ monitor = MONITOR2 }))
--hl.bind(mainMod .. " + SHIFT + 3",                    hl.dsp.window.move({ monitor = MONITOR3 }))
hl.bind(mainMod .. " + SHIFT + mouse_up",             hl.dsp.window.move({ monitor   = "-1" }),{desc="Change Workspace +1"})
hl.bind(mainMod .. " + SHIFT + mouse_down",           hl.dsp.window.move({ monitor   = "+1" }),{desc="Change Workspace -1"})
hl.bind(mainMod .. " + CONTROL + SHIFT + Right",      hl.dsp.window.move({ workspace = "m+1" }),{desc="Move Window to Workspace +1"})
hl.bind(mainMod .. " + CONTROL + SHIFT + Left",       hl.dsp.window.move({ workspace = "m-1" }),{desc="Move Window to Workspace -1"})
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_down", hl.dsp.window.move({ workspace = "m+1" }),{desc="Move Window to Workspace +1"})
hl.bind(mainMod .. " + CONTROL + SHIFT + mouse_up",   hl.dsp.window.move({ workspace = "m-1" }),{desc="Move Window to Workspace -1"})

for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = "m~" .. i }),{description="Move Window to Workspace " .. 1})
    end

    -- Move & Resize with mouse
    hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),{desc="Drag Window"})
    hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(),{desc="Resize Window"})

    -- Zoom
    local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    if (zoomvalue + value) > 3.0 then
        hl.config({ cursor = { zoom_factor = 3.0 } })
        elseif (zoomvalue + value) < 1.0 then
            hl.config({ cursor = { zoom_factor = 1.0 } })
            else
                hl.config({ cursor = { zoom_factor = zoomvalue + value } })
                end
                end
                hl.bind(mainMod .. " + Minus", function() zoomfunction(-0.3) end, { repeating = true})
                hl.bind(mainMod .. " + Plus", function() zoomfunction(0.3) end, { repeating = true })

                --# Zoom with keypad
                hl.bind(mainMod .. " + code:82", function() zoomfunction(-0.3) end, { repeating = true })
                hl.bind(mainMod .. " + code:86", function() zoomfunction(0.3) end, { repeating = true })



-- 5. Media
-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),   { locked = true, repeating = true },{desc="Volume up"})
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true },{desc="Volume down"})
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true },{desc="Volume mute"})
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noctCall .. "mic-mute"),    { locked = true },{desc="Mic mute"})

-- Media
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(noctCall .. "media next"),     { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })

-- Brightness
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noctCall .. "brightness-up"),   { locked = true, repeating = true },{desc="Brightness up"})
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true },{desc="Brightness down"})

-------------------
---- UTILITIES ----
-------------------

-- 6. Utilities
hl.bind("Print", hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"),{desc="Fullscreen Screenshotssss"})
hl.bind(mainMod .. " + P",     hl.dsp.exec_cmd("hyprpicker -a -n"),{desc="Color Pickerss"})
hl.bind(mainMod .. " + Print",               hl.dsp.exec_cmd(noctCall .. "screenshot-region"),{desc="Region Screenshot"})


-------------------------------
---- WORKSPACES & MONITORS ----
-------------------------------

-- Focus on monitors
hl.bind(mainMod .. " + 1", hl.dsp.focus({ monitor = MONITOR1 }))
hl.bind(mainMod .. " + 2", hl.dsp.focus({ monitor = MONITOR2 }))
hl.bind(mainMod .. " + 3", hl.dsp.focus({ monitor = MONITOR3 }))

-- Focus on workspace number
-- Absolute
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + ALT + " .. key, hl.dsp.focus({ workspace = i }))
end
-- Relative
for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = "m~" .. i }))
end

-- Move to adjacent workspaces and next empty on a given monitor
hl.bind(mainMod .. " + CONTROL + Right",       hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + Left",        hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + Down",        hl.dsp.focus({ workspace = "emptym" }))

-- Scroll through existing workspaces & monitors
hl.bind(mainMod .. " + mouse_down",           hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + mouse_up",             hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + mouse_up",   hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + mouse_down", hl.dsp.focus({ workspace = "m+1" }))



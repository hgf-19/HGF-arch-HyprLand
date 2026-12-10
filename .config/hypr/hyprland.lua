-- CachyOS Hyprland Configuration

require("config.animations")
require("config.autostart")
require("config.colors")
require("config.decorations")
require("config.variables")
require("config.environment")
require("config.inputs")
require("config.binds")
require("config.misc")
require("config.monitors")
require("config.windowrules")
require("config.workspaces")


-- For KDE Plasma Theming
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")

env = G_MESSAGES_DEBUG,all
env = XDG_MENU_PREFIX,hypr




-- Workspace Name
hl.workspace_rule({ workspace = "1", default_name = "1" })
hl.workspace_rule({ workspace = "2", default_name = "2" })
hl.workspace_rule({ workspace = "3", default_name = "3" })
hl.workspace_rule({ workspace = "4", default_name = "4" })
hl.workspace_rule({ workspace = "5", default_name = "5" })
hl.workspace_rule({ workspace = "6", default_name = "6" })



--hl.dispatch("exec_once","/usr/lib/pam_kwallet_init")
--hl.dispatch("exec_once","/usr/lib/polkit-kde-authentication-agent-1")

hl.on("hyprland.start", function()
--hl.exec_cmd("noctalia")
hl.exec_cmd("/usr/lib/hyprpolkitagent")
end)


-- For Noctalia Color templates
require("noctalia").apply_theme()


-- Added by Hyprland Settings (Noctalia plugin): loads the file its panel writes.
-- Move it up if a later block here must win over the panel.
require("hyprland-settings")

-- >>> HYPRLAND VISUAL EDITOR (HVE) <<<
pcall(function() dofile(os.getenv("HOME") .. "/.cache/noctalia/HVE/overlay.lua") end)
-- <<< HYPRLAND VISUAL EDITOR (HVE) <<<

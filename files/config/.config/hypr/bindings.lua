-- Keep only your personal keybinding overrides here. Add new bindings or
-- unbind defaults before replacing them.

-- See current bindings and descriptions:
--   omarchy menu keybindings --print

-- To disable every Omarchy default binding, set this in
-- ~/.config/hypr/hyprland.lua before require("default.hypr.omarchy"), then add
-- only the bindings you want below:
--   omarchy_default_bindings = false

-- To disable all preinstalled app/webapp bindings, set:
--   omarchy_preinstalled_bindings = false

-- Add a new binding.
-- o.bind("SUPER + SHIFT + R", "SSH", "alacritty -e ssh your-server")

-- Change an existing binding by unbinding it first, then binding the key again.
-- This example changes SUPER+SPACE from the launcher to the Omarchy root menu.
-- hl.unbind("SUPER + SPACE")
-- o.bind("SUPER + SPACE", "Omarchy menu", "omarchy-menu toggle root")

-- Disable a default binding without replacing it.
-- hl.unbind("SUPER + SHIFT + B")

-- Logitech MX Keys examples:
-- o.bind("SUPER + SHIFT + S", nil, "omarchy-capture-screenshot")
-- o.bind("SUPER + H", nil, "voxtype record toggle")
-- o.bind("SUPER + PERIOD", nil, "omarchy-shell shell toggle omarchy.emojis")

-- Pomodoro Timer shortcuts
o.bind("SUPER + ALT + P", "Pomodoro: Start", "omarchy-pomodoro start 25 5")
o.bind("SUPER + ALT + O", "Pomodoro: Pause/Resume", "omarchy-pomodoro toggle-pause")
o.bind("SUPER + ALT + N", "Pomodoro: Skip Phase", "omarchy-pomodoro skip")
o.bind("SUPER + ALT + X", "Pomodoro: Stop", "omarchy-pomodoro stop")

-- Custom Volume Keybinds
o.bind("SUPER + Prior", "Volume up", "omarchy-audio-output-volume raise", { repeating = true })
o.bind("SUPER + Next", "Volume down", "omarchy-audio-output-volume lower", { repeating = true })

-- Custom Brightness Keybinds
o.bind("SUPER + ALT + Prior", "Brightness up", "omarchy-brightness-display +5%", { repeating = true })
o.bind("SUPER + ALT + Next", "Brightness down", "omarchy-brightness-display 5%-", { repeating = true })

-- o.rebind("SUPER + SHIFT + F", "Dolphin", {
--   launch = "dolphin"
-- })

-- XPPen Tablet Headless
o.bind("SUPER + ALT + T", "XPPen Tablet Headless", "gtk-launch xppentablet-headless")

-- flea --default: begin. Written by `flea --default`; `flea --default off` removes the block whole.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + SHIFT + F", "File manager", { launch = 'flea --gui' })
hl.unbind("SUPER + ALT + SHIFT + F")
o.bind("SUPER + ALT + SHIFT + F", "File manager (cwd)", { launch = 'flea --gui "$(omarchy-cmd-terminal-cwd)"' })
-- flea --default: end.

-- flea --picker: begin. Written by `flea --picker`; `flea --picker off` removes the block whole.
o.window("com.thisisgm.flea.picker", { tag = "+floating-window" })
-- flea --picker: end.

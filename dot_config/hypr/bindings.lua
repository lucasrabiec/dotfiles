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

-- Move focus with SUPER + vim navigation
o.bind("SUPER + H", "Focus on left window", hl.dsp.focus({ direction = "l" }))
hl.unbind("SUPER + L") -- old toggle workspace layout (dwindle/scrolling)
o.bind("SUPER + L", "Focus on right window", hl.dsp.focus({ direction = "r" }))
hl.unbind("SUPER + K") -- old show keybindings
o.bind("SUPER + K", "Focus on above window", hl.dsp.focus({ direction = "u" }))
hl.unbind("SUPER + J") -- old toggle window split
o.bind("SUPER + J", "Focus on below window", hl.dsp.focus({ direction = "d" }))

-- Swap active window with the one next to it with SUPER + SHIFT + vim nav
o.bind("SUPER + SHIFT + H", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("SUPER + SHIFT + L", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("SUPER + SHIFT + K", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("SUPER + SHIFT + J", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- Scroll workspaces on current monitor with SUPER + CTRL + SHIFT + h/l
-- (CTRL + SHIFT + ALT + h/l is left for tmux window switching)
o.bind("SUPER + CTRL + SHIFT + H", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("SUPER + CTRL + SHIFT + L", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))

-- Toggle split
o.bind("SUPER + R", "Toggle window split", hl.dsp.layout("togglesplit"))

-- Toggle workspace layout (dwindle/layout)
o.bind("SUPER + BACKSLASH", "Toggle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

-- Show keybindings
o.bind("SUPER + K", "Keybindings", "omarchy-menu-keybindings")

-- Toggle window floating/tiling and center it
hl.unbind("SUPER + T") -- old toggle floating/tiling only
o.bind("SUPER + T", "Toggle window floating/tiling", function()
	hl.dispatch(hl.dsp.window.float({ action = "toggle" }))
	hl.dispatch(hl.dsp.window.center())
end)

-- Tmux: start server first so continuum restores saved sessions, then attach
-- (default binding creates an extra "Work" session on cold start)
hl.unbind("SUPER + ALT + RETURN")
o.bind(
	"SUPER + ALT + RETURN",
	"Tmux",
	[[omarchy-launch-terminal bash -c 'tmux has-session 2>/dev/null || { tmux start-server; sleep 1; }; tmux attach || tmux new']]
)

-- Email: Evolution instead of Omarchy's HEY web app
o.rebind("SUPER + SHIFT + E", "Email", "uwsm-app -- evolution")
o.rebind("SUPER + SHIFT + ALT + E", "New email", "uwsm-app -- evolution mailto:")

-- Lock screen with Scroll Lock (Fn + Del on Nova custom keyboard)
o.bind("Scroll_Lock", "Lock system", "omarchy-system-lock")

-- Restart Hyprland in case of error
o.bind("SUPER + CTRL + HOME", "Restart Hyperland", "hyprctl dispatch exit && Hyprland")

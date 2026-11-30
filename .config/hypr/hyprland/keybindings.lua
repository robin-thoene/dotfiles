---@diagnostic disable: undefined-global

local confVars = require("hyprland/variables")

-- Common
hl.bind(confVars.keybinds.mainMod .. " + RETURN", hl.dsp.exec_cmd(confVars.applications.terminal))
hl.bind(confVars.keybinds.mainMod .. " + SHIFT + Q", hl.dsp.window.close())
hl.bind(
	confVars.keybinds.mainMod .. " + T",
	hl.dsp.exec_cmd(confVars.applications.terminal .. " -e " .. confVars.applications.fileManager)
)
hl.bind(
	confVars.keybinds.mainMod .. " + R",
	hl.dsp.exec_cmd(
		confVars.applications.terminal
			.. " -e "
			.. confVars.applications.notes.app
			.. " "
			.. confVars.applications.notes.dir
	)
)
hl.bind(confVars.keybinds.mainMod .. " + Q", hl.dsp.exec_cmd(confVars.applications.browser))
hl.bind(confVars.keybinds.mainMod .. " + D", hl.dsp.exec_cmd(confVars.applications.launcher))
hl.bind(confVars.keybinds.mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(confVars.keybinds.mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))
hl.bind(confVars.keybinds.mainMod .. " + ESCAPE", hl.dsp.exec_cmd("hyprlock --no-fade-in --grace 0"))
-- Screenshot area selection to clipboard
hl.bind(confVars.keybinds.mainMod .. " + SHIFT + P", hl.dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy'))
-- Movement bindings
for direction, keys in pairs(confVars.keybinds.movement) do
	for _, key in ipairs({ keys.main, keys.alt }) do
		-- Move focus
		hl.bind(confVars.keybinds.mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
		-- Move window
		hl.bind(confVars.keybinds.mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
	end
end
-- Switch workspace / move active window to workspace
for i = 1, 10 do
	local key = i % 10
	hl.bind(confVars.keybinds.mainMod .. " + " .. key, hl.dsp.focus({ workspace = i }))
	hl.bind(confVars.keybinds.mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end
-- Toggle between previous and current workspace
hl.bind(confVars.keybinds.mainMod .. " + TAB", hl.dsp.focus({ workspace = "previous" }))
-- Scratchpad
hl.bind(confVars.keybinds.mainMod .. " + S", hl.dsp.workspace.toggle_special("magic"))
hl.bind(confVars.keybinds.mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))
-- Multimedia keys for volume, playback control and brightness
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })
-- Enable moving windows with the mouse
hl.bind("ALT + mouse:272", hl.dsp.window.drag(), { mouse = true })
-- Zoom
hl.bind(confVars.keybinds.mainMod .. " + SHIFT + equal", function()
	local targetMonitor = "eDP-1"
	local normalScale = 1.0
	local zoomedScale = 1.5666666667
	local currentScale = hl.get_monitor(targetMonitor).scale

	if currentScale > normalScale then
		hl.monitor({
			output = targetMonitor,
			mode = "preferred",
			position = "auto",
			scale = normalScale,
		})
	else
		hl.monitor({
			output = targetMonitor,
			mode = "preferred",
			position = "auto",
			scale = zoomedScale,
		})
	end
end)

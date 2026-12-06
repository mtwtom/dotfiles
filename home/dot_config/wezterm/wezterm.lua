local wezterm = require("wezterm")
local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

config.automatically_reload_config = true

config.use_ime = true

--config.default_prog = {
--	"powershell.exe",
--	"-NoLogo",
--	"-NoExit",
--	"-ExecutionPolicy",
--	"Bypass",
--}
config.default_prog = {
	"pwsh.exe",
	"-NoExit",
}

config.font_size = 11

config.window_background_opacity = 0.95
config.macos_window_background_blur = 20
config.window_decorations = "RESIZE"
config.window_frame = {
	inactive_titlebar_bg = "none",
	active_titlebar_bg = "none",
}
config.window_background_gradient = {
	colors = { "#060618" },
}

require("keymaps").apply_to_config(config)
require("tab").apply_to_config(config)
require("statusbar").apply_to_config(config)

return config

local wezterm = require("wezterm")
local config = {}

if wezterm.config_builder then
	config = wezterm.config_builder()
end

config.automatically_reload_config = true

config.use_ime = true

-- macOS だけ、Ctrl 付きのキーも日本語入力に渡す。
-- 確定前の文字を Ctrl+H で 1 文字ずつ消したり、Ctrl+J / K / L で変換したりできるようにする。
if wezterm.target_triple:find("darwin") then
	config.macos_forward_to_ime_modifier_mask = "SHIFT|CTRL"
end

-- Windows だけ pwsh を起動する。macOS / Linux はログインシェル（既定）のまま。
if wezterm.target_triple:find("windows") then
	config.default_prog = { "pwsh.exe", "-NoExit" }
end

-- 内蔵の Nerd Font は古く、eza が使う新しいアイコン（.yml の U+E8EB など）が無いので、
-- 最新の Symbols Nerd Font Mono を代替フォントにする（scoop: nerd-fonts/NerdFontsSymbolsOnly）
config.font = wezterm.font_with_fallback({
	"JetBrains Mono",
	"Symbols Nerd Font Mono",
})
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

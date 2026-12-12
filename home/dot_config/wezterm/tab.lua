local wezterm = require("wezterm")
local module = {}

-- Custom tab titles (tab_id -> string or nil)
module.custom_title = {}

-- =============================================================================
-- 定数
-- =============================================================================

local TAB_COLORS = {
	foreground_inactive	= "#FFFFFF",
	background_inactive	= "#999999",
	foreground_active	= "#FFFFFF",
	background_active	= "#3b47e3",
}

local ICONS = {
-- https://wezterm.org/config/lua/wezterm/nerdfonts.html
	-- Nerd Fonts に Claude のロゴが無いため、近い形の U+273B で代用
	claude		= "\u{273B}",
	nvim		= wezterm.nerdfonts.custom_neovim,
	vim			= wezterm.nerdfonts.dev_vim,
	lazygit		= wezterm.nerdfonts.oct_git_compare,
	git			= wezterm.nerdfonts.fa_git,
	pwsh		= wezterm.nerdfonts.cod_terminal_powershell,
	powershell	= wezterm.nerdfonts.cod_terminal_powershell,
	cmd			= wezterm.nerdfonts.cod_terminal_cmd,
	python		= wezterm.nerdfonts.dev_python,
	node		= wezterm.nerdfonts.mdi_hexagon,
	docker		= wezterm.nerdfonts.linux_docker,
	code		= wezterm.nerdfonts.cod_vscode,
	wsl			= wezterm.nerdfonts.cod_terminal_linux,
	ubuntu		= wezterm.nerdfonts.cod_terminal_linux,

	fallback	= wezterm.nerdfonts.fa_terminal,
}

local ICON_COLORS = {
	claude		= "#D97757",
	nvim		= "#57A143",
	vim			= "#069700",
	lazygit		= "#eb4d28",
	git			= "#eb4d28",
	pwsh		= "#57A143",
	powershell	= "#57A143",
	cmd			= "#57A143",
	python		= "#57A143",
	node		= "#57A143",
	docker		= "#57A143",
	code		= "#22a6f2",
	wsl			= "#df4e1c",
	ubuntu		= "#df4e1c",

	fallback	= "#C0C0C0",
}

-- =============================================================================
-- ヘルパー関数
-- =============================================================================

local function basename(path)
	return string.gsub(path or "", "(.*[/\\])(.*)", "%2")
end

-- Windows向け: "nvim.exe" -> "nvim"
local function normalize_proc(name)
	name = (name or ""):lower()
	name = name:gsub("%.exe$", "")
	return name
end

-- Claude Code はタイトルを「<状態記号> <会話の要約>」にする（✳ は待機中、他は処理中）
local CLAUDE_TITLE_MARKERS = { "✳", "◐", "◓", "◑", "◒", "⠂", "⠐" }

local function is_claude_title(title)
	for _, marker in ipairs(CLAUDE_TITLE_MARKERS) do
		if title:sub(1, #marker + 1) == marker .. " " then
			return true
		end
	end
	return false
end

local function get_icon_and_color(process_name, pane_title, domain_name)
	local proc = normalize_proc(process_name)
	local title = (pane_title or ""):lower()
	local domain = (domain_name or ""):lower()

	-- 会話の要約に "vim" などが含まれても誤判定しないよう最初に判定する
	if proc == "claude" or is_claude_title(pane_title or "") then
		return ICONS.claude, ICON_COLORS.claude
	end

	-- Vim のタイトルは「<ファイル名> (<パス>) - VIM」なので、パスに "nvim" が
	-- 含まれても誤判定しないよう、プロセス名と末尾の "- VIM" を nvim より先に見る
	if proc == "vim" or (proc ~= "nvim" and title:find(" %- vim%d*$")) then
		return ICONS.vim, ICON_COLORS.vim
	end

	-- pane_title は "nvim" そのものにならないことが多いので find にしておく
	if proc == "nvim" or title:find("nvim", 1, true) then
		return ICONS.nvim, ICON_COLORS.nvim
	end

	if title:find("vim", 1, true) then
		return ICONS.vim, ICON_COLORS.vim
	end

	-- 追加で必要ならここに判定を増やす
	-- 例: lazygit
	if proc == "lazygit" or title:find("lazygit", 1, true) then
		return ICONS.lazygit, ICON_COLORS.lazygit
	end

	if domain:find("wsl", 1, true)
		or domain:find("ubuntu", 1, true)
		or title:find("ubuntu", 1, true)
		or title:find("wsl", 1, true)
	then
		return ICONS.ubuntu, ICON_COLORS.ubuntu
	end

	return ICONS.fallback, ICON_COLORS.fallback
end

local function get_tab_colors(is_active)
	if is_active then
		return TAB_COLORS.background_active, TAB_COLORS.foreground_active
	else
		return TAB_COLORS.background_inactive, TAB_COLORS.foreground_inactive
	end
end

-- =============================================================================
-- メイン処理
-- =============================================================================

function module.apply_to_config(config)
	config.use_fancy_tab_bar = false
	config.show_new_tab_button_in_tab_bar = false
	config.tab_max_width = 20
	config.colors = {
		tab_bar = {
			background = "transparent"
		},
	}

	wezterm.on("format-tab-title", function(tab, _, _, _, _, max_width)
		local pane = tab.active_pane
		local process_name = basename(pane.foreground_process_name)
		local pane_title = pane.title or ""

		-- タブの装飾
		local SOLID_LEFT_ARROW = wezterm.nerdfonts.ple_lower_right_triangle
		local SOLID_LEFT_CIRCLE = wezterm.nerdfonts.ple_left_half_circle_thick
		local SOLID_RIGHT_ARROW = wezterm.nerdfonts.ple_upper_left_triangle
		local SOLID_RIGHT_CIRCLE = wezterm.nerdfonts.ple_right_half_circle_thick

		-- タブの色
		local background, foreground = get_tab_colors(tab.is_active)
		local edge_background = "transparent"
		local edge_foreground = background

		-- タイトルテキスト（カスタム > tab_title > pane_title > process_name）
		local custom = module.custom_title[tab.tab_id]
		  or ((tab.tab_title and tab.tab_title ~= "") and tab.tab_title or nil)
		
		local title_text = custom
		  or ((pane_title ~= "") and pane_title or nil)
		  or ((process_name ~= "") and process_name or nil)
		  or "-"
		
		-- アイコン
		local icon, icon_color = get_icon_and_color(process_name, pane_title, pane.domain_name)
		
		-- タイトルの整形（アイコン分ちょい引く）
		local title = " " .. wezterm.truncate_right(title_text, max_width - 7) .. " "
		
		return {
			{ Background = { Color = edge_background } },
			{ Text = " " },
			{ Foreground = { Color = icon_color } },
			{ Text = icon },
			{ Text = " " },
			{ Foreground = { Color = edge_foreground } },
			{ Text = SOLID_LEFT_CIRCLE },

			{ Background = { Color = background } },
			{ Foreground = { Color = foreground } },
			{ Attribute = { Intensity = "Bold" } },
			{ Text = title },
			{ Attribute = { Intensity = "Normal" } },
			{ Background = { Color = edge_background } },
			{ Foreground = { Color = edge_foreground } },
			{ Text = SOLID_RIGHT_CIRCLE },
		}
	end)
end

return module

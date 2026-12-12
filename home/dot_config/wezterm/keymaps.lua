local wezterm = require ("wezterm")
local act = wezterm.action

local module = {}

local leader = { key = "s", mods = "CTRL", timeout_milliseconds = 2000 }

local keys = {
	-- Tab移動
	{ key = "Tab", mods = "CTRL", action = act.ActivateTabRelative(1) },
	{ key = "Tab", mods = "SHIFT|CTRL", action = act.ActivateTabRelative(-1) },
	{ key = "n", mods = "LEADER", action = act.ActivateTabRelative(1) },
	{ key = "p", mods = "LEADER", action = act.ActivateTabRelative(-1) },
	-- Tab切り替え Ctrl + 数字
	{ key = "1", mods = "CTRL", action = act.ActivateTab(0) },
	{ key = "2", mods = "CTRL", action = act.ActivateTab(1) },
	{ key = "3", mods = "CTRL", action = act.ActivateTab(2) },
	{ key = "4", mods = "CTRL", action = act.ActivateTab(3) },
	{ key = "5", mods = "CTRL", action = act.ActivateTab(4) },
	{ key = "6", mods = "CTRL", action = act.ActivateTab(5) },
	{ key = "7", mods = "CTRL", action = act.ActivateTab(6) },
	{ key = "8", mods = "CTRL", action = act.ActivateTab(7) },
	{ key = "9", mods = "CTRL", action = act.ActivateTab(-1) },
	-- Tab新規作成
	{ key = "t", mods = "SHIFT|CTRL", action = act({ SpawnTab = "CurrentPaneDomain"}) },
	{ key = "t", mods = "LEADER", action = act({ SpawnTab = "CurrentPaneDomain"}) },
	-- Tabを閉じる（Ctrl+W はシェルや Vim の単語削除と被るので LEADER にする）
	{ key = "w", mods = "LEADER", action = act({ CloseCurrentTab = { confirm = true } }) },

	-- Pane作成・分割
	{ key = "s", mods = "LEADER", action = act.SplitVertical({ domain = "CurrentPaneDomain" }) },
	{ key = "v", mods = "LEADER", action = act.SplitHorizontal({ domain = "CurrentPaneDomain" }) },
	-- Pane移動
	{ key = "h", mods = "LEADER", action = act.ActivatePaneDirection("Left") },
	{ key = "l", mods = "LEADER", action = act.ActivatePaneDirection("Right") },
	{ key = "k", mods = "LEADER", action = act.ActivatePaneDirection("Up") },
	{ key = "j", mods = "LEADER", action = act.ActivatePaneDirection("Down") },
	-- Paneサイズ変更 Ctrl + Alt + 矢印（境界を矢印の方向へ 2 セル動かす）
	{ key = "LeftArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Left", 2 }) },
	{ key = "RightArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Right", 2 }) },
	{ key = "UpArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Up", 2 }) },
	{ key = "DownArrow", mods = "CTRL|ALT", action = act.AdjustPaneSize({ "Down", 2 }) },
	-- Paneを閉じる
	{ key = "q", mods = "LEADER", action = act({ CloseCurrentPane = { confirm = true } }) },

	-- フォントサイズ切り替え
	{ key = "+", mods = "CTRL", action = act.IncreaseFontSize },
	{ key = "+", mods = "SHIFT|CTRL", action = act.IncreaseFontSize },
	{ key = "-", mods = "CTRL", action = act.DecreaseFontSize },
	-- フォントサイズリセット
	{ key = "0", mods = "CTRL", action = act.ResetFontSize },

	-- クリップボードからペースト
	{ key = "V", mods = "SHIFT|CTRL", action = act.PasteFrom("Clipboard") },

	-- コマンドパレット
	{ key = "P", mods = "SHIFT|CTRL", action = act.ActivateCommandPalette },

	-- 設定再読み込み
	{ key = "R", mods = "SHIFT|CTRL", action = act.ReloadConfiguration },

	-- 画面フルスクリーン切り替え
	{ key = "Enter", mods = "ALT", action = act.ToggleFullScreen },
	-- Copy mode
	{
		key = "x",
		mods = "CTRL",
		action = act.Multiple({
			act.ActivateCopyMode,
			act.CopyMode("ClearPattern"),
			act.CopyMode("ClearSelectionMode"),
			act.CopyMode("MoveToViewportMiddle"),
		}),
	},

	-- Search mode
	{
		key = "f",
		mods = "SHIFT|CTRL",
		action = act.Multiple({
			act.Search("CurrentSelectionOrEmptyString"),
			act.CopyMode("ClearPattern"),
			act.CopyMode("ClearSelectionMode"),
		}),
	},
}

local key_tables = {
	copy_mode = {
		-- モードの終了
		{ key = "c", mods = "CTRL", action = act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } }) },
		{ key = "q", mods = "NONE", action = act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } }) },
		{ key = "Escape", mods = "NONE", action = act.Multiple({ "ScrollToBottom", { CopyMode = "Close" } }) },
		
		-- Vim風のキーバインド
		{ key = "h", mods = "NONE", action = act.CopyMode("MoveLeft") },
		{ key = "j", mods = "NONE", action = act.CopyMode("MoveDown") },
		{ key = "k", mods = "NONE", action = act.CopyMode("MoveUp") },
		{ key = "l", mods = "NONE", action = act.CopyMode("MoveRight") },
		{ key = "0", mods = "NONE", action = act.CopyMode("MoveToStartOfLine") },
		{ key = "^", mods = "NONE", action = act.CopyMode("MoveToStartOfLineContent") },
		{ key = "$", mods = "NONE", action = act.CopyMode("MoveToEndOfLineContent") },
		{ key = ",", mods = "NONE", action = act.CopyMode("JumpReverse") },
		{ key = ";", mods = "NONE", action = act.CopyMode("JumpAgain") },
		{ key = "g", mods = "NONE", action = act.CopyMode("MoveToScrollbackTop") },
		{ key = "G", mods = "NONE", action = act.CopyMode("MoveToScrollbackBottom") },
		{ key = "w", mods = "NONE", action = act.CopyMode("MoveForwardWord") },
		{ key = "e", mods = "NONE", action = act.CopyMode("MoveForwardWordEnd") },
		{ key = "b", mods = "NONE", action = act.CopyMode("MoveBackwardWord") },
		{ key = "t", mods = "NONE", action = act.CopyMode({ JumpForward = { prev_char = true } }) },
		{ key = "f", mods = "NONE", action = act.CopyMode({ JumpForward = { prev_char = false } }) },
		{ key = "T", mods = "NONE", action = act.CopyMode({ JumpBackward = { prev_char = true } }) },
		{ key = "F", mods = "NONE", action = act.CopyMode({ JumpBackward = { prev_char = false } }) },
		{ key = "H", mods = "NONE", action = act.CopyMode("MoveToViewportTop") },
		{ key = "L", mods = "NONE", action = act.CopyMode("MoveToViewportBottom") },
		{ key = "O", mods = "NONE", action = act.CopyMode("MoveToSelectionOtherEndHoriz") },
		{ key = "M", mods = "NONE", action = act.CopyMode("MoveToViewportMiddle") },
		{ key = "o", mods = "NONE", action = act.CopyMode("MoveToSelectionOtherEnd") },
		{ key = "m", mods = "ALT", action = act.CopyMode("MoveToStartOfLineContent") },
		{ key = "b", mods = "CTRL", action = act.CopyMode("PageUp") },
		{ key = "f", mods = "CTRL", action = act.CopyMode("PageDown") },
		{ key = "u", mods = "CTRL", action = act.CopyMode({ MoveByPage = -0.5 }) },
		{ key = "d", mods = "CTRL", action = act.CopyMode({ MoveByPage = 0.5 }) },
		{ key = "v", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Cell" }) },
		{ key = "v", mods = "CTRL", action = act.CopyMode({ SetSelectionMode = "Block" }) },
		{ key = "V", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "Line" }) },
		{ key = "n", mods = "ALT|CTRL", action = act.CopyMode("PageUp") },
		{ key = "p", mods = "ALT|CTRL", action = act.CopyMode("PageDown") },

		-- 検索結果へジャンプ
		{ key = "n", mods = "CTRL", action = act.CopyMode("NextMatch") },
		{ key = "p", mods = "CTRL", action = act.CopyMode("PriorMatch") },
		-- 検索モードへ
		{ key = "/", mods = "NONE", action = act.Search("CurrentSelectionOrEmptyString") },
		{
			key = "y",
			mods = "NONE",
			action = act.Multiple({
				{ CopyTo = "ClipboardAndPrimarySelection" },
				{ Multiple = { "ScrollToBottom", { CopyMode = "Close" } } },
			}),
		},

		{ key = "[", mods = "ALT", action = act.ScrollToPrompt(-1) },
		{ key = "]", mods = "ALT", action = act.ScrollToPrompt(1) },
		-- コマンドの入力領域(Inputゾーン)単位でカーソル移動
		{ key = "[", mods = "NONE", action = act.CopyMode({ MoveBackwardZoneOfType = "Input" }) },
		{ key = "]", mods = "NONE", action = act.CopyMode({ MoveForwardZoneOfType = "Input" }) },
		-- セマンティックゾーン選択モード開始(現在位置のゾーン全体を選択)
		{ key = "z", mods = "NONE", action = act.CopyMode({ SetSelectionMode = "SemanticZone" }) },
		-- CopyMode中のペーストはモードを終了してからペースト
		{
			key = "v",
			mods = "SUPER",
			action = act.Multiple({
				"ScrollToBottom",
				{ CopyMode = "Close" },
				act.PasteFrom("Clipboard"),
			}),
		},
	},
}

function module.apply_to_config(config)
	config.disable_default_key_bindings = true
	config.keys = keys
	config.key_tables = key_tables
	config.leader = leader
end

return module

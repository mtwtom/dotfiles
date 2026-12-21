-- mtwnight: Neovim 用のカラースキーム。
-- Vim の Mtwtheme（~/.config/vim/colors/Mtwtheme.vim）と同じ見た目にしている。色を変えるときは両方を直す。
-- Vim は端末の 256 色で表示するので、ここでは WezTerm の標準パレットで表示される色を書いている。

vim.cmd.highlight("clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd.syntax("reset")
end

vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "mtwnight"

-- キーは Mtwtheme.vim の 256 色の番号に対応する。
local c = {
	black = "#000000", -- 0
	darkred = "#cc5555", -- 1
	darkgreen = "#55cc55", -- 2
	darkyellow = "#cdcd55", -- 3
	darkblue = "#5455cb", -- 4
	darkmagenta = "#cc55cc", -- 5
	darkcyan = "#7acaca", -- 6
	lightgray = "#cccccc", -- 7
	gray = "#555555", -- 8
	red = "#ff5555", -- 9
	green = "#55ff55", -- 10
	yellow = "#ffff55", -- 11
	blue = "#5555ff", -- 12
	magenta = "#ff55ff", -- 13
	cyan = "#55ffff", -- 14
	white = "#ffffff", -- 15
	skyblue = "#5fd7ff", -- 81
	seagreen = "#87ffaf", -- 121
	brown = "#af5f00", -- 130
	lightcyan = "#afffff", -- 159
	pink = "#ffd7d7", -- 224
	darkgray = "#6c6c6c", -- 242
	silver = "#a8a8a8", -- 248
}

local groups = {
	-- 背景は透過し、文字色は端末の設定に任せる（Vim と同じ）。
	Normal = {},

	-- 画面の部品（Mtwtheme.vim と同じ）
	StatusLine = { fg = c.black, bg = c.darkgreen, bold = true, reverse = true },
	StatusLineNC = { fg = c.black, bg = c.darkgray, reverse = true },
	StatusLineTerm = { fg = c.black, bg = c.seagreen, bold = true },
	StatusLineTermNC = { fg = c.black, bg = c.seagreen },
	VertSplit = { fg = c.darkgray, bg = c.darkgray, reverse = true },
	WinSeparator = { link = "VertSplit" },
	Title = { fg = c.black, bg = c.darkgreen },
	TabLine = { fg = c.black, bg = c.darkgray, underline = true },
	TabLineSel = { fg = c.black, bg = c.darkgreen, bold = true },
	-- reverse で文字色と背景色が入れ替わるので、背景は端末の文字色になる。
	TabLineFill = { bg = c.black, reverse = true },
	LineNr = { fg = c.darkgray },
	CursorColumn = { fg = c.black, bg = c.darkgray },
	CursorLine = { fg = c.black, bg = c.blue, underline = true },
	CursorLineNr = { fg = c.black, bg = c.darkgreen, underline = true },
	ColorColumn = { bg = c.darkred },
	SignColumn = { fg = c.cyan, bg = c.darkgray },
	FoldColumn = { fg = c.cyan, bg = c.darkgray },
	Folded = { fg = c.cyan, bg = c.darkgray },
	Conceal = { fg = c.lightgray, bg = c.darkgray },
	NonText = { fg = c.blue },
	EndOfBuffer = { fg = c.blue },
	SpecialKey = { fg = c.skyblue },
	Whitespace = { link = "SpecialKey" },
	Directory = { fg = c.lightcyan },
	MatchParen = { bg = c.darkcyan },
	Visual = { fg = c.black, bg = c.brown },
	VisualNOS = { bold = true, underline = true },
	Search = { fg = c.black, bg = c.brown },
	CurSearch = { link = "Search" },
	IncSearch = { reverse = true },
	Substitute = { link = "Search" },
	QuickFixLine = { link = "Search" },
	WildMenu = { fg = c.black, bg = c.yellow },
	Pmenu = { fg = c.black, bg = c.magenta },
	PmenuSel = { fg = c.darkgray, bg = c.black },
	PmenuSbar = { bg = c.silver },
	PmenuThumb = { bg = c.white },
	WinBar = { link = "StatusLine" },
	WinBarNC = { link = "StatusLineNC" },

	-- メッセージ（Mtwtheme.vim と同じ）
	ErrorMsg = { fg = c.white, bg = c.darkred },
	WarningMsg = { fg = c.pink },
	MoreMsg = { fg = c.seagreen },
	ModeMsg = { bold = true },
	Question = { fg = c.seagreen },

	-- 差分・スペルチェック（Mtwtheme.vim と同じ）
	DiffAdd = { bg = c.darkblue },
	DiffChange = { bg = c.darkmagenta },
	DiffDelete = { fg = c.blue, bg = c.darkcyan },
	DiffText = { bg = c.red, bold = true },
	SpellBad = { bg = c.red },
	SpellCap = { bg = c.blue },
	SpellRare = { bg = c.magenta },
	SpellLocal = { bg = c.cyan },

	-- 構文（Mtwtheme.vim と同じ）
	Comment = { fg = c.darkgreen },
	-- Rust の /// などのドキュメントコメントも、ほかのコメントと同じ色にする。
	SpecialComment = { link = "Comment" },
	Constant = { fg = c.magenta },
	String = { fg = c.brown },
	Character = { fg = c.brown },
	Number = { fg = c.brown },
	Boolean = { fg = c.brown },
	Float = { fg = c.brown },
	Identifier = { fg = c.cyan, bold = true },
	Function = { link = "Identifier" },
	Statement = { fg = c.cyan },
	Conditional = { fg = c.cyan },
	Repeat = { fg = c.cyan },
	Label = { fg = c.cyan },
	Operator = { fg = c.cyan },
	Keyword = { link = "Statement" },
	Exception = { link = "Statement" },
	PreProc = { fg = c.darkblue },
	Include = { link = "PreProc" },
	Define = { link = "PreProc" },
	Macro = { link = "PreProc" },
	PreCondit = { link = "PreProc" },
	Type = { fg = c.seagreen },
	StorageClass = { fg = c.cyan },
	Structure = { fg = c.cyan },
	Typedef = { link = "Type" },
	Special = { fg = c.pink },
	SpecialChar = { link = "Special" },
	Tag = { link = "Special" },
	Delimiter = { link = "Special" },
	Debug = { link = "Special" },
	Underlined = { fg = c.skyblue, underline = true },
	Ignore = { fg = c.black },
	Error = { fg = c.white, bg = c.red },
	Todo = { fg = c.black, bg = c.yellow },
	cType = { fg = c.blue },

	-- ここから Neovim だけにあるグループ。Vim に近い色にする。
	-- フローティングウィンドウは本文と同じく背景を透過し、枠を灰色にする。
	NormalFloat = {},
	FloatBorder = { fg = c.darkgray },
	FloatTitle = { link = "Title" },
	Added = { fg = c.green },
	Changed = { fg = c.blue },
	Removed = { fg = c.red },
	DiagnosticError = { fg = c.red },
	DiagnosticWarn = { fg = c.yellow },
	DiagnosticInfo = { fg = c.cyan },
	DiagnosticHint = { fg = c.lightgray },
	DiagnosticOk = { fg = c.green },
	DiagnosticUnderlineError = { sp = c.red, undercurl = true },
	DiagnosticUnderlineWarn = { sp = c.yellow, undercurl = true },
	DiagnosticUnderlineInfo = { sp = c.cyan, undercurl = true },
	DiagnosticUnderlineHint = { sp = c.lightgray, undercurl = true },
	DiagnosticUnderlineOk = { sp = c.green, undercurl = true },
	DiagnosticUnnecessary = { fg = c.darkgray },
	LspReferenceText = { underline = true },
	LspReferenceRead = { underline = true },
	LspReferenceWrite = { underline = true },
	LspInlayHint = { fg = c.darkgray },
	LspCodeLens = { fg = c.darkgray },

	-- treesitter: Vim の構文グループと同じ色になるようにつなぐ。
	-- Vim で色が付かない変数・フィールド・括弧などは、本文と同じ色にする。
	["@variable"] = {},
	["@variable.builtin"] = { link = "Special" },
	["@variable.parameter"] = {},
	["@variable.member"] = {},
	["@property"] = {},
	["@constant"] = { link = "Constant" },
	["@constant.builtin"] = { link = "Constant" },
	["@constant.macro"] = { link = "Define" },
	["@module"] = {},
	["@label"] = { link = "Label" },
	["@string"] = { link = "String" },
	["@string.documentation"] = { link = "Comment" },
	["@string.escape"] = { link = "SpecialChar" },
	["@string.regexp"] = { link = "SpecialChar" },
	["@string.special"] = { link = "SpecialChar" },
	["@character"] = { link = "Character" },
	["@character.special"] = { link = "SpecialChar" },
	["@boolean"] = { link = "Boolean" },
	["@number"] = { link = "Number" },
	["@number.float"] = { link = "Float" },
	["@type"] = { link = "Type" },
	["@type.builtin"] = { link = "Type" },
	["@type.builtin.c"] = { link = "cType" },
	["@type.builtin.cpp"] = { link = "cType" },
	["@type.definition"] = { link = "Typedef" },
	["@attribute"] = { link = "PreProc" },
	["@function"] = { link = "Function" },
	["@function.builtin"] = { link = "Function" },
	["@function.macro"] = { link = "Macro" },
	["@constructor"] = {},
	["@operator"] = { link = "Operator" },
	["@keyword"] = { link = "Keyword" },
	["@keyword.type"] = { link = "Structure" },
	["@keyword.modifier"] = { link = "StorageClass" },
	["@keyword.conditional"] = { link = "Conditional" },
	["@keyword.repeat"] = { link = "Repeat" },
	["@keyword.exception"] = { link = "Exception" },
	["@keyword.import"] = { link = "Include" },
	["@keyword.directive"] = { link = "PreProc" },
	["@keyword.directive.define"] = { link = "Define" },
	["@punctuation"] = {},
	["@punctuation.bracket"] = {},
	["@punctuation.delimiter"] = {},
	["@punctuation.special"] = { link = "Special" },
	["@comment"] = { link = "Comment" },
	["@comment.documentation"] = { link = "Comment" },
	["@comment.todo"] = { link = "Todo" },
	["@comment.note"] = { link = "Todo" },
	["@comment.warning"] = { link = "Todo" },
	["@comment.error"] = { link = "Error" },
	["@markup.heading"] = { link = "Title" },
	["@markup.strong"] = { bold = true },
	["@markup.italic"] = { italic = true },
	["@markup.strikethrough"] = { strikethrough = true },
	["@markup.underline"] = { underline = true },
	["@markup.link"] = { link = "Underlined" },
	["@markup.link.url"] = { link = "Underlined" },
	["@markup.raw"] = { link = "String" },
	["@markup.list"] = { link = "Special" },
	["@tag"] = { link = "Statement" },
	["@tag.attribute"] = { link = "Type" },
	["@tag.delimiter"] = { link = "Function" },
	["@diff.plus"] = { link = "Added" },
	["@diff.minus"] = { link = "Removed" },
	["@diff.delta"] = { link = "Changed" },

	-- LSP のセマンティックトークン: treesitter と同じグループにつなぐ。
	["@lsp.type.comment"] = { link = "@comment" },
	["@lsp.type.enum"] = { link = "@type" },
	["@lsp.type.interface"] = { link = "@type" },
	["@lsp.type.struct"] = { link = "@type" },
	["@lsp.type.typeAlias"] = { link = "@type.definition" },
	["@lsp.type.enumMember"] = { link = "@constant" },
	["@lsp.type.macro"] = { link = "@function.macro" },
	["@lsp.type.namespace"] = { link = "@module" },
	["@lsp.type.parameter"] = { link = "@variable.parameter" },
	["@lsp.type.property"] = { link = "@property" },
	["@lsp.type.variable"] = {},
	["@lsp.type.lifetime"] = { link = "Special" },
	["@lsp.type.selfKeyword"] = { link = "@variable.builtin" },
	["@lsp.type.selfTypeKeyword"] = { link = "@variable.builtin" },
	["@lsp.type.unresolvedReference"] = { sp = c.red, undercurl = true },

	-- プラグイン: 既定の色がつなぐ先のままだと目立ちすぎるものだけ決める。
	BlinkCmpMenu = { link = "Pmenu" },
	BlinkCmpMenuSelection = { link = "PmenuSel" },
	BlinkCmpMenuBorder = { link = "FloatBorder" },
	BlinkCmpDoc = { link = "NormalFloat" },
	BlinkCmpDocBorder = { link = "FloatBorder" },
	BlinkCmpSignatureHelp = { link = "NormalFloat" },
	BlinkCmpSignatureHelpBorder = { link = "FloatBorder" },
	BlinkCmpGhostText = { fg = c.darkgray },
	FlashBackdrop = { fg = c.darkgray },
	FlashLabel = { fg = c.black, bg = c.yellow, bold = true },
	GitSignsAdd = { link = "Added" },
	GitSignsChange = { link = "Changed" },
	GitSignsDelete = { link = "Removed" },
	SnacksIndent = { fg = c.gray, nocombine = true },
	SnacksIndentScope = { fg = c.darkgray, nocombine = true },
	WhichKeySeparator = { fg = c.darkgray },
}

for group, hl in pairs(groups) do
	vim.api.nvim_set_hl(0, group, hl)
end

-- :terminal の 16 色（0〜15）は WezTerm の標準パレットに合わせる。
local terminal = {
	c.black,
	c.darkred,
	c.darkgreen,
	c.darkyellow,
	c.darkblue,
	c.darkmagenta,
	c.darkcyan,
	c.lightgray,
	c.gray,
	c.red,
	c.green,
	c.yellow,
	c.blue,
	c.magenta,
	c.cyan,
	c.white,
}
for i, color in ipairs(terminal) do
	vim.g["terminal_color_" .. (i - 1)] = color
end

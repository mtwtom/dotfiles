-- Vim と共通の設定は ~/.config/vim/common.vim で管理する。

-- lazy.nvim より先に決めておく必要がある設定。
vim.g.mapleader = " "

local vim_dir = vim.fs.normalize("~/.config/vim")
local common = vim_dir .. "/common.vim"

-- lazy.nvim の導入
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
	local out = vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		"--branch=stable",
		"https://github.com/folke/lazy.nvim.git",
		lazypath,
	})
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
		}, true, {})
		return
	end
end
vim.opt.rtp:prepend(lazypath)

-- プラグインは lua/plugins/ 以下の Lua ファイルに追加する。
require("lazy").setup({
	spec = {
		{
			"LazyVim/LazyVim",
			import = "lazyvim.plugins",
			opts = {
				-- LazyVim 標準のキーマップは keymap.vim と衝突するため使わない。
				defaults = { keymaps = false },
			},
		},
		{ import = "plugins" },
	},
	defaults = { lazy = false, version = false },
	install = { colorscheme = { "tokyonight", "habamax" } },
	checker = { enabled = true, notify = false },
	performance = {
		rtp = {
			-- common.vim が使う keymap/ を見つけられるようにする。
			paths = { vim_dir },
			disabled_plugins = { "gzip", "tarPlugin", "tohtml", "tutor", "zipPlugin" },
		},
	},
})

-- LazyVim の設定より共通設定を優先するため、lazy.nvim の後で読み込む。
vim.cmd.source(common)

-- ここから Neovim 専用の設定。
-- unnamed は Linux では PRIMARY（選択範囲）になるので、どの OS でもクリップボードになる unnamedplus にする。
vim.o.clipboard = "unnamedplus"

vim.keymap.set("n", "<C-e>", function()
	Snacks.explorer()
end)

-- 遅延読み込みされるプラグイン（flash, bufferline など）のキーマップより keymap.vim を優先する。
vim.api.nvim_create_autocmd("User", {
	pattern = "VeryLazy",
	once = true,
	callback = function()
		vim.schedule(function()
			vim.cmd("runtime keymap/keymap.vim")
		end)
	end,
})

-- common.vim を保存したら読み直す。
vim.api.nvim_create_autocmd("BufWritePost", {
	pattern = "common.vim",
	callback = function()
		vim.cmd.source(common)
	end,
})

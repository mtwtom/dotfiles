-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("n", "s", "<NOP>")

-- sprit window
vim.keymap.set("n", "sv", ":<C-u>vs<CR>")
vim.keymap.set("n", "ss", ":<C-u>sp<CR>")
vim.keymap.set("n", "sk", "<C-w>k")
vim.keymap.set("n", "sK", "<C-w>K")
vim.keymap.set("n", "sl", "<C-w>l")
vim.keymap.set("n", "sL", "<C-w>L")
vim.keymap.set("n", "sh", "<C-w>h")
vim.keymap.set("n", "sH", "<C-w>H")
vim.keymap.set("n", "sj", "<C-w>j")
vim.keymap.set("n", "sJ", "<C-w>J")

-- tab
vim.keymap.set("n", "st", ":<C-u>tabnew<CR>")
vim.keymap.set("n", "sp", "gT")
vim.keymap.set("n", "sP", ":<C-u>bp<CR>")
vim.keymap.set("n", "sn", "gt")
vim.keymap.set("n", "sp", "gT")
vim.keymap.set("n", "sN", ":<C-u>bn<CR>")
vim.keymap.set("n", "sr", "<C-w>r")
vim.keymap.set("n", "s=", "<C-w>=")
vim.keymap.set("n", "sw", "<C-w>w")
vim.keymap.set("n", "so", "<C-w>_<C-w>")
vim.keymap.set("n", "sO", "<C-w>=")

-- close window
vim.keymap.set("n", "sq", "<C-u>q<CR>")
vim.keymap.set("n", "sQ", "<C-u>bd<CR>")
vim.keymap.set("n", "sb", "<C-u>Unite buffer_tab -buffer-name=file<CR>")
vim.keymap.set("n", "sB", "<C-u>Unite buffer -buffer-name=file<CR>")
vim.keymap.set("n", "<C-z>", "<C-u>undo<CR>")

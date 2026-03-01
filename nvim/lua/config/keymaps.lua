-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
-- disable keys
vim.keymap.set("n", "s", "<NOP>")
vim.keymap.set("n", "K", "<NOP>")
vim.keymap.set("n", "J", "<NOP>")
vim.keymap.set("n", "L", "<NOP>")
vim.keymap.set("n", "H", "<NOP>")

-- sprit window
vim.keymap.set("n", "sv", ":<C-u>vs<CR>")
vim.keymap.set("n", "ss", ":<C-u>sp<CR>")

-- move window
vim.keymap.set("n", "sk", "<C-w>k")
vim.keymap.set("n", "sK", "<C-w>K")
vim.keymap.set("n", "sl", "<C-w>l")
vim.keymap.set("n", "sL", "<C-w>L")
vim.keymap.set("n", "sh", "<C-w>h")
vim.keymap.set("n", "sH", "<C-w>H")
vim.keymap.set("n", "sj", "<C-w>j")
vim.keymap.set("n", "sJ", "<C-w>J")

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
vim.keymap.set("n", "sq", ":q<CR>")
vim.keymap.set("n", "<C-z>", "<C-u>undo<CR>")

-- change window size
vim.keymap.set("n", "H", "<C-w>><CR>")
vim.keymap.set("n", "L", "<C-w><<CR>")
vim.keymap.set("n", "K", "<C-w>+<CR>")
vim.keymap.set("n", "J", "<C-w>-<CR>")

-- <ESC>
vim.keymap.set("n", "<C-j>", "<Esc>")
vim.keymap.set("i", "<C-j>", "<Esc>")

-- ctags
vim.keymap.set("n", "gd", "<C-]>")
vim.keymap.set("n", "gb", "<C-t>")

-- GNU GLOBAL(gtags)
vim.keymap.set("n", "<C-q>", "<C-w><C-w><C-w>q")
vim.keymap.set("n", "<C-g>", ":Gtags -g")
vim.keymap.set("n", "<C-l>", ":Gtags -f %<CR>")
vim.keymap.set("n", "<C-j>", ":Gtags <C-r><C-w><CR>")
vim.keymap.set("n", "<C-k>", ":Gtags -r <C-r><C-w><CR>")
vim.keymap.set("n", "<C-n>", ":cn<CR>")
vim.keymap.set("n", "<C-p>", ":cp<CR>")

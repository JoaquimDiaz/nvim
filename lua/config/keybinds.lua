-- keybinds.lua
vim.g.mapleader = ' '

vim.keymap.set("n", "<leader>cd", ":Ex<CR>")

-- Saving/Quitting
vim.keymap.set("n", "<leader>w", ":w<CR>")
vim.keymap.set("n", "<leader>q", ":q<CR>")
vim.keymap.set("n", "<leader>d", ":bd<CR>", { desc = "Close the current buffer" })

-- Cycling buffers
vim.keymap.set("n", "<C-n>", ":bn<CR>")
vim.keymap.set("n", "<C-p>", ":bp<CR>")

-- ?
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- Running current python file in split terminal
vim.api.nvim_create_user_command("Pyrun", function()
  vim.cmd("w")
  vim.cmd("vert term uv run %")
end, {})

vim.keymap.set("n", "<leader>p", ":Pyrun<CR>", {desc="Run current file in split terminal"})

vim.keymap.set('n', "<leader>hw", ':echo "hello world"<CR>')

-- Navigating Windows
vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')

-- Sizing windows
local step = 5

vim.keymap.set("n", "<A-H>", (":vertical resize -%d<CR>"):format(step), { silent = true })
vim.keymap.set("n", "<A-L>", (":vertical resize +%d<CR>"):format(step), { silent = true })
vim.keymap.set("n", "<A-J>", (":resize -%d<CR>"):format(step), { silent = true })
vim.keymap.set("n", "<A-K>", (":resize +%d<CR>"):format(step), { silent = true })

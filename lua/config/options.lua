-- options.lua
local set = vim.opt

-- Numbers
set.number = true
set.relativenumber = true
set.signcolumn = "yes"

-- Clipboard
set.clipboard:append("unnamedplus")

set.winborder = "rounded"

-- Undodirs
set.swapfile = false
set.backup = false
set.undodir = os.getenv("HOME") .. "/.vim/undodir"
set.undofile = true

-- Indentation
set.tabstop = 4
set.shiftwidth = 4
set.autoindent = true
--set.smartindent = true
set.expandtab = true

set.ignorecase = true
set.smartcase = true

set.cursorline = true

set.scrolloff = 10
set.backspace = "indent,eol,start"

-- WS visible?
set.list = true

-- Confirm :q
set.confirm = true

set.splitright = true

-- HL on yank
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  callback = function()
    vim.hl.on_yank()
  end,
})

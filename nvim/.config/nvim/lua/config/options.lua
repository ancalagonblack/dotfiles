-- Leader keys MUST be set before lazy.nvim loads plugins
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local opt = vim.opt

-- Cursor & Line Numbers
opt.guicursor = ""
opt.number = true
opt.relativenumber = true

-- Indentation (4 spaces, matching your old setup)
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

opt.wrap = false

-- Files & Persistent Undo (keeps your existing ~/.vim/undodir history)
opt.swapfile = false
opt.backup = false
local undodir = (os.getenv("HOME") or vim.fn.expand("~")) .. "/.vim/undodir"
if vim.fn.isdirectory(undodir) == 0 then
  vim.fn.mkdir(undodir, "p")
end
opt.undodir = undodir
opt.undofile = true

-- Search
opt.hlsearch = false
opt.incsearch = true

-- UI
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.isfname:append("@-@")
opt.updatetime = 50
opt.colorcolumn = "80"

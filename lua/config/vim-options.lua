vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.opt.number = true
-- vim.opt.relativenumber = true
vim.cmd("set expandtab")
vim.cmd("set tabstop=2")
vim.cmd("set softtabstop=2")
vim.cmd("set shiftwidth=2")

vim.opt.swapfile = false
vim.opt.clipboard = "unnamedplus"
vim.opt.fixendofline = true
vim.opt.endofline = true
vim.opt.list = true
vim.opt.listchars:append({ eol = '↲' })
-- Folding options
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99

-- Naviagate vim panes
vim.keymap.set("n", "<c-h>", ":TmuxNavigateLeft<CR>")
vim.keymap.set("n", "<c-j>", ":TmuxNavigateDown<CR>")
vim.keymap.set("n", "<c-k>", ":TmuxNavigateUp<CR>")
vim.keymap.set("n", "<c-l>", ":TmuxNavigateRight<CR>")

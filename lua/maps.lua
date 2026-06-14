vim.o.number = true
vim.o.relativenumber = true
vim.o.termguicolors = true
vim.o.wrap = false
vim.o.tabstop = 3
vim.o.expandtab = false
vim.o.shiftwidth = 3
vim.o.swapfile = false
vim.g.mapleader = " "
vim.o.winborder = "rounded"
vim.o.clipboard = "unnamedplus"
vim.o.cmdheight = 1
vim.o.fillchars = 'eob: '
vim.o.signcolumn = "auto"
vim.o.hlsearch = false

vim.keymap.set('n', '<leader>o', '<CMD>update<CR> :source<CR>')
vim.keymap.set('n', '<leader>w', '<CMD>write<CR>')
vim.keymap.set('n', '<leader>q', '<CMD>wqa<CR>')

vim.keymap.set('n', '<leader>d', '<C-w>d')

vim.keymap.set({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')
vim.keymap.set('n', ':', '<CMD>Cmdpalette<CR>')

vim.keymap.set('i', 'jk', "<ESC>")
vim.keymap.set('n', '<leader>f', "<CMD>Pick files<CR>")
vim.keymap.set('n', '<leader>g', "<CMD>Pick grep_live<CR>")
vim.keymap.set('n', '<leader>h', "<CMD>Pick help<CR>")
vim.keymap.set('n', '<leader>e', "<CMD>Oil<CR>")
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)

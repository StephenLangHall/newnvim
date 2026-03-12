local vim = vim

require "maps"
require "plugs"

vim.o.number = true
vim.o.relativenumber = true
vim.o.signcolumn = "yes"
vim.o.termguicolors = true
vim.o.wrap = false
vim.o.tabstop = 3
vim.o.expandtab = false
vim.o.shiftwidth = 3
vim.o.swapfile = false
vim.g.mapleader = " "
vim.o.winborder = "rounded"
vim.o.clipboard = "unnamedplus"
vim.o.cmdheight = 0
vim.o.fillchars = 'eob: '
vim.o.signcolumn = "number"
vim.o.hlsearch = false

vim.api.nvim_create_augroup("BorderHighlights", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  pattern = "*",
  group = "BorderHighlights",
  callback = function()
	  vim.api.nvim_set_hl(0, 'Normal', { bg = 'none' })
	  vim.api.nvim_set_hl(0, 'NormalFloat', { bg = 'none' })
	  vim.api.nvim_set_hl(0, 'FloatBorder', { bg = 'none' })
	  vim.api.nvim_set_hl(0, 'Pmenu', { bg = 'none' })
  end,
})

vim.pack.add({
	{ src = "https://github.com/sainnhe/gruvbox-material" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/echasnovski/mini.pick" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter" },
	{ src = "https://github.com/neovim/nvim-lspconfig" },
	{ src = "https://github.com/mason-org/mason.nvim" },
})

require "mason".setup()
require "mini.pick".setup()
require "nvim-treesitter.configs".setup({
	ensure_installed = { "python", "bash", "rust", "lua" },
	highlight = { enable = true }
})
require "oil".setup({
	columns = { "permissions" },
	view_options = {
		show_hidden = true,
	}
})

vim.lsp.enable("gleam")

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client:supports_method('textDocument/completion') then
			vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
		end
	end,
})
vim.cmd("set completeopt+=noselect")

vim.keymap.set('n', '<leader>o', ':update<CR> :source<CR>')
vim.keymap.set('n', '<leader>w', ':write<CR>')
vim.keymap.set('n', '<leader>q', ':quit<CR>')

vim.keymap.set('n', '<leader>d', '<C-w>d')

vim.keymap.set({ 'n', 'v', 'x' }, '<leader>y', '"+y<CR>')
vim.keymap.set({ 'n', 'v', 'x' }, '<leader>d', '"+d<CR>')
--vim.keymap.set('n', ';', ":")
--vim.keymap.set('n', ':', ";")

vim.keymap.set('i', 'jk', "<ESC>")
vim.keymap.set('n', '<leader>f', ":Pick files<CR>")
vim.keymap.set('n', '<leader>g', ":Pick grep_live<CR>")
vim.keymap.set('n', '<leader>h', ":Pick help<CR>")
vim.keymap.set('n', '<leader>e', ":Oil<CR>")
vim.keymap.set('n', '<leader>lf', vim.lsp.buf.format)
vim.lsp.enable({
	"lua_ls",
	"biome",
	"pyright",
	"rust_analyzer",
	"bashls",
	"clangd",
})

vim.cmd("colorscheme gruvbox-material")
vim.cmd(":hi statusline guibg=NONE")

vim.pack.add({
	{ src = "https://github.com/morhetz/gruvbox" },
	{ src = "https://github.com/vague-theme/vague.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/echasnovski/mini.pick" },
	{ src = "https://github.com/junegunn/goyo.vim" },
	{ src = "https://github.com/mason-org/mason.nvim" },
	{ src = 'https://github.com/neovim/nvim-lspconfig' },
	{ src = 'https://github.com/hachy/cmdpalette.nvim' },
	{ src = "https://github.com/gpanders/nvim-parinfer" },
})

require "mason".setup()
require "vague".setup()
require("cmdpalette").setup({
	win = {
		height = 0.6,
		width = 0.62,
		max_width = 120,
		border = "rounded",
		row_off = 0,
		title = " Cmdpalette ",
		title_pos = "center",
	},
	sign = {
		text = "",
	},
	buf = {
		filetype = "vim",
		syntax = "vim",
	},
	delete_confirm = true,
	show_title = true,
})
require "mini.pick".setup({
	window = {
		-- Float window config (table or callable returning it)
		config = function()
			local height = math.floor(0.618 * vim.o.lines)
			local width = math.floor(0.618 * vim.o.columns)
			return {
				anchor = 'NW', height = height, width = width,
				row = math.floor(0.5 * (vim.o.lines - height)),
				col = math.floor(0.5 * (vim.o.columns - width)),
			}
		end,

		-- String to use as caret in prompt
		prompt_caret = ' ]',
		prompt_prefix = '[ ',
	},
})

require "oil".setup({
	columns = {},
	view_options = {
		show_hidden = true,
	},
})

vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(ev)
		local client = vim.lsp.get_client_by_id(ev.data.client_id)
		if client ~= nil then
			if client:supports_method('textDocument/completion') then
				vim.lsp.completion.enable(true, client.id, ev.buf, { autotrigger = true })
			end
		end
	end,
})
vim.cmd("set completeopt+=noselect")

vim.lsp.enable({
	"lua_ls",
	"biome",
	"pyright",
	"rust_analyzer",
	"bashls",
	"clangd",
	"hls",
})

vim.lsp.config("lua_ls", {
	ensure_installed = {
		"lua_ls",
		"biome",
		"pyright",
		"rust_analyzer",
		"bashls",
		"clangd",
	},
	settings = {
		Lua = {
			runtime = {
				version = 'LuaJIT',
			},
			diagnostics = {
				globals = {
					'vim',
					'require'
				},
			},
			workspace = {
				library = vim.api.nvim_get_runtime_file("", true),
			},
			telemetry = {
				enable = false,
			},
		},
	},
})

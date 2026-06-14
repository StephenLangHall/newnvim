require "maps"
require "plugs"

vim.api.nvim_create_augroup("BorderHighlights", { clear = true })
vim.api.nvim_create_augroup("StartupCommands", { clear = true })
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
vim.api.nvim_create_autocmd("VimEnter", {
    group = "StartupCommands",
    callback = function()
        vim.cmd("Goyo")
    end,
})

vim.g.goyo_width = "70%"
vim.g.goyo_height = "80%"
vim.g.goyo_linenr = 0
vim.g.goyo_decoration_density = 0.00

vim.cmd("colorscheme vague")
vim.cmd(":hi statusline guibg=NONE")



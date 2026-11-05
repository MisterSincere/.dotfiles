-- config/coloring.lua

vim.opt.background = 'dark'
vim.cmd.colorscheme("dark_plus")
vim.cmd('syntax on')

--vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
--vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
--vim.cmd('hi! Normal guibg=NONE gui=NONE ctermbg=NONE cterm=NONE')
--vim.cmd('hi! SignColumn guibg=NONE gui=NONE ctermbg=NONE cterm=NONE')

vim.api.nvim_set_hl(0, "DiffAdd",    { bg = "#203b28" })
vim.api.nvim_set_hl(0, "DiffChange", { bg = "#30384b" })
vim.api.nvim_set_hl(0, "DiffText",   { bg = "#465675" })
vim.api.nvim_set_hl(0, "DiffDelete", { bg = "#482c2c" })

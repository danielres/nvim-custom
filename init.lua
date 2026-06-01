vim.g.mapleader = " "
vim.g.maplocalleader = ","

require("plugins")
require("configs")
require("keymaps")
require("autocmds")
require("neovide")
require("lsp")
-- require("statusline")

-- The line beneath this is called `modeline`. See `:help modeline`
-- vim: ts=2 sts=2 sw=2 et

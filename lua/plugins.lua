require("plugins/arborist")
require("plugins/autotag")
require("plugins/blink")
require("plugins/conform")
require("plugins/dial")
require("plugins/emmet")
require("plugins/fidget")
require("plugins/flash")
require("plugins/gitsigns")
require("plugins/grug-far")
require("plugins/lualine")
require("plugins/treesitter") -- capture Neovim selection mappings before mini.ai
require("plugins/mini") -- depends on grug-far
require("plugins/nvim-pack-ui")
require("plugins/refactorex")
require("plugins/snacks") -- depends on grug-far
require("plugins/neogit") -- depends on snacks
require("plugins/otter") -- depends on treesitter
require("plugins/wakatime")
require("plugins/which-key")

-- colorschemes
require("plugins/colorschemes/transparent")
require("plugins/colorschemes/catppuccin")
-- vim.cmd.colorscheme("catppuccin")
vim.cmd.colorscheme("miniwinter")

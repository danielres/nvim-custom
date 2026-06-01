vim.g.mapleader = " "
vim.g.maplocalleader = ","

require("keymaps/smart-line-numbers")

local keymap = vim.keymap.set
local s = { silent = true }

-- modes:
-- n: normal
-- i: insert
-- v: visual and select
-- s: select
-- x: visual
-- c: command-line mode
-- o: operator-pending
-- t: terminal mode

keymap("n", "<space>", "<Nop>")
keymap("n", "<C-d>", "<C-d>zz") -- Scroll down and center the cursor
keymap("n", "<C-u>", "<C-u>zz") -- Scroll up and center the cursor
keymap("n", "<Leader>w", "<cmd>w!<CR>", s) -- Save the current file
keymap("n", "<Leader>qq", "<cmd>q<CR>", s) -- Quit Neovim
keymap("n", "<Leader>te", "<cmd>tabnew<CR>", s) -- Open a new tab
keymap("n", "<Leader>_", "<cmd>ssplit<CR>", s) -- Split the window vertically
keymap("n", "<Leader>-", "<cmd>vplit<CR>", s) -- Split the window horizontally
keymap("n", "<Leader>fo", ":lua vim.lsp.buf.format()<CR>", s) -- Format the current buffer using LSP
keymap("v", "<Leader>p", '"_dP') -- Paste without overwriting the default register
keymap("x", "y", [["+y]], s) -- Yank to the system clipboard in visual mode
keymap("t", "<Esc>", "<C-\\><C-N>") -- Exit terminal mode

-- Change directory to the current file's directory
keymap("n", "<leader>cd", '<cmd>lua vim.fn.chdir(vim.fn.expand("%:p:h"))<CR>')

local opts = { noremap = true, silent = true }
keymap("n", "grd", "<cmd>lua vim.lsp.buf.definition()<CR>", opts) -- Go to definition

keymap("n", "<leader>vu", "<cmd>lua vim.pack.update()<CR>")
keymap("n", "<leader>vr", "<cmd>restart<CR>")

-- BUFFER ======================================================================
keymap("n", "<leader>bd", "<cmd>bd<CR>")


-- stylua: ignore
keymap("n", "<Leader>e", function() require("mini.files").open() end)

---------

-- Clipboard

keymap("n", "<leader>yp", function()
	vim.fn.setreg("+", vim.fn.fnamemodify(vim.fn.expand("%:p"), ":."))
end, { desc = "Copy file path (from project root)" })

keymap("n", "<leader>yP", function()
	vim.fn.setreg("+", vim.fn.expand("%:p"))
end, { desc = "Copy file path (full)" })

-- PLUGINS =====================================================================

-- flash - https://github.com/folke/flash.nvim
-- stylua: ignore start
keymap("n", "s", function() require("flash").jump() end, { desc = "Flash" })
keymap("n", "S", function() require("flash").treesitter() end, { desc = "Flash Treesitter" })
keymap("o", "r", function() require("flash").remote() end, { desc = "Flash Remote" })
keymap({ "o", "x" }, "R", function() require("flash").treesitter_search() end, { desc = "Treesitter Search" })
-- stylua: ignore end

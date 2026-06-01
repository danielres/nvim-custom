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

-- snacks.nvim
keymap("n", ":", function()
	Snacks.input({ prompt = "Command: ", completion = "command" }, function(value)
		if value then
			vim.cmd(value)
		end
	end)
end, { desc = "Command" })

-- stylua: ignore start
keymap("n", "<C-/>", function() Snacks.terminal.toggle() end, { desc = "[T]oggle terminal" })

keymap("n", "<leader>wn", function() Snacks.notifier.show_history() end, { desc = "Notification history" })

keymap("n", "<leader>.", function() Snacks.scratch() end, { desc = "Scratch" })
keymap("n", "<leader><leader>.", function() Snacks.scratch.select() end, { desc = "Select scratch buffer" })
keymap("n", "<leader>bd", function() Snacks.bufdelete() end, { desc = "[D]elete" })
keymap("n", "<leader>bo", function() Snacks.bufdelete.other() end, { desc = "Delete [O]ther" })
keymap("n", "<leader>ba", function() Snacks.bufdelete.all() end, { desc = "Delete [A]ll" })
keymap("n", "<leader><leader>e", function() Snacks.explorer() end, { desc = "Explorer Snacks (root dir)" })

keymap("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
keymap("n", "<C-Space>", function() Snacks.picker.buffers() end, { desc = "Buffers" })
keymap("n", "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, { desc = "Find config file" })
keymap("n", "<leader>ff", function() Snacks.picker.smart() end, { desc = "Smart find files" })
keymap("n", "<leader>fg", function() Snacks.picker.git_files() end, { desc = "Find git files" })
keymap("n", "<leader>fp", function() Snacks.picker.projects() end, { desc = "Projects" })
keymap("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent" })

keymap("n", "<leader>gg", function() Snacks.lazygit.open(require("snacks").config.lazygit) end, { desc = "Lazygit" })
keymap("n", "<leader>gb", function() Snacks.picker.git_branches() end, { desc = "Git branches" })
keymap("n", "<leader>gl", function() Snacks.picker.git_log() end, { desc = "Git log" })
keymap("n", "<leader>gL", function() Snacks.picker.git_log_line() end, { desc = "Git log line" })
keymap("n", "<leader>gs", function() Snacks.picker.git_status() end, { desc = "Git status" })
keymap("n", "<leader>gw", function() Snacks.gitbrowse() end, { desc = "Git bro[w]se" })

keymap("n", "<leader>gGi", function() Snacks.picker.gh_issue() end, { desc = "GitHub issues (open)" })
keymap("n", "<leader>gGI", function() Snacks.picker.gh_issue({ state = "all" }) end, { desc = "GitHub issues (all)" })
keymap("n", "<leader>gGp", function() Snacks.picker.gh_pr() end, { desc = "GitHub pull requests (open)" })
keymap("n", "<leader>gGP", function() Snacks.picker.gh_pr({ state = "all" }) end, { desc = "GitHub pull requests (all)" })

keymap("n", "<leader>sB", function() Snacks.picker.grep_buffers() end, { desc = "Grep open buffers" })
keymap("n", "<leader>sg", function() Snacks.picker.grep() end, { desc = "Grep" })
keymap({ "n", "x" }, "<leader>sw", function() Snacks.picker.grep_word() end, { desc = "Visual selection or word" })

keymap("n", "<leader>sn", function() Snacks.picker.notifications() end, { desc = "Notification history" })
keymap("n", "<leader>sb", function() Snacks.picker.lines() end, { desc = "Buffer lines" })
keymap("n", '<leader>s"', function() Snacks.picker.registers() end, { desc = "Registers" })
keymap("n", "<leader>s/", function() Snacks.picker.search_history() end, { desc = "Search history" })
keymap("n", "<leader>sa", function() Snacks.picker.autocmds() end, { desc = "Autocmds" })
keymap("n", "<leader>sc", function() Snacks.picker.command_history() end, { desc = "Command history" })
keymap("n", "<leader>sC", function() Snacks.picker.commands() end, { desc = "Commands" })
keymap("n", "<leader>sd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
keymap("n", "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, { desc = "Buffer diagnostics" })
keymap("n", "<leader>sh", function() Snacks.picker.help() end, { desc = "Help pages" })
keymap("n", "<leader>sH", function() Snacks.picker.highlights() end, { desc = "Highlights" })
keymap("n", "<leader>si", function() Snacks.picker.icons() end, { desc = "Icons" })
keymap("n", "<leader>sj", function() Snacks.picker.jumps() end, { desc = "Jumps" })
keymap("n", "<leader>sk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
keymap("n", "<leader>sl", function() Snacks.picker.loclist() end, { desc = "Location list" })
keymap("n", "<leader>sm", function() Snacks.picker.marks() end, { desc = "Marks" })
keymap("n", "<leader>sM", function() Snacks.picker.man() end, { desc = "Man pages" })
keymap("n", "<leader>sq", function() Snacks.picker.qflist() end, { desc = "Quickfix list" })
keymap("n", "<leader>sR", function() Snacks.picker.resume() end, { desc = "Resume" })
keymap("n", "<leader>su", function() Snacks.picker.undo() end, { desc = "Undo history" })
keymap("n", "<leader>uC", function() Snacks.picker.colorschemes() end, { desc = "Colorschemes" })

keymap("n", "gd", function() Snacks.picker.lsp_definitions() end, { desc = "Goto definition" })
keymap("n", "gD", function() Snacks.picker.lsp_declarations() end, { desc = "Goto declaration" })
keymap("n", "gr", function() Snacks.picker.lsp_references() end, { desc = "References", nowait = true })
keymap("n", "gI", function() Snacks.picker.lsp_implementations() end, { desc = "Goto implementation" })
keymap("n", "gy", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto t[y]pe definition" })
keymap("n", "gai", function() Snacks.picker.lsp_incoming_calls() end, { desc = "C[a]lls incoming" })
keymap("n", "gao", function() Snacks.picker.lsp_outgoing_calls() end, { desc = "C[a]lls outgoing" })
keymap("n", "<localleader>d", function() Snacks.picker.lsp_definitions() end, { desc = "Goto definition" })
keymap("n", "<localleader>D", function() Snacks.picker.lsp_declarations() end, { desc = "Goto declaration" })
keymap("n", "<localleader>r", function() Snacks.picker.lsp_references() end, { desc = "References", nowait = true })
keymap("n", "<localleader>I", function() Snacks.picker.lsp_implementations() end, { desc = "Goto implementation" })
keymap("n", "<localleader>y", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto t[y]pe definition" })
keymap("n", "<localleader>ai", function() Snacks.picker.lsp_incoming_calls() end, { desc = "C[a]lls incoming" })
keymap("n", "<localleader>ao", function() Snacks.picker.lsp_outgoing_calls() end, { desc = "C[a]lls outgoing" })
keymap("n", "<leader>ss", function() Snacks.picker.lsp_symbols() end, { desc = "LSP symbols" })
keymap("n", "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, { desc = "LSP workspace symbols" })

keymap("n", "]]", function() Snacks.words.jump() end, { desc = "Words: jump" })
keymap("n", "[[", function() Snacks.words.jump(-1) end, { desc = "Words: jump backwards" })
-- stylua: ignore end

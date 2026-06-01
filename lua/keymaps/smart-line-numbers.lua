-- if there is an operator pending, switch to relative numbers
-- and if its in any other state its absolute numbers.
-- toggles between this and 'hybrid mode' which is relative
-- numbers always except in insert mode its absolute numbers.
-- https://www.reddit.com/r/neovim/comments/1ssddvl/comment/ohr951l/

if vim.g.RELOPS_ACTIVE == nil then
	vim.g.RELOPS_ACTIVE = true
end

local function refresh_line_numbers()
	if not vim.bo.modifiable or vim.bo.buftype ~= "" or vim.bo.filetype == "help" then
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		return
	end

	local mode = vim.api.nvim_get_mode().mode
	if vim.g.RELOPS_ACTIVE then -- MODERN RELOPS LOGIC
		local targeting_modes = {
			["no"] = true, -- Operator-pending (pressed d, c, y)
			["v"] = true, -- Visual
			["V"] = true, -- Visual Line
			["\22"] = true, -- Visual Block (CTRL-V)
			["c"] = true, -- Command-line (typing :)
			["niI"] = true, -- Operator-pending in Insert mode (rare)
		}
		vim.opt_local.relativenumber = targeting_modes[mode] or false
	else -- STANDARD HYBRID LOGIC
		if mode == "i" then
			vim.opt_local.relativenumber = false
		else
			vim.opt_local.relativenumber = true
		end
	end
	vim.opt_local.number = true
end

vim.keymap.set("n", "<leader>l", function()
	vim.g.RELOPS_ACTIVE = not vim.g.RELOPS_ACTIVE
	refresh_line_numbers()
	print("ModernRelOps: " .. (vim.g.RELOPS_ACTIVE and "ON" or "OFF"))
end, { desc = "Toggle Numbering Profile" })

vim.api.nvim_create_autocmd({ "ModeChanged", "CursorMoved", "BufEnter", "BufWinEnter", "TermOpen" }, {
	group = vim.api.nvim_create_augroup("DynamicLineNumbers", { clear = true }),
	callback = refresh_line_numbers,
})

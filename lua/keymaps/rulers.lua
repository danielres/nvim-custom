local function append_ruler(character)
	local line = vim.api.nvim_get_current_line():gsub("%s+$", "")
	vim.api.nvim_set_current_line(line .. " ")
	vim.api.nvim_win_set_cursor(0, { vim.fn.line("."), #line + 1 })

	local target = 80
	local column = vim.fn.virtcol(".")
	local count = math.max(0, target - column)
	if count > 0 then
		vim.api.nvim_put({ string.rep(character, count) }, "c", true, true)
	end
end

-- stylua: ignore start
vim.keymap.set("n", "<leader>=", function() append_ruler("=") end, { desc = "Append with = to column 80" })
vim.keymap.set("n", "<leader>-", function() append_ruler("-") end, { desc = "Append with - to column 80" })
-- stylua: ignore end

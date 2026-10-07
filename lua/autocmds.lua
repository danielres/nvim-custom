local autocmd = vim.api.nvim_create_autocmd
local augroup = vim.api.nvim_create_augroup

-- Highlight yanked text =======================================================

local highlight_group = augroup("YankHighlight", { clear = true })
autocmd("TextYankPost", {
	pattern = "*",
	callback = function()
		vim.highlight.on_yank({ timeout = 170 })
	end,
	group = highlight_group,
})

-- Fast, non-blocking format_on_save ===========================================
-- 1) triggers format_after_save, which is async and non-blocking
-- 2) if the buffer was changed by the formatter, it saves the buffer again
--    without triggering autocommands (to avoid infinite loop)

local group = vim.api.nvim_create_augroup("format-after-save", { clear = true })

vim.api.nvim_create_autocmd("BufWritePost", {
	group = group,
	callback = function(event)
		local before = vim.api.nvim_buf_get_changedtick(event.buf)

		require("conform").format({
			bufnr = event.buf,
			async = true,
			lsp_format = "fallback",
		}, function(error)
			if error or not vim.api.nvim_buf_is_valid(event.buf) then
				return
			end

			local after = vim.api.nvim_buf_get_changedtick(event.buf)

			if after ~= before then
				vim.api.nvim_buf_call(event.buf, function()
					vim.cmd("noautocmd update")
				end)
			end
		end)
	end,
})

-- =============================================================================

vim.api.nvim_create_autocmd(
	-- { "FocusLost", "ModeChanged", "TextChanged", "BufEnter" },
	{ "BufLeave", "FocusLost", "ModeChanged" },
	{ desc = "autosave", pattern = "*", command = "silent! update" }
)

-- =============================================================================

local checktime_group = vim.api.nvim_create_augroup("custom_checktime", { clear = true })

vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
	group = checktime_group,
	desc = "Reload buffers changed outside Neovim",
	callback = function()
		if vim.bo.buftype ~= "" then
			return
		end

		vim.cmd("silent! checktime")
	end,
})

-- =============================================================================

vim.api.nvim_create_autocmd("FileType", {
	pattern = "markdown",
	callback = function()
		-- vim.opt_local.conceallevel = 2
	end,
})

-- =============================================================================

vim.api.nvim_create_autocmd({ "BufEnter", "DirChanged" }, {
	callback = function()
		vim.opt.title = true
		vim.opt.titlestring = vim.fn.fnamemodify(vim.fn.getcwd(), ":t") .. "        " .. "%t"
	end,
})

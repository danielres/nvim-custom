vim.pack.add({
	{ src = "https://github.com/lewis6991/gitsigns.nvim" },
})

require("gitsigns").setup({
	signcolumn = true,
	signs = {
		add = { text = "+" },
		change = { text = "~" },
		delete = { text = "_" },
		topdelete = { text = "‾" },
		changedelete = { text = "~" },
	},
	on_attach = function(bufnr)
		local gitsigns = require("gitsigns")

		local function map(mode, lhs, rhs, opts)
			opts = opts or {}
			opts.buffer = bufnr
			vim.keymap.set(mode, lhs, rhs, opts)
		end

		map("n", "]g", function()
			if vim.wo.diff then
				vim.cmd.normal({ "]c", bang = true })
			else
				gitsigns.nav_hunk("next", { target= "all" })
			end
		end, { desc = "Jump to next [G]it change" })

		map("n", "[g", function()
			if vim.wo.diff then
				vim.cmd.normal({ "[c", bang = true })
			else
				gitsigns.nav_hunk("prev", { target= "all" })
			end
		end, { desc = "Jump to previous [G]it change" })

		map("v", "<leader>hs", function()
			gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "git [s]tage hunk" })
		map("v", "<leader>hr", function()
			gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
		end, { desc = "git [r]eset hunk" })

		map("n", "<leader>ghs", gitsigns.stage_hunk, { desc = "git [s]tage hunk" })
		map("n", "<leader>ghr", gitsigns.reset_hunk, { desc = "git [r]eset hunk" })
		map("n", "<leader>ghS", gitsigns.stage_buffer, { desc = "git [S]tage buffer" })
		map("n", "<leader>ghu", gitsigns.stage_hunk, { desc = "git [u]ndo stage hunk" })
		map("n", "<leader>ghR", gitsigns.reset_buffer, { desc = "git [R]eset buffer" })
		map("n", "<leader>ghp", gitsigns.preview_hunk, { desc = "git [p]review hunk" })
		map("n", "<leader>ghb", gitsigns.blame_line, { desc = "git [b]lame line" })
		map("n", "<leader>ghd", gitsigns.diffthis, { desc = "git [d]iff against index" })
		map("n", "<leader>ghD", function()
			gitsigns.diffthis("@")
		end, { desc = "git [D]iff against last commit" })

		map("n", "<leader>gB", gitsigns.toggle_current_line_blame, { desc = "Toggle git show [b]lame line" })
		map("n", "<leader>gD", gitsigns.preview_hunk_inline, { desc = "Toggle git show [D]eleted" })
	end,
})

vim.pack.add({
	{ src = "https://github.com/folke/which-key.nvim" },
})

require("which-key").setup({
	spec = {
		{ "<leader>a", group = "[A]i" },
		{ "<leader>b", group = "[B]uffer" },
		{ "<leader>c", group = "[C]ode" },
		{ "<leader>d", group = "[D]irenv" },
		{ "<leader>f", group = "[F]ind" },
		{ "<leader>g", group = "[G]it" },
		{ "<leader>gh", group = "[H]unk", mode = { "n", "v" } },
		{ "<leader>gG", group = "[G]itHub", mode = { "n", "v" } },
		{ "<leader>h", group = "[H]aunt" },
		{ "<leader>sn", group = "[N]oice" },
		{ "<leader>s", group = "[S]earch" },
		{ "<leader>st", group = "[T]odos" },
		{ "<leader><tab>", group = "Tabs" },
		{ "<leader>t", group = "[T]oggle" },
		{ "<leader>u", group = "[U]i" },
		{ "<leader>v", group = "[V]im" },
		{ "<leader>w", proxy = "<c-w>", desc = "[W]indow" },
		{ "<c-w>c", desc = "[C]lose window" },
		{ "<leader><leader>", group = "...Extra" },
	},
})

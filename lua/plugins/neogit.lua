vim.pack.add({
	"https://github.com/NeogitOrg/neogit",
})

require("neogit").setup({
	integrations = {
		snacks = true,
	},
})

vim.keymap.set("n", "<leader>G", "<cmd>Neogit<cr>", {
	desc = "Show Neogit UI",
})

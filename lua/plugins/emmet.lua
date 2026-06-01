vim.pack.add({
	{ src = "https://github.com/olrtg/nvim-emmet" },
})

vim.keymap.set(
	{ "n", "v" },
	"<leader>xe",
	require("nvim-emmet").wrap_with_abbreviation,
	{ desc = "Emmet: Wrap with abbreviation" }
)

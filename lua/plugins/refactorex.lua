vim.pack.add({
	"https://github.com/synic/refactorex.nvim",
})

require("refactorex").setup({
	auto_update = false,
	pin_version = nil,
})

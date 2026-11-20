vim.lsp.config("refactorex", {
	cmd = { "devenv", "--quiet", "shell", "--", "refactorex", "--stdio" },
	root_markers = { "mix.exs", ".git" },
	filetypes = { "elixir" },
})

vim.lsp.enable("refactorex")

vim.lsp.config("tailwindcss-language-server", {
	cmd = { "tailwindcss-language-server", "--stdio" },
	root_markers = { ".git" },
	filetypes = {
		"css",
		"elixir",
		"eelixir",
		"heex",
		"html",
		"javascript",
		"javascriptreact",
		"less",
		"sass",
		"scss",
		"typescript",
		"typescriptreact",
	},
	settings = {
		tailwindCSS = {
			validate = true,
			includeLanguages = {
				eelixir = "html-eex",
				elixir = "phoenix-heex",
				heex = "phoenix-heex",
			},
		},
	},
})

vim.lsp.enable("tailwindcss-language-server")

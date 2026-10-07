vim.lsp.config("emmet_language_server", {
	cmd = { "emmet-language-server", "--stdio" },
	root_markers = { ".git" },
	filetypes = {
		"css",
		"elixir",
		"heex",
		"html",
		"javascriptreact",
		"less",
		"sass",
		"scss",
		"typescriptreact",
	},
	init_options = {
		includeLanguages = {
			elixir = "html",
			heex = "html",
		},
	},
})

vim.lsp.enable("emmet_language_server")



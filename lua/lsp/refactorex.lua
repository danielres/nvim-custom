vim.lsp.config("refactorex", {
	cmd = { "devenv", "--quiet", "shell", "--", "refactorex", "--stdio" },
	root_markers = { "mix.exs", ".git" },
	filetypes = { "elixir" },
	on_init = function(client)
		-- nvim-emmet broadcasts this request, which crashes GenLSP.
		local supports = client.supports_method

		function client:supports_method(method, ...)
			return method ~= "emmet/expandAbbreviation" and supports(self, method, ...)
		end
	end,
})

vim.lsp.enable("refactorex")

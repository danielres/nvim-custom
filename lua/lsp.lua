vim.lsp.config("elixirls", {
	cmd = { "elixir-ls" },
	root_markers = { "mix.exs", ".git" },
	filetypes = { "elixir", "eelixir", "heex" },
})

vim.lsp.enable("elixirls")

vim.lsp.enable('tsserver')

vim.lsp.config('tsserver', {
  cmd = {'typescript-language-server', '--stdio'},
  filetypes = { 'typescript' },
  root_dir = vim.fs.root(0, {'package.json', '.git'}),
  on_attach = on_attach,
  capabilities = capabilities,
})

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

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("kickstart-lsp-attach", { clear = true }),
	callback = function(event)
		local map = function(keys, func, desc, mode)
			mode = mode or "n"
			vim.keymap.set(mode, keys, func, { buffer = event.buf, desc = "LSP: " .. desc })
		end
		map("<localleader>n", vim.lsp.buf.rename, "Re[n]ame")
		map("<localleader>a", vim.lsp.buf.code_action, "Code [A]ction", { "n", "x" })

		-- -- Fuzzy find all the symbols in your current document.
		-- --  Symbols are things like variables, functions, types, etc.
		-- -- map('<localleader>s', require('telescope.builtin').lsp_document_symbols, 'Document [S]ymbols')
		--
		-- -- Fuzzy find all the symbols in your current workspace.
		-- --  Similar to document symbols, except searches over your entire project.
		-- -- map('<localleader>S', require('telescope.builtin').lsp_dynamic_workspace_symbols, 'Workspace [S]ymbols')
		--
		-- -- Jump to the type of the word under your cursor.
		-- --  Useful when you're not sure what type a variable is and you want to see
		-- --  the definition of its *type*, not where it was *defined*.
		-- -- map('<localleader>y', require('telescope.builtin').lsp_type_definitions, 'T[Y]pe Definition')
		--
		-- -- This function resolves a difference between neovim nightly (version 0.11) and stable (version 0.10)
		-- ---@param client vim.lsp.Client
		-- ---@param method vim.lsp.protocol.Method
		-- ---@param bufnr? integer some lsp support methods only in specific files
		-- ---@return boolean
		-- local function client_supports_method(client, method, bufnr)
		--   if vim.fn.has 'nvim-0.11' == 1 then
		--     return client:supports_method(method, bufnr)
		--   else
		--     return client.supports_method(method, { bufnr = bufnr })
		--   end
		-- end
		--
		-- -- The following two autocommands are used to highlight references of the
		-- -- word under your cursor when your cursor rests there for a little while.
		-- --    See `:help CursorHold` for information about when this is executed
		-- --
		-- -- When you move your cursor, the highlights will be cleared (the second autocommand).
		-- local client = vim.lsp.get_client_by_id(event.data.client_id)
		-- if client and client.name == 'dexter' then
		--   map('<leader>va', function()
		--     vim.lsp.buf.definition {
		--       filter = function(definition_client)
		--         return definition_client.name == 'dexter'
		--       end,
		--     }
		--   end, 'Dexter Definition')
		-- end
		--
		-- if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_documentHighlight, event.buf) then
		--   local highlight_augroup = vim.api.nvim_create_augroup('kickstart-lsp-highlight', { clear = false })
		--   vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
		--     buffer = event.buf,
		--     group = highlight_augroup,
		--     callback = vim.lsp.buf.document_highlight,
		--   })
		--
		--   vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
		--     buffer = event.buf,
		--     group = highlight_augroup,
		--     callback = vim.lsp.buf.clear_references,
		--   })
		--
		--   vim.api.nvim_create_autocmd('LspDetach', {
		--     group = vim.api.nvim_create_augroup('kickstart-lsp-detach', { clear = true }),
		--     callback = function(event2)
		--       vim.lsp.buf.clear_references()
		--       vim.api.nvim_clear_autocmds { group = 'kickstart-lsp-highlight', buffer = event2.buf }
		--     end,
		--   })
		-- end
		--
		-- -- The following code creates a keymap to toggle inlay hints in your
		-- -- code, if the language server you are using supports them
		-- --
		-- -- This may be unwanted, since they displace some of your code
		-- if client and client_supports_method(client, vim.lsp.protocol.Methods.textDocument_inlayHint, event.buf) then
		--   map('<leader>uh', function()
		--     vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf })
		--   end, 'Toggle Inlay [H]ints')
		-- end
	end,
})

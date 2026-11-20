vim.pack.add({
  "https://github.com/stevearc/conform.nvim",
})

require("conform").setup({
  formatters_by_ft = {
    elixir = { "mix" },
  },

  formatters = {
    mix = {
      env = {
        MIX_QUIET = "1",
      },
    },
  },
  -- format_on_save = {
  -- 	timeout_ms = 3000,
  -- 	lsp_format = "fallback",
  -- },
})

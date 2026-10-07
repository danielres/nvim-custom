vim.pack.add({
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter",
    version = "master",
  },
  {
    src = "https://github.com/nvim-treesitter/nvim-treesitter-context"
  },
})

require("treesitter-context").setup({
  max_lines = 3,
})

require("nvim-treesitter.configs").setup({
  ensure_installed = { "elixir", "heex", "javascript" },
  auto_install = true,
  highlight = {
    enable = true,
  },
  incremental_selection = {
    enable = true,
    keymaps = {
      init_selection = "<CR>",
      node_incremental = "<CR>",
      node_decremental = "<BS>",
      scope_incremental = "<Tab>",
    },
  },
})

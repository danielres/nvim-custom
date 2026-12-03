vim.pack.add({
  "https://github.com/MagicDuck/grug-far.nvim",
})

require("grug-far").setup({
  -- fix grug-far buffer name collision
  maxSearchCharsInTitles = 0,
})

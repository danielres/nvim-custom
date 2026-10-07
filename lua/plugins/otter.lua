vim.pack.add({
  {
    src = "https://github.com/jmbuhr/otter.nvim",
  },
})

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "eelixir", "elixir", "heex" },
  callback = function()
    require("otter").activate({ "javascript", "typescript" })
  end,
})

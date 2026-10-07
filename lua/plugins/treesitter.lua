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

local function captured_node(match, capture_id)
  local captured = match[capture_id]

  if type(captured) == "table" then
    return captured[1]
  end

  return captured
end

local function tag_name(tag, source)
  for child in tag:iter_children() do
    if child:type() == "start_tag" then
      for start_tag_child in child:iter_children() do
        if start_tag_child:type() == "tag_name" then
          return vim.treesitter.get_node_text(start_tag_child, source)
        end
      end
    end
  end
end

require("nvim-treesitter.configs").setup({
  ensure_installed = { "elixir", "heex", "javascript", "typescript" },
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

vim.treesitter.query.add_predicate("outside-script-body?", function(match, _, source, predicate)
  local node = captured_node(match, predicate[2])

  while node do
    if node:type() == "start_tag" then
      return true
    end

    if node:type() == "tag" then
      return tag_name(node, source) ~= "script"
    end

    node = node:parent()
  end

  return true
end, { force = true })

local heex_injections_path = vim.fn.stdpath("config") .. "/queries/heex/injections.scm"
local heex_injections = table.concat(vim.fn.readfile(heex_injections_path), "\n")
vim.treesitter.query.set("heex", "injections", heex_injections)

# Neovim

My personal Neovim configuration for Elixir, Phoenix LiveView, HEEx and TypeScript.
It uses Neovim’s built-in package manager, LSP client and Tree-sitter integration.

## Getting started

I use Neovim 0.12, Git and a Nerd Font for icons. I keep this configuration
under `vim-custom` so it can coexist with my default Neovim setup.

For a fresh installation, clone the repository into the configuration directory
and launch Neovim with the matching application name.

```sh
git clone https://github.com/danielres/nvim-custom.git "${XDG_CONFIG_HOME:-$HOME/.config}/vim-custom"
NVIM_APPNAME=vim-custom nvim
```

To launch it regularly, add an alias to your shell configuration.

```sh
alias vim='NVIM_APPNAME=vim-custom nvim'
```

### Project tools

This configuration doesn't use Mason, but **direnv** and **devenv** to manage language tools per project.
Thus each project can pin its own tool versions with Nix.

When I enter a project directory, direnv reads its `.envrc` and runs
`use devenv` to load the environment defined in `devenv.nix`. Neovim inherits
the project’s `PATH` when I launch it from that shell.

See [lex](https://github.com/danielres/lex) for an example of how I use
`.envrc` and `devenv.nix` to make language servers available to Neovim.


## Editing workflows

The leader key is **Space** and the local leader is **comma**.

| Keys | Mode | Action |
| --- | --- | --- |
| `Enter` | Normal | Select the syntax node under the cursor |
| `Enter` | Visual | Expand the selection to its parent |
| `Backspace` | Visual | Shrink the selection to a child |
| `Space xe` | Normal or visual | Wrap the current line or selection with Emmet |

### Finding language commands

I use **Space** for general editor commands and **comma** for language tools.
Grouping navigation, refactoring and LSP health checks under one prefix lets
me use the same starting point across languages. The available actions depend
on the language servers attached to the current buffer.

Open a source file and press `<leader>sk` (`Space sk`) to open the Snacks
keymap picker. Search for `,` to find local leader mappings.

The mappings live alongside the features they control.

- [Plugin keymaps](lua/keymaps/plugins.lua) define navigation and call hierarchy pickers.
- [LSP setup](lua/lsp.lua) adds buffer-local actions when a language server attaches.
- [Base keymaps](lua/keymaps/base.lua) include the LSP health check.

### Wrap a HEEx component

1. Place the cursor inside a component and press `Enter` until the selection covers the whole component.
2. Press `Space xe` and enter `div.flex.gap-4`.
3. Emmet wraps the selection in a `<div class="flex gap-4">`.

### Rename paired tags

With the cursor on `div` in `<div>Content</div>`, type `ciwspan<Esc>`.
The closing tag updates when you leave insert mode. This works in standalone
HEEx files and in Elixir `~H` sigils. See [HEEx tag matching](#heex-tag-matching)
for component support.

## Configuration layout

[init.lua](init.lua) sets the leaders and loads the configuration modules.

| Path | Responsibility |
| --- | --- |
| [lua/configs.lua](lua/configs.lua) | Editor options |
| [lua/keymaps.lua](lua/keymaps.lua) and [lua/keymaps/](lua/keymaps/) | General keybindings |
| [lua/autocmds.lua](lua/autocmds.lua) | Editor event handlers |
| [lua/plugins.lua](lua/plugins.lua) and [lua/plugins/](lua/plugins/) | Plugin load order, setup and plugin-specific mappings |
| [lua/lsp.lua](lua/lsp.lua) and [lua/lsp/](lua/lsp/) | Shared LSP mappings and individual server configurations |
| [queries/](queries/) | Tree-sitter query overrides |
| [snippets/](snippets/) | Language snippets |
| [nvim-pack-lock.json](nvim-pack-lock.json) | Pinned plugin revisions |

## Maintaining the configuration

I prefer built-in Neovim features when they meet my needs. Each plugin or
language server owns its setup and any workarounds specific to it.

To add a plugin, create a module in `lua/plugins/` that calls `vim.pack.add()`,
configures the plugin and defines its mappings. Require the module from
[lua/plugins.lua](lua/plugins.lua). Load order matters here. For example,
the Tree-sitter module captures Neovim’s syntax selection mappings before
`mini.ai` replaces them. Keep the lockfile under version control.

To add a language server, define it with `vim.lsp.config()` and enable it with
`vim.lsp.enable()` in `lua/lsp/`. Require the module from [lua/lsp.lua](lua/lsp.lua)
and make the executable available in the project environment.

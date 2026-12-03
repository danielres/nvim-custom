vim.pack.add({
	"https://github.com/folke/snacks.nvim",
})

local Snacks = require("snacks")

Snacks.setup({
	gitbrowse = {},
	image = {},
	notifier = {},
	picker = {
		sources = {
			buffers = { layout = { fullscreen = true } },
			diagnostics = { layout = { fullscreen = true } },
			files = { layout = { fullscreen = true } },
			gh_pr = { layout = { fullscreen = true } },
			git_branches = { layout = { fullscreen = true } },
			keymaps = { layout = { fullscreen = true } },
			lsp_references = { layout = { fullscreen = true } },
			recent = { layout = { fullscreen = true } },
			smart = { layout = { fullscreen = true } },

			explorer = {
				actions = {
					grug_far = function(picker)
						local grug_far = require("grug-far")
						local paths = {}

						for _, entry in ipairs(picker:selected({ fallback = true })) do
							local path = entry.dir and entry.file or vim.fs.dirname(entry.file)
							table.insert(paths, vim.fn.fnameescape(path))
						end

						if not grug_far.has_instance("explorer") then
							grug_far.open({ instanceName = "explorer" })
						else
							grug_far.get_instance("explorer"):open()
						end

						grug_far.get_instance("explorer"):update_input_values({
							paths = table.concat(paths, "\n"),
						}, false)
					end,
				},
				win = {
					list = {
						keys = {
							["gs"] = "grug_far",
						},
					},
				},
			},
		},
	},
	words = {
		enabled = true,
	},
	styles = {
		lazygit = { width = 0, height = 0 },
		scratch = { width = 0, height = 0 },
		terminal = {
			bo = {
				filetype = "snacks_terminal",
			},
			wo = {},
			stack = true,
			keys = {
				["<C-h>"] = {
					function()
						vim.cmd("stopinsert")
						vim.cmd("wincmd h")
					end,
					mode = "t",
				},
				["<C-j>"] = {
					function()
						vim.cmd("stopinsert")
						vim.cmd("wincmd j")
					end,
					mode = "t",
				},
				["<C-k>"] = {
					function()
						vim.cmd("stopinsert")
						vim.cmd("wincmd k")
					end,
					mode = "t",
				},
				["<C-l>"] = {
					function()
						vim.cmd("stopinsert")
						vim.cmd("wincmd l")
					end,
					mode = "t",
				},
				["<C-/>"] = {
					function()
						vim.cmd("stopinsert")
						Snacks.terminal.toggle()
					end,
					mode = "t",
				},
				gf = function(self)
					local file = vim.fn.findfile(vim.fn.expand("<cfile>"), "**")
					if file == "" then
						Snacks.notify.warn("No file under cursor")
					else
						self:hide()
						vim.schedule(function()
							vim.cmd("edit " .. vim.fn.fnameescape(file))
						end)
					end
				end,
				term_normal = {
					"<Esc>",
					function(self)
						self.esc_timer = self.esc_timer or (vim.uv or vim.loop).new_timer()
						if self.esc_timer:is_active() then
							self.esc_timer:stop()
							vim.cmd("stopinsert")
						else
							self.esc_timer:start(200, 0, function() end)
							return "<Esc>"
						end
					end,
					mode = "t",
					expr = true,
					desc = "Double escape to normal mode",
				},
			},
		},
	},
	lazygit = {
		configure = true,
		theme_path = vim.fs.normalize(vim.fn.stdpath("cache") .. "/lazygit-theme.yml"),
	},
	toggle = {},
})

Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
Snacks.toggle.diagnostics():map("<leader>ud")
Snacks.toggle.line_number():map("<leader>ul")
Snacks.toggle
	.option("conceallevel", {
		off = 0,
		on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
	})
	:map("<leader>uc")
Snacks.toggle.treesitter():map("<leader>uT")
Snacks.toggle.inlay_hints():map("<leader>uh")
Snacks.toggle.dim():map("<leader>uD")
Snacks.toggle.zoom():map("<leader>bz")

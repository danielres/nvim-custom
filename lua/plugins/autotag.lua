vim.pack.add({
	"https://github.com/windwp/nvim-ts-autotag",
})

require("nvim-ts-autotag").setup({
	opts = {
		-- Defaults
		enable_close = true, -- Auto close tags
		enable_rename = true, -- Auto rename pairs of tags
		enable_close_on_slash = false, -- Auto close on trailing </
	},
	-- Also override individual filetype configs, these take priority.
	-- Empty by default, useful if one of the "opts" global settings
	-- doesn't work well in a specific filetype
	-- per_filetype = {
	--   ["html"] = {
	--     enable_close = false
	--   }
	-- }
})

-- HEEx keeps mismatched closing tags as regular end nodes.
local tags = require("nvim-ts-autotag.config.init")
tags:add(tags:get("heex"):override("heex", {
	element_tag = { "tag", "component" },
	close_tag_pattern = { "end_tag", "end_component" },
	close_name_tag_pattern = { "tag_name", "component_name" },
}))
tags:add_alias("elixir", "heex")

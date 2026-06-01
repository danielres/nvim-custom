vim.pack.add({
	{ src = "https://github.com/monaqa/dial.nvim" },
})

local dial_map = require("dial.map")

local dials_by_filetype = {
	css = "css",
	javascript = "typescript",
	javascriptreact = "typescript",
	json = "json",
	lua = "lua",
	markdown = "markdown",
	python = "python",
	sass = "css",
	scss = "css",
	typescript = "typescript",
	typescriptreact = "typescript",
}

local function current_group()
	return dials_by_filetype[vim.bo.filetype] or "default"
end

local function current_mode(normal_mode, visual_mode)
	local mode = vim.fn.mode(true)
	local is_visual = mode == "v" or mode == "V" or mode == "\22"

	return is_visual and visual_mode or normal_mode
end

local function dial(increment_or_decrement, normal_mode, visual_mode)
	local function_name = (increment_or_decrement == "increment" and "inc_" or "dec_") .. current_mode(normal_mode, visual_mode)

	return dial_map[function_name](current_group())
end

local function manipulate(increment_or_decrement, normal_mode, visual_mode, count)
	dial_map.manipulate(increment_or_decrement, current_mode(normal_mode, visual_mode), current_group(), count)
end

vim.keymap.set({ "n", "v" }, "<C-a>", function()
	return dial("increment", "normal", "visual")
end, { expr = true, desc = "Increment" })

vim.keymap.set({ "n", "v" }, "<C-x>", function()
	return dial("decrement", "normal", "visual")
end, { expr = true, desc = "Decrement" })

vim.keymap.set({ "n", "x" }, "g<C-a>", function()
	return dial("increment", "gnormal", "gvisual")
end, { expr = true, desc = "Increment" })

vim.keymap.set({ "n", "x" }, "g<C-x>", function()
	return dial("decrement", "gnormal", "gvisual")
end, { expr = true, desc = "Decrement" })

vim.keymap.set({ "n", "v" }, "<C-S-A>", function()
	manipulate("increment", "normal", "visual", 10)
end, { desc = "Increment by 10" })

vim.keymap.set({ "n", "v" }, "<C-S-X>", function()
	manipulate("decrement", "normal", "visual", 10)
end, { desc = "Decrement by 10" })

local augend = require("dial.augend")

local logical_alias = augend.constant.new({
	elements = { "&&", "||" },
	word = false,
	cyclic = true,
})

local ordinal_numbers = augend.constant.new({
	elements = { "first", "second", "third", "fourth", "fifth", "sixth", "seventh", "eighth", "ninth", "tenth" },
	word = false,
	cyclic = true,
})

local weekdays = augend.constant.new({
	elements = { "Monday", "Tuesday", "Wednesday", "Thursday", "Friday", "Saturday", "Sunday" },
	word = true,
	cyclic = true,
})

local months = augend.constant.new({
	elements = {
		"January",
		"February",
		"March",
		"April",
		"May",
		"June",
		"July",
		"August",
		"September",
		"October",
		"November",
		"December",
	},
	word = true,
	cyclic = true,
})

local capitalized_boolean = augend.constant.new({
	elements = { "True", "False" },
	word = true,
	cyclic = true,
})

local groups = {
	default = {
		augend.integer.alias.decimal,
		augend.integer.alias.hex,
		augend.constant.alias.bool,
		ordinal_numbers,
		weekdays,
		months,
		capitalized_boolean,
		logical_alias,
		augend.hexcolor.new({ case = "lower" }),
		augend.hexcolor.new({ case = "upper" }),
	},
	typescript = {
		augend.constant.new({ elements = { "let", "const" } }),
	},
	css = {
		augend.hexcolor.new({ case = "lower" }),
		augend.hexcolor.new({ case = "upper" }),
	},
	markdown = {
		augend.constant.new({ elements = { "[ ]", "[x]" }, word = false, cyclic = true }),
		augend.misc.alias.markdown_header,
	},
	json = {
		augend.semver.alias.semver,
	},
	lua = {
		augend.constant.new({ elements = { "and", "or" }, word = true, cyclic = true }),
	},
	python = {
		augend.constant.new({ elements = { "and", "or" } }),
	},
}

for name, group in pairs(groups) do
	if name ~= "default" then
		vim.list_extend(group, groups.default)
	end
end

require("dial.config").augends:register_group(groups)

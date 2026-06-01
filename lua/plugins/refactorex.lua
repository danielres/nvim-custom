vim.pack.add({
	"https://github.com/synic/refactorex.nvim",
})

local required_commands = { "nc", "curl", "tar", "mix" }
local dependencies_available = vim.iter(required_commands):all(function(command)
	return vim.fn.executable(command) == 1
end)

if dependencies_available then
	require("refactorex").setup({
		auto_update = false,
		pin_version = nil,
	})
end

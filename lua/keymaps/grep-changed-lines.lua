return function(title, diff_args)
	local cwd = Snacks.git.get_root(vim.fn.getcwd())
	if not cwd then
		Snacks.notify.warn("Not in a git repository")
		return
	end

	Snacks.picker.pick({
		title = title,
		format = "file",
		preview = "file",
		live = true,
		supports_live = true,
		show_empty = true,
		finder = function(_, ctx)
			local search = vim.trim(ctx.filter.search)
			local regex

			if search ~= "" then
				local ok
				ok, regex = pcall(vim.regex, search)
				if not ok then
					return {}
				end
			end

			local lines = vim.fn.systemlist({
				"git",
				"-C",
				cwd,
				"--no-pager",
				"diff",
				"--no-color",
				"--no-ext-diff",
				"--unified=0",
				"--diff-filter=ACMRT",
				unpack(diff_args),
			})
			if vim.v.shell_error ~= 0 then
				return {}
			end

			local items = {}
			local diff = require("snacks.picker.source.diff").parse(lines)

			for _, block in ipairs(diff.blocks) do
				for _, hunk in ipairs(block.hunks) do
					local line_number = hunk.right.line

					for _, line in ipairs(hunk.diff) do
						if line:sub(1, 2) == "@@" then
							-- hunk header
						elseif line:sub(1, 1) == "+" then
							local text = line:sub(2)
							local from, to = 0, 0

							if regex then
								from, to = regex:match_str(text)
							end

							if not regex or from then
								local positions = {}
								if regex then
									for column = from + 1, to do
										positions[#positions + 1] = column
									end
								end

								items[#items + 1] = {
									cwd = cwd,
									file = block.file,
									line = text,
									pos = { line_number, from },
									positions = regex and positions or nil,
									text = ("%s:%d:%s"):format(block.file, line_number, text),
								}
							end

							line_number = line_number + 1
						elseif line:sub(1, 1) ~= "-" then
							line_number = line_number + 1
						end
					end
				end
			end

			return items
		end,
	})
end

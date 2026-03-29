local M = {}

M.schemes = {
	{
		name = "dev",
		dir = "/path/to/dev",
	},
	{
		name = "stg",
		dir = "/path/to/stg",
	},
	{
		name = "prd",
		dir = "/path/to/prd",
	},
}

local default_keys = {
	pick = "<leader>tf",
}

function M.setup(opts)
	vim.ui.select(M.schemes, {
		prompt = "Select terraform target",
		format_item = function(item)
			return string.format("%s (%s)", item.name, item.dir)
		end,
	}, function(choice)
		if not choice then
			return
		end

		vim.cmd(vim.fn.fnamescape(choice.dir))
		vim.notify("cwd: " .. vim.fn.getcwd())
	end)
end

return M

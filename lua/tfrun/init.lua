local M = {}

M.schemes = {}

local default_keys = {
	pick = "<leader>tf",
}

function M.setup(opts)
	opts = opts or {}
	M.schemes = opts.schemes or {}

	local keys = vim.tbl_extend("force", default_keys, opts.keys or {})

	if keys.pick then
		vim.keymap.set("n", keys.pick, M.pick, { desc = "Select terraform action" })
	end
end

return M

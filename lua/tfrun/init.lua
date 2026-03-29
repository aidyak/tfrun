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

local terraform_actions = {
	{ label = "plan", command = "terraform plan" },
	{ label = "apply", command = "terraform apply" },
	{ label = "destroy", command = "terraform destroy" },
	{ label = "fmt", command = "terraform fmt" },
	{ label = "validate", command = "terraform validate" },
}

local function run_terraform(dir, cmd)
	if vim.fn.isdirectory(dir) == 0 then
		vim.notify("Directory does not exist: " .. dir, vim.log.levels.ERROR)
		return
	end

	vim.system(cmd, {
		cwd = dir,
		text = true,
	}, function(obj)
		vim.schedule(function()
			if obj.code == 0 then
				vim.notify(
					obj.stdout ~= "" and obj.stdout or "Command executed successfully: " .. cmd,
					vim.log.levels.INFO
				)
			else
				vim.notify(obj.stderr ~= "" and obj.stderr or "Command failed: " .. cmd)
			end
		end)
	end)
end

function M.pick()
	vim.ui.select(M.schemes, {
		prompt = "Select terraform target",
		format_item = function(item)
			return string.format("%s (%s)", item.name, item.dir)
		end,
	}, function(choice)
		if not choice then
			return
		end

		vim.ui.select(terraform_actions, {
			prompt = "Select terraform action",
			format_item = function(item)
				return item.label
			end,
		}, function(action_choice)
			if not action_choice then
				return
			end

			run_terraform(choice.dir, action_choice.command)
		end)
	end)
end

return M

-- Define helper function before setup
local function prompt_args_runner(base_cmd)
	return function()
		vim.ui.input({ prompt = "Arguments (leave empty for none): " }, function(input)
			if not input then
				return
			end

			local cmd = base_cmd
			if input ~= "" then
				cmd = cmd .. " " .. input
			end

			require("code_runner.commands").run_from_fn(cmd)
		end)
	end
end

return {
	{
		"CRAG666/code_runner.nvim",
		cmd = { "RunCode", "RunFile", "RunProject", "RunClose", "CRFiletype", "CRProjects" },
		opts = {
			mode = "float",
			float = { close_key = "q", border = "rounded" },

			filetype = {
				c = prompt_args_runner(
					"cd $dir && gcc $fileName -o /tmp/$fileNameWithoutExt && /tmp/$fileNameWithoutExt"
				),
				cpp = prompt_args_runner(
					"cd $dir && g++ $fileName -o /tmp/$fileNameWithoutExt && /tmp/$fileNameWithoutExt"
				),
			},
		},
	},
}

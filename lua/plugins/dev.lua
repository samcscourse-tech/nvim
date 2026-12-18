return {
	{
		"qiumix/emmylua_ls_bridge.nvim",
		dependencies = { "folke/lazydev.nvim" },
		ft = "lua",
		config = function()
			vim.lsp.enable("emmylua_ls")
		end,
	},
}

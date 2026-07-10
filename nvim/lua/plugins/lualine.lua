return {
	"nvim-lualine/lualine.nvim",
	dependencies = "nvim-tree/nvim-web-devicons",
	event = "VeryLazy",
	opts = {
		options = {
			theme = "catppuccin-mocha", -- matches your theme
			component_separators = { left = "", right = "" },
			section_separators = { left = "", right = "" },
			globalstatus = true, -- one bar for all splits
		},
		sections = {
			lualine_a = { "mode" },
			lualine_b = { "branch", "diff", "diagnostics" },
			lualine_c = { { "filename", path = 1 } }, -- shows relative path
			lualine_x = { "filesize", "encoding", "filetype" },
			lualine_y = { "progress" },
			lualine_z = { "location" },
		},
	},
}

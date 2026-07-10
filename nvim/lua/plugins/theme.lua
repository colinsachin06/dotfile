return {
	"catppuccin/nvim",
	name = "catppuccin",
	lazy = false,
	priority = 1000,
	opts = {
		flavour = "mocha",
		no_italic = false,
		term_colors = true,
		transparent_background = true,
		styles = {
			comments = { "italic" },
			conditionals = {},
			loops = {},
			functions = { "bold" },
			keywords = {},
			strings = {},
			variables = {},
			numbers = {},
			booleans = {},
			properties = {},
			types = { "bold" },
		},
		color_overrides = {
			mocha = {
				base = "#000000", -- pure black background
				mantle = "#000000",
				crust = "#000000",
			},
		},
		integrations = {
			nvimtree = true,
			bufferline = true,
			treesitter = true,
			telescope = { enabled = true },
			mason = true,
			native_lsp = {
				enabled = true,
				underlines = {
					errors = { "undercurl" },
					warnings = { "undercurl" },
				},
			},
		},
	},
	config = function(_, opts)
		require("catppuccin").setup(opts)
		vim.cmd("colorscheme catppuccin")
	end,
}

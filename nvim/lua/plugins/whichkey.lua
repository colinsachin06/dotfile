return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		delay = 300, -- shows popup after 300ms of holding a key
		icons = {
			mappings = true,
		},
		spec = {
			{ "<leader>f", desc = "File Explorer" },
			{ "<leader>r", desc = "Run / Open file" },
			{ "<leader>s", group = "Splits" },
			{ "<leader>l", group = "Live Server" },
			{ "<leader>t", group = "TODO" },
			{ "<leader>g", group = "Git" },
		},
	},
}

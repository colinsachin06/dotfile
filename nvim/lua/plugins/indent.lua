return {
	"lukas-reineke/indent-blankline.nvim",
	event = { "BufReadPost", "BufNewFile" },
	main = "ibl",
	opts = {
		indent = {
			char = "│", -- the indent line character
		},
		scope = {
			enabled = true, -- highlights current scope
			show_start = true,
		},
	},
}

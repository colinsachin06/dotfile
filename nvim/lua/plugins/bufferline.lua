return {
	"akinsho/bufferline.nvim",
	version = "*",
	event = "VeryLazy", -- ✅ add this line
	dependencies = "nvim-tree/nvim-web-devicons",
	config = function()
		require("bufferline").setup({
			options = {
				diagnostics = "nvim_lsp",
				always_show_bufferline = true,
				offsets = {
					{
						filetype = "NvimTree", -- ✅ keep as NvimTree
						text = "File Explorer",
						highlight = "Directory",
						text_align = "left",
					},
				},
			},
		})
	end,
	keys = {
		{ "<S-h>", "<cmd>bprevious<cr>", desc = "Go to Previous Tab" },
		{ "<S-l>", "<cmd>bnext<cr>", desc = "Go to Next Tab" },
		{ "<leader>c", "<cmd>bdelete<cr>", desc = "Close Current Tab" },
	},
}

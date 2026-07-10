return {
	"folke/todo-comments.nvim",
	dependencies = { "nvim-lua/plenary.nvim" },
	event = "BufReadPost",
	config = function()
		require("todo-comments").setup({
			signs = true, -- show icons in sign column
			highlight = {
				keyword = "bg", -- highlight the keyword with bg color
				after = "fg", -- highlight text after keyword
			},
		})
	end,
}

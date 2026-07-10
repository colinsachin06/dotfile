return {
	"nvim-treesitter/nvim-treesitter",
	branch = "main", -- ✅ fixes the substitute node error on nvim 0.11
	build = ":TSUpdate",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		require("nvim-treesitter").setup({
			ensure_installed = { "html", "css", "javascript", "lua", "cpp", "c" },
			auto_install = true,
		})
		-- highlight, indent and incremental_selection are enabled by default on main branch
	end,
}

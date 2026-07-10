return {
	"NvChad/nvim-colorizer.lua",
	event = { "BufReadPost", "BufNewFile" },
	config = function()
		require("colorizer").setup({
			filetypes = { "*", "!lazy" },
			user_default_options = {
				RGB = true,
				RRGGBB = true,
				names = true,
				rgb_fn = true,
				hsl_fn = true,
				css = true,
				css_fn = true,
				mode = "virtualtext", -- ✅ changed
				virtualtext = "■", -- ✅ colored box after the value
			},
		})
	end,
}

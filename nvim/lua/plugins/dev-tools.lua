return {
	{
		"nvim-tree/nvim-tree.lua",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		init = function()
			vim.g.loaded_netrw = 1
			vim.g.loaded_netrwPlugin = 1
		end,
		keys = {
			{ "<leader>f", "<cmd>NvimTreeToggle<CR>", desc = "Toggle file explorer" },
		},
		opts = {
			view = { width = 30, side = "left" },
			filters = { dotfiles = false },
			renderer = { group_empty = true },
		},
	},
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		lazy = false,
		opts = {
			direction = "horizontal",
			size = 15,
		},
		config = function(_, opts)
			require("toggleterm").setup(opts)
			local Terminal = require("toggleterm.terminal").Terminal

			local function run_code()
				vim.cmd("write")
				local file = vim.fn.expand("%:p")
				local bin = vim.fn.expand("%:p:r")
				local ft = vim.bo.filetype
				local cmd

				if ft == "cpp" then
					cmd = string.format('g++ -std=c++17 -O2 -Wall -o "%s" "%s" && "%s"', bin, file, bin)
				elseif ft == "c" then
					cmd = string.format('gcc -O2 -Wall -o "%s" "%s" && "%s"', bin, file, bin)
				elseif ft == "html" then
					vim.cmd("!xdg-open " .. file) -- ✅ opens in browser
					return
				else
					vim.notify("No run command for filetype: " .. ft, vim.log.levels.WARN)
					return
				end

				local input = vim.fn.expand("%:p:h") .. "/input.txt"
				if vim.fn.filereadable(input) == 1 then
					cmd = cmd .. ' < "' .. input .. '"'
				end

				Terminal:new({ cmd = cmd, close_on_exit = false }):toggle()
			end

			vim.keymap.set("n", "<leader>r", run_code, { desc = "Compile & run / Open file" })
		end,
	},
}

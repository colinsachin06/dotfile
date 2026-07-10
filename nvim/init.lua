-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)
-- Line numbers
vim.opt.number = true -- shows line numbers
vim.opt.relativenumber = true -- shows relative numbers (great for jumping)
vim.opt.clipboard = "unnamedplus" -- use system clipboard for yank/paste

-- Leader keys MUST be set before lazy loads
vim.g.mapleader = " "
vim.g.maplocalleader = " "
-- Run current JS file with Node.js
vim.keymap.set("n", "<leader>rn", function()
	vim.cmd("split | terminal node " .. vim.fn.expand("%"))
end, { desc = "Run Node.js file" })
-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	install = { colorscheme = { "habamax" } },
	checker = { enabled = true },
})

-- ✅ Load keymaps AFTER lazy
require("keymaps")

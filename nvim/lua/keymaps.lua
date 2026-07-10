local map = vim.keymap.set

-- ─── Split panes ────────────────────────────────────────────────────
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontal" })
map("n", "<leader>sx", "<C-w>q", { desc = "Close split" })

-- ─── Navigate between splits ────────────────────────────────────────
map("n", "<C-h>", "<C-w>h", { desc = "Move to left split" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right split" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom split" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top split" })

-- ─── Live Server ────────────────────────────────────────────────────
map("n", "<leader>ls", function()
	local dir = vim.fn.expand("%:p:h")
	vim.fn.jobstart({ "browser-sync", "start", "--server", dir, "--files", "**/*", "--port", "5500" })
	print("Live server started → localhost:5500")
end, { desc = "Live Server Start" })

map("n", "<leader>lx", function()
	vim.fn.system("pkill -f browser-sync")
	print("Live server stopped")
end, { desc = "Live Server Stop" })

-- ─── TODO navigation ────────────────────────────────────────────────
map("n", "]t", function()
	require("todo-comments").jump_next()
end, { desc = "Next TODO" })
map("n", "[t", function()
	require("todo-comments").jump_prev()
end, { desc = "Prev TODO" })
map("n", "<leader>td", ":TodoTelescope<CR>", { desc = "Search TODOs" })

-- ─── Paste in command mode ───────────────────────────────────────────
map("c", "<C-v>", "<C-r>+", { desc = "Paste from clipboard" })

local map = vim.keymap.set

-- General
map("n", "<Esc>", "<cmd>nohlsearch<CR>", {
	desc = "Clear search highlights",
})

-- Save, quit and format
map("n", "<leader>w", "<cmd>write<CR>", {
	desc = "Save file",
})

map("n", "<leader>q", "<cmd>quit<CR>", {
	desc = "Quit Neovim",
})

map("n", "<leader>x", "<cmd>wq<CR>", {
	desc = "Save and quit",
})

--Format keymap
map("n", "<leader>f", function()
	require("conform").format({ async = true, lsp_format = "fallback" })
end, { desc = "Format file" })

map("n", "<leader>W", function()
	require("conform").format({ async = true, lsp_format = "fallback" }, function(err)
		if not err then
			vim.cmd.write()
		end
	end)
end, { desc = "Format file" })

map("i", "<C-z>", "<Esc>ui", { desc = "Undo" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", {
	desc = "Move to left window",
})

map("n", "<C-j>", "<C-w>j", {
	desc = "Move to bottom window",
})

map("n", "<C-k>", "<C-w>k", {
	desc = "Move to top window",
})

map("n", "<C-l>", "<C-w>l", {
	desc = "Move to right window",
})

-- Window splitting
map("n", "<leader>sv", "<cmd>vsplit<CR>", {
	desc = "Split window vertically",
})

map("n", "<leader>sh", "<cmd>split<CR>", {
	desc = "Split window horizontally",
})

map("n", "<leader>se", "<C-w>=", {
	desc = "Equalize window sizes",
})

map("n", "<leader>sx", "<cmd>close<CR>", {
	desc = "Close current split",
})

-- Move lines
map("n", "<A-j>", ":move .+1<CR>==", {
	desc = "Move line down",
})

map("n", "<A-k>", ":move .-2<CR>==", {
	desc = "Move line up",
})

-- Better indentation
map("v", "<", "<gv", {
	desc = "Indent left",
})

map("v", ">", ">gv", {
	desc = "Indent right",
})

-- Keep cursor centered
map("n", "n", "nzzzv", {
	desc = "Next search result centered",
})

map("n", "N", "Nzzzv", {
	desc = "Previous search result centered",
})

-- Buffer navigation
map("n", "<S-l>", "<cmd>bnext<CR>", {
	desc = "Next buffer",
})

map("n", "<S-h>", "<cmd>bprevious<CR>", {
	desc = "Previous buffer",
})

--Telescope Keymaps
map("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Find Files (fd)" })
map("n", "<leader>fg", "<cmd>Telescope live_grep<cr>", { desc = "Live Grep (rg)" })
map("n", "<leader>fw", "<cmd>Telescope grep_string<cr>", { desc = "Find Word Under Cursor (rg)" })
map("n", "<leader>ft", "<cmd>Telescope buffers<cr>", { desc = "Find Buffers" })
map("n", "<leader>fh", "<cmd>Telescope help_tags<cr>", { desc = "Help Tags" })
map("n", "<leader>fb", "<cmd>Telescope file_browser<cr>", { desc = "File Browser" })

--Diagnostic Keymaps
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic popup" })
map("n", "<leader>dn", function()
	vim.diagnostic.jump({
		count = 1,
		wrap = true,
		on_jump = function()
			vim.diagnostic.open_float({ focusable = false })
		end,
	})
end, { desc = "Next diagnostic & open popup" })
map("n", "<leader>dp", function()
	vim.diagnostic.jump({
		count = -1,
		wrap = true,
		on_jump = function()
			vim.diagnostic.open_float({ focusable = false })
		end,
	})
end, { desc = "Previous diagnostic & open popup" })

--Run Code
map("n", "<C-r>", "<cmd>w<cr><cmd>RunFile<cr>", { desc = "Code the current openfile" })
map("i", "<C-r>", "<cmd>w<cr><cmd>RunFile<cr>", { desc = "Code the current openfile" })

--wrap in parenthesses
map("v", "(", 'c(<C-r>")<Esc>', { desc = "Wrap selection in parentheses" })

-- Set Leader key
vim.g.mapleader = " "

-- Set Local Leader key
vim.g.maplocalleader = " "

local opt = vim.o

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.expandtab = true
opt.autoindent = true
opt.smartindent = true

-- Search
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Appearance
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.wrap = false
opt.scrolloff = 8
opt.sidescrolloff = 8

-- Window splitting
opt.splitright = true
opt.splitbelow = true

-- File handling
opt.undofile = true
opt.swapfile = false
opt.backup = false

-- Performance
opt.updatetime = 250
opt.timeoutlen = 900

-- Completion
opt.completeopt = "menu", "menuone", "noselect"

-- Command line
opt.cmdheight = 1

--copy to clipboard
opt.clipboard = "unnamedplus"

--Diagnostic Settings
vim.diagnostic.config({
	float = {
		border = "rounded",
	},
	virtual_text = true,
})


vim.wo.number = true
vim.o.relativenumber = true

-- sync clipboard between OS and vim
vim.o.clipboard = 'unnamedplus'

-- vim.o.wrap = false -- display lines as one long line (default true)

-- don't split words (default: flase)
vim.o.linebreak = true
vim.o.mouse = 'a'

-- autoindentation
vim.o.autoindent = true

-- case incentive searching
vim.o.ignorecase = true
-- search on capital properly
vim.o.smartcase = true

-- Tabs Settings
--
-- Convert Tabs to Spaces
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.tabstop = 4
vim.o.shiftwidth = 4

--
-- Force all horizental splits to go below current window
vim.o.splitbelow = true
-- Force all vertical splits to ge right to current window
vim.o.splitright = true

-- Set the min number of lines before/after the cursor
vim.o.scrolloff = 4

-- Don't See -- INSERT --
vim.o.showmode = false

-- disable swap files
vim.o.swapfile = flase

-- encoding written to the file
vim.o.fileencoding = 'utf-8'

-- enable break indent
vim.o.breakindent = true

vim.o.updatetime = 250

-- Save undo history
vim.o.undofile = true

-- If a file is being edited by another program (or was written to file while editing with another program), it is not allowed to be edited (default: true)
vim.o.writebackup = false

-- enable color features
vim.opt.termguicolors = true

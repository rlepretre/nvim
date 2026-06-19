
-- Line numbering settings
vim.o.number = true
vim.opt.relativenumber = true

-- Not sure what this does 
-- vim.o.showmode = false

-- Ensures wrapped lines have the same indentation as the original line
vim.o.breakindent = true

-- Allows to undo even after the file ahs been closed
vim.o.undofile = true

-- Case-insensitive searching UNLESS \C or one or more capital letters in the search term
vim.o.ignorecase = true
vim.o.smartcase = true

-- Keep the column left of the numbers on by default. It is used to display LSP diagnotics: errors, warnings, etc.
vim.o.signcolumn = 'yes'

-- Reduce the autosave (to swap) time to 250ms instead of 4000ms
vim.o.updatetime = 250

-- Configure how new splits should be opened
vim.o.splitright = true
vim.o.splitbelow = true

-- Makes whitespace characters more obvious
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }

-- Preview substitutions live, as you type!
vim.o.inccommand = 'split'

-- Show which line your cursor is on
vim.o.cursorline = true

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s)
vim.o.confirm = true

-- Set to true if you have a Nerd Font installed and selected in the terminal
vim.g.have_nerd_font = false


-- [[ Keybinds ]]
-- Remove search highlighting on escape

-- Set spacebar as leader key
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

-- Open terminal with ctrl+shift+`

-- Rebinds escape terminal to double Esc
-- NOTE: This won't work in all terminal emulators/tmux/etc. Try your own mapping
-- or just use <C-\><C-n> to exit terminal mode
vim.keymap.set('t', '<Esc><Esc>', '<C-\\><C-n>', { desc = 'Exit terminal mode' })
vim.keymap.set('n', '<leader>tt', '<cmd>split | terminal<CR>', {
  desc = 'Open terminal',
})

-- Keybinds to make split navigation easier.
--  Use CTRL+<hjkl> to switch between windows
--
--  See `:help wincmd` for a list of all window commands
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

-- Highlight when yanking (copying) text
vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- [[ Plugin Management via vim.pack ]]
local gh = function(x) return 'https://github.com/' .. x end

vim.pack.add({
  gh('folke/todo-comments.nvim'),
  gh('NMAC427/guess-indent.nvim'),
  gh('lewis6991/gitsigns.nvim'),
  gh('folke/which-key.nvim'),
  gh('folke/snacks.nvim'),
  gh('j-hui/fidget.nvim'),
  gh('neovim/nvim-lspconfig'),
  gh('mason-org/mason.nvim'),
  gh('mason-org/mason-lspconfig.nvim'),
  gh('WhoIsSethDaniel/mason-tool-installer.nvim'),
})

-- [[ Plugin Configuration ]]
require('plugins.simple')
require('plugins.gitsigns')
require('plugins.which-key')
require('plugins.snacks')
require('plugins.lsp')

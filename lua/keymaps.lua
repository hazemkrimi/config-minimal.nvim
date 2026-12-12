vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.keymap.set({ 'n', 'v' }, '<Space>', '<Nop>', { silent = true })

local opts = { noremap = true, silent = true }

vim.keymap.set("n", "n", "nzzzv", opts) -- Next search result (centered) 
vim.keymap.set("n", "N", "Nzzzv", opts) -- Previous search result (centered) 
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts) -- Half page down (centered)
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts) -- Half page up (centered)

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", opts) -- Move selection down
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", opts) -- Move selection up

vim.keymap.set('n', '<leader>vs', '<C-w>v', opts) -- Split window vertically
vim.keymap.set('n', '<leader>hs', '<C-w>s', opts) -- Split window horizontally
vim.keymap.set('n', '<leader>es', '<C-w>=', opts) -- Equalize splits
vim.keymap.set('n', '<leader>xs', ':close<CR>', opts) -- Close split

vim.keymap.set('n', '<C-k>', ':wincmd k<CR>', opts) -- Move to left split
vim.keymap.set('n', '<C-j>', ':wincmd j<CR>', opts) -- Move to below split
vim.keymap.set('n', '<C-h>', ':wincmd h<CR>', opts) -- Move to left split
vim.keymap.set('n', '<C-l>', ':wincmd l<CR>', opts) -- Move to above split

vim.keymap.set('n', '<M-J>', ':resize -2<CR>', opts) -- 
vim.keymap.set('n', '<M-K>', ':resize +2<CR>', opts) -- 
vim.keymap.set('n', '<M-L>', ':vertical resize -2<CR>', opts) --
vim.keymap.set('n', '<M-H>', ':vertical resize +2<CR>', opts) --

local builtin = require 'telescope.builtin'
vim.keymap.set('n', '<leader>sh', builtin.help_tags, opts) -- Search help
vim.keymap.set('n', '<leader>sk', builtin.keymaps, opts) -- Search keymaps
vim.keymap.set('n', '<leader>sf', builtin.find_files, opts) -- Search files
vim.keymap.set('n', '<leader>sg', builtin.live_grep, opts) -- Live grep
vim.keymap.set('n', '<leader>sd', builtin.diagnostics, opts) -- Search diagnostics
vim.keymap.set('n', '<leader><leader>', builtin.buffers, opts) -- Find existing buffers
vim.keymap.set('n', '<leader>/', function()
  builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown {
    winblend = 10,
    previewer = false,
  })
end, { desc = '[/] Fuzzily search in current buffer' })

vim.keymap.set('n', '<leader>lw', '<cmd>set wrap!<CR>', opts) -- Line wrap
vim.keymap.set('v', '<', '<gv', opts) -- Indent forward
vim.keymap.set('v', '>', '>gv', opts) -- Indent backward
vim.keymap.set("n", "<ESC>", ":nohlsearch<CR>", opts) -- Clear search highlights
vim.keymap.set("n", "J", "mzJ`z", opts) -- Join lines and keep cursor position
vim.keymap.set("n", "<leader>ec", function()
  vim.cmd.Explore(vim.fn.stdpath("config"))
end, opts) -- Edit config

vim.keymap.set("n", "<leader>tt", function()
  if vim.g.colors_name == "habamax" then
    vim.cmd.colorscheme("peachpuff")
  else 
    vim.cmd.colorscheme("habamax")
  end
end, opts) -- Toggle colorscheme

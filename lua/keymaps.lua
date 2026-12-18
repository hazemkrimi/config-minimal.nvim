vim.g.mapleader = " "
vim.g.maplocalleader = " "
vim.keymap.set({ "n", "v" }, "<Space>", "<Nop>", { silent = true })

local opts = { noremap = true, silent = true }

-- Clear search highlights
vim.keymap.set("n", "<ESC>", ":nohlsearch<CR>", opts)

-- Toggle colorscheme
vim.keymap.set("n", "<leader>tt", function()
  if vim.g.colors_name == "habamax" then
    vim.cmd.colorscheme("peachpuff")
  else 
    vim.cmd.colorscheme("habamax")
  end
end, opts)

-- Open netrw
vim.keymap.set("n", "<leader>e", ":Explore<CR>", opts)

-- Run compilation command
vim.keymap.set("n", "<leader>c", function()
  vim.ui.input({ prompt = "build command: ", completion = "shellcmd" }, function(cmd)
    if cmd and cmd ~= "" then
      vim.cmd("cgetexpr system(" .. vim.fn.string(cmd) .. ") | copen")
    end
  end)
end, opts)

-- Find file in working directory
vim.keymap.set("n", "<leader>ff", ":find ", {})

-- Find grep recursively in working directory
vim.keymap.set("n", "<leader>fg", ':silent grep! -rn ')

-- Paste without mutating clipboard
vim.keymap.set({ "n", "v" }, "p", "P", opts)

-- Paste in next line
vim.keymap.set("n", "P", ":put<CR>", opts)

-- Next search result
vim.keymap.set("n", "n", "nzzzv", opts)

-- Previous search result
vim.keymap.set("n", "N", "Nzzzv", opts)

-- Half page down
vim.keymap.set("n", "<C-d>", "<C-d>zz", opts)

-- Half page up
vim.keymap.set("n", "<C-u>", "<C-u>zz", opts) 

-- Split window vertically
vim.keymap.set('n', '<leader>vs', '<C-w>v', opts)

-- Split window horizontally
vim.keymap.set('n', '<leader>hs', '<C-w>s', opts) 

-- Equalize splits
vim.keymap.set('n', '<leader>es', '<C-w>=', opts)

-- Close split
vim.keymap.set('n', '<leader>xs', ':close<CR>', opts) 

-- Move to left split
vim.keymap.set('n', '<C-k>', ':wincmd k<CR>', opts) 

-- Move to bottom split
vim.keymap.set('n', '<C-j>', ':wincmd j<CR>', opts)

-- Move to left split
vim.keymap.set('n', '<C-h>', ':wincmd h<CR>', opts)

-- Move to top split
vim.keymap.set('n', '<C-l>', ':wincmd l<CR>', opts) 

-- Line wrap
vim.keymap.set('n', '<leader>lw', '<cmd>set wrap!<CR>', opts) 

-- Remove indenting forward
vim.keymap.set('n', '<', '<Nop>', opts)

-- Indent indenting backward
vim.keymap.set('n', '>', '<Nop>', opts)

-- Indent forward
vim.keymap.set('v', '<', '<gv', opts)

-- Indent backward
vim.keymap.set('v', '>', '>gv', opts)

-- Move selection down
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", opts) 

-- Move selection up
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", opts)

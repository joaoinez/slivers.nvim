vim.g.mapleader = ' '
vim.g.maplocalleader = ' '

vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)

if not vim.g.vscode then
  vim.o.number = true
  vim.o.relativenumber = true
  vim.o.showmode = false
  -- vim.o.breakindent = true
  vim.o.undofile = true
  vim.o.ignorecase = true
  vim.o.smartcase = true
  vim.o.signcolumn = 'yes'
  vim.o.updatetime = 250
  vim.o.timeoutlen = 300
  vim.o.splitright = true
  vim.o.splitbelow = true
  vim.o.list = true
  vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
  vim.o.inccommand = 'split'
  vim.o.cursorline = true
  vim.o.scrolloff = 10
  vim.o.confirm = true
  vim.o.smartindent = true
  vim.o.exrc = true -- Enable reading project-local configuration files (.nvim.lua, .nvimrc, .exrc).
  vim.o.colorcolumn = '80' -- Show character limit vertical bar.
  vim.opt.fillchars = { -- Characters to fill the statuslines, vertical separators and special lines in the window.
    foldopen = '',
    foldclose = '',
    -- fold = ' ',
    foldsep = ' ',
    -- diff = '╱',
    -- eob = ' ',
    foldinner = ' ',
  }
  vim.o.foldcolumn = '1' -- Show fold column.
  vim.o.foldenable = true -- Enable folds.
  vim.o.foldtext = '' -- Remove fold text.
  vim.o.foldlevel = 99 -- Set fold level to highest value.

  -- Custom status column: git/marks, diagnostics/folds, line numbers.
  vim.opt.statuscolumn = "%{%v:lua.require'slivers.statuscolumn'.render()%}"

  vim.opt.statusline = "%{%v:lua.require'slivers.statusline'.render()%}"
end

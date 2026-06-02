vim.keymap.set('n', '<left>', '<nop>')
vim.keymap.set('n', '<down>', '<nop>')
vim.keymap.set('n', '<up>', '<nop>')
vim.keymap.set('n', '<right>', '<nop>')

-- Better up/down
vim.keymap.set('n', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = 'Move cursor down' })
vim.keymap.set('x', 'j', "v:count == 0 ? 'gj' : 'j'", { expr = true, desc = 'Move cursor down' })
vim.keymap.set('n', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = 'Move cursor up' })
vim.keymap.set('x', 'k', "v:count == 0 ? 'gk' : 'k'", { expr = true, desc = 'Move cursor up' })

vim.keymap.set('n', '0', '^', { desc = 'Go to the fist character of the line (aliases 0 to ^)' })
vim.keymap.set('n', '^', '0', { desc = 'Go to the beginning of the line (aliases ^ to 0)' })
vim.keymap.set('v', '0', '^', { desc = 'Go to the fist character of the line (aliases 0 to ^)' })
vim.keymap.set('v', '^', '0', { desc = 'Go to the beginning of the line (aliases ^ to 0)' })

vim.keymap.set('n', '<C-a>', function() vim.cmd 'normal! gg0vG$' end, { desc = 'Visually select all' })

-- Copy entire file
vim.keymap.set('n', '<leader>y', 'gg0yG<c-o>', { desc = 'Yank File' })

-- Duplicate line
vim.keymap.set('n', 'yd', '<cmd>norm yy<cr>p', { desc = 'Duplicate line' })

-- Duplicate line and comment the original
vim.keymap.set('n', 'yc', '<cmd>norm yygcc<cr>p', { desc = 'Duplicate line and comment original' })

-- Select recently pasted, yanked or changed text
vim.keymap.set('n', 'gy', '`[v`]', { desc = 'Select recently pasted, yanked or changed text' })

-- Make 'c' key not copy to clipboard when changing a character.
vim.keymap.set('n', 'c', '"_c', { desc = 'Change without yanking' })
vim.keymap.set('n', 'C', '"_C', { desc = 'Change without yanking' })
vim.keymap.set('x', 'c', '"_c', { desc = 'Change without yanking' })
vim.keymap.set('x', 'C', '"_C', { desc = 'Change without yanking' })

-- Make 'x' key not copy to clipboard when deleting a character.
vim.keymap.set(
  'n',
  'x',
  -- Also let's allow 'x' key to delete blank lines in normal mode.
  function()
    if vim.fn.col '.' == 1 then
      local line = vim.fn.getline '.'
      if line:match '^%s*$' then
        vim.api.nvim_feedkeys('"_dd', 'n', false)
        vim.api.nvim_feedkeys('$', 'n', false)
      else
        vim.api.nvim_feedkeys('"_x', 'n', false)
      end
    else
      vim.api.nvim_feedkeys('"_x', 'n', false)
    end
  end,
  { desc = 'Delete character without yanking it' }
)

-- Delete all characters in line
vim.keymap.set('x', 'x', '"_x', { desc = 'Delete all characters in line' })

-- Same for shifted X
vim.keymap.set(
  'n',
  'X',
  -- Also let's allow 'x' key to delete blank lines in normal mode.
  function()
    if vim.fn.col '.' == 1 then
      local line = vim.fn.getline '.'
      if line:match '^%s*$' then
        vim.api.nvim_feedkeys('"_dd', 'n', false)
        vim.api.nvim_feedkeys('$', 'n', false)
      else
        vim.api.nvim_feedkeys('"_X', 'n', false)
      end
    else
      vim.api.nvim_feedkeys('"_X', 'n', false)
    end
  end,
  { desc = 'Delete before character without yanking it' }
)

-- Delete all characters in line
vim.keymap.set('x', 'X', '"_X', { desc = 'Delete all characters in line' })

-- Override nvim default behavior so it doesn't auto-yank when pasting on visual mode.
vim.keymap.set('x', 'p', 'P', { desc = "Paste content you've previourly yanked" })
vim.keymap.set('x', 'P', 'p', { desc = 'Yank what you are going to override, then paste' })
vim.keymap.set('n', '<leader>cr', function() vim.lsp.buf.rename() end)

-- Improved tabulation
vim.keymap.set('x', '<S-Tab>', '<gv', { desc = 'unindent line' })
vim.keymap.set('x', '<Tab>', '>gv', { desc = 'indent line' })
vim.keymap.set('x', '<', '<gv', { desc = 'unindent line' })
vim.keymap.set('x', '>', '>gv', { desc = 'indent line' })

if not vim.g.vscode then
  vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')

  vim.keymap.set('n', '<leader>xq', vim.diagnostic.setloclist, { desc = 'Open diagnostic [Q]uickfix list' })

  vim.keymap.set('n', '<leader>wq', '<cmd>q<CR>', { desc = 'Quit Buffer' })
  vim.keymap.set('n', '<leader>s', '<cmd>w<CR>', { desc = 'Save Buffer' })
  vim.keymap.set('n', '<leader>x', '<cmd>x<CR>', { desc = 'Save and Quit Buffer' })
  vim.keymap.set('n', '<leader>wr', '<cmd>restart<CR>', { desc = 'Restart Neovim' })

  -- Page jumping centers cursor
  vim.keymap.set('n', '<C-d>', '<C-d>zz', { desc = 'Scrolls down the page and center the cursor' })
  vim.keymap.set('n', '<C-u>', '<C-u>zz', { desc = 'Scrolls up the page and center the cursor' })

  vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
  vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
  vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
  vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })
else
  require 'slivers.keymaps.vscode'
end

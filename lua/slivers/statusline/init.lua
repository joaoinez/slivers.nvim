local hl = require 'slivers.statusline.highlights'
local components = require 'slivers.statusline.components'

-- Compile and apply our custom highlights
hl.set_groups()

-- Re-compile statusline colours when the colorscheme changes
vim.api.nvim_create_autocmd('ColorScheme', {
  group = vim.api.nvim_create_augroup('my_statusline', {}),
  desc = 'Re-apply statusline highlights on colorscheme change',
  callback = hl.set_groups,
})

vim.api.nvim_create_autocmd('User', {
  pattern = 'GitSignsUpdate',
  group = vim.api.nvim_create_augroup('statusline_git', {}),
  command = 'redrawstatus',
})

return {
  render = function()
    local active_win = vim.fn.win_getid()
    local status_win = tonumber(vim.g.actual_curwin)

    if status_win ~= active_win then
      return table.concat {
        components.mode(false),
        '  ',
        components.file(),
        ' ',
        components.modified(),
        '%=',
        components.scrollbar(),
      }
    end

    return table.concat {
      components.mode(),
      '  ',
      components.file(),
      ' ',
      components.modified(),
      '  ',
      components.diagnostics(),
      '%=',
      components.git_changes(),
      ' ',
      components.git_branch(),
      components.scrollbar(),
    }
  end,
}

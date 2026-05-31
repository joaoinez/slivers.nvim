local M = {}

M.diagnostics = {
  error = '',
  warn = '',
  info = '',
  hint = '',
  virtual = '●',
  down = '󱞣',
}

M.git = {
  sync = {
    ahead = '',
    behind = '',
    both = '',
    synced = '',
  },
  signs = {
    add = { text = '▎' },
    change = { text = '▎' },
    delete = { text = '' },
    topdelete = { text = '' },
    changedelete = { text = '▎' },
    untracked = { text = '▎' },
  },
  staged = {
    add = { text = '▎' },
    change = { text = '▎' },
    delete = { text = '' },
    topdelete = { text = '' },
    changedelete = { text = '▎' },
    untracked = { text = '▎' },
  },
}

return M

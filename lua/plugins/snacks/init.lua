return {
  'folke/snacks.nvim',
  cond = not vim.g.vscode,
  priority = 1000,
  lazy = false,
  keys = require 'plugins.snacks.keymaps',
  ---@type snacks.Config
  opts = {
    dashboard = { enabled = true },
    picker = { enabled = true },
  },
}

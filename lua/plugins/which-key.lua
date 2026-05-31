---@type LazySpec
return {
  'folke/which-key.nvim',
  cond = not vim.g.vscode,
  event = 'VeryLazy',
  keys = {
    {
      '<leader>?',
      function() require('which-key').show { global = false } end,
      desc = 'Local Keymaps',
    },
  },
  opts = {
    preset = 'helix',
    delay = 0,
    spec = {},
  },
}

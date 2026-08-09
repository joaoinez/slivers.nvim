return {
  'nvim-mini/mini.ai',
  cond = not vim.g.vscode,
  version = false,
  opts = function()
    return {
      mappings = {
        around_next = 'aa',
        inside_next = 'ii',
      },
      n_lines = 500,
    }
  end,
}

vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = '',
      [vim.diagnostic.severity.WARN] = '',
      [vim.diagnostic.severity.HINT] = '',
      [vim.diagnostic.severity.INFO] = '',
    },
  },
  virtual_lines = {
    current_line = true,
  },
  -- jump = {
  --   on_jump = function(_, bufnr)
  --     vim.diagnostic.open_float {
  --       bufnr = bufnr,
  --       scope = 'cursor',
  --       focus = false,
  --     }
  --   end,
  -- },
}

---@type LazySpec
return {
  'wakatime/vim-wakatime',
  enabled = true,
  cond = not vim.g.vscode,
  lazy = false,
  opts = { status_bar_enabled = false },
}

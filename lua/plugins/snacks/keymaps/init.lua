local M = {}

vim.list_extend(M, require 'plugins.snacks.keymaps.files')
vim.list_extend(M, require 'plugins.snacks.keymaps.git')

return M

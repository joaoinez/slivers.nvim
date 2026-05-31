vim.loader.enable()

local utils = require 'slivers.utils'

local path = vim.fn.stdpath 'config' .. '/.slivers.json'
if utils.file_exists(path) then
  local config = vim.json.decode(utils.read_file(path))

  for global, value in pairs(config) do
    vim.g[global] = value
  end
else
  local default_config = {
    minimal = true,
  }

  utils.write_file(path, vim.json.encode(default_config))
  vim.system({ 'npx', 'prettier', '--write', path }, nil, function() end)

  for global, value in pairs(default_config) do
    vim.g[global] = value
  end
end

require 'slivers.options'
require 'slivers.keymaps'
require 'slivers.autocmds'

if not vim.g.vscode and not vim.g.minimal then require 'slivers.pack' end

if not vim.g.minimal then require 'slivers.lazy' end

if not vim.g.vscode then
  require 'slivers.diagnostics'
  if not vim.g.minimal then require 'slivers.lsp' end
end

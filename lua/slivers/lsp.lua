local servers = {
  'stylua',
  'lua-language-server',
}

local installed_package_names = require('mason-registry').get_installed_package_names()
for _, v in ipairs(servers) do
  if not vim.tbl_contains(installed_package_names, v) then vim.cmd(':MasonInstall ' .. v) end
end

local installed_packages = require('mason-registry').get_installed_packages()
local installed_lsp_names = vim.iter(installed_packages):fold({}, function(acc, pack)
  table.insert(acc, pack.spec.neovim and pack.spec.neovim.lspconfig)
  return acc
end)

vim.lsp.enable(installed_lsp_names)

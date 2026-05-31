local hl = require 'slivers.statusline.highlights'

local M = {}

return setmetatable(M, {
  __call = function()
    if vim.bo.modified then return hl.str('Normal', '') end
    return ' '
  end,
})

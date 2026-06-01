local hl = require 'slivers.statusline.highlights'
local icons = require('slivers.icons').git

local M = {}

return setmetatable(M, {
  __call = function()
    if vim.g.minimal then return '' end
    local n_hunks = #(require('gitsigns').get_hunks(0) or {})

    local component = ''

    if n_hunks > 0 then
      local s = n_hunks == 1 and '' or 's'
      component = component .. hl.str('StatusLineDimItalic', string.format(' (%d hunk%s)', n_hunks, s))
    end

    return component
  end,
})

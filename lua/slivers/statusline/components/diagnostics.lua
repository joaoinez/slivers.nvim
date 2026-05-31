local hl = require 'slivers.statusline.highlights'
local icons = require('slivers.icons').diagnostics

local M = {}

return setmetatable(M, {
  __call = function()
    local count = vim.diagnostic.count(0)
    local err = count[vim.diagnostic.severity.ERROR] or 0
    local warn = count[vim.diagnostic.severity.WARN] or 0
    local hint = count[vim.diagnostic.severity.HINT] or 0
    if err + warn + hint == 0 then return '' end

    return table.concat {
      err > 0 and string.format('% s %s  ', hl.str('DiagnosticError', icons.error), hl.str('DiagnosticError', err)) or '',
      warn > 0 and string.format('% s %s  ', hl.str('DiagnosticWarn', icons.warn), hl.str('DiagnosticWarn', warn)) or '',
      hint > 0 and string.format('% s %s  ', hl.str('DiagnosticHint', icons.hint), hl.str('DiagnosticHint', hint)) or '',
    }
  end,
})

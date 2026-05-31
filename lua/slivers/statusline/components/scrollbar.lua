local hl = require 'slivers.statusline.highlights'

local M = {}

local SBAR = { '▔', '🮂', '🬂', '🮃', '▀', '▄', '▃', '🬭', '▂', '▁' }

return setmetatable(M, {
  __call = function()
    local cur = vim.api.nvim_win_get_cursor(0)[1]
    local total = vim.api.nvim_buf_line_count(0)
    local idx = math.floor((cur - 1) / total * #SBAR) + 1

    return hl.str('StatusLineScrollPosition', SBAR[idx]:rep(2))
  end,
})

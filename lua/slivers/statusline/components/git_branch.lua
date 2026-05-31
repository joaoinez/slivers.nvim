local hl = require 'slivers.statusline.highlights'
local icons = require('slivers.icons').git

local M = {}

return setmetatable(M, {
  __call = function()
    local branch_name = vim.fn.system('git branch --show-current'):gsub('%s+', '')
    if branch_name == '' then return '' end

    return hl.str('StatusLineModeNormal', ' ' .. ' ' .. branch_name .. ' ')
  end,
})

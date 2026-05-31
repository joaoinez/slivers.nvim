local hl = require 'slivers.statusline.highlights'

local M = {}

return setmetatable(M, {
  __call = function()
    local file_name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ':t')
    file_name = file_name == '' and '[No Name]' or file_name

    if vim.g.minimal then return hl.str('Normal', file_name) end

    local icons = require 'nvim-web-devicons'
    local buf_path = vim.api.nvim_buf_get_name(0)
    local buf_ext = vim.fn.fnamemodify(buf_path, ':e')
    local icon, color = icons.get_icon_color(file_name, buf_ext)

    if color then vim.api.nvim_set_hl(0, 'StatusLineFileIcon', { fg = color }) end

    return hl.str('StatusLineFileIcon', icon or '') .. ' ' .. hl.str('Normal', file_name)
  end,
})

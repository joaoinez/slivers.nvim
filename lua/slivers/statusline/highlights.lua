local M = {}

function M.get(group)
  return vim.api.nvim_get_hl(0, {
    name = group,
    link = false,
    create = false,
  })
end

function M.set_groups()
  local base = M.get 'StatusLine'

  for group, opts in pairs {
    ModeNormal = { fg = base.bg, bg = M.get('Function').fg },
    ModePending = { fg = base.bg, bg = M.get('Comment').fg },
    ModeVisual = { fg = base.bg, bg = M.get('SpecialKey').fg },
    ModeInsert = { fg = base.bg, bg = M.get('DiffAdded').fg },
    ModeCommand = { fg = base.bg, bg = M.get('Number').fg },
    ModeReplace = { fg = base.bg, bg = M.get('Constant').fg },
    Bold = { fg = base.fg, bg = base.bg, bold = true },
    Dim = { fg = M.get('LineNr').fg, bg = base.bg },
    ScrollPosition = { fg = M.get('Substitute').bg, bg = M.get('SpecialKey').fg },
  } do
    group = 'StatusLine' .. group

    vim.api.nvim_set_hl(0, group, opts)

    opts.fg, opts.bg = opts.bg, opts.fg
    vim.api.nvim_set_hl(0, group .. 'Inverted', opts)
  end
end

function M.str(hl, str) return '%#' .. hl .. '#' .. str .. '%*' end

return M

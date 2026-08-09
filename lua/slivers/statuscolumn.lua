local M = {}

-- Diagnostic sign highlight groups ordered by severity (most severe first).
local diag_rank = {
  DiagnosticSignError = 1,
  DiagnosticSignWarn = 2,
  DiagnosticSignWarning = 2, -- legacy name
  DiagnosticSignInfo = 3,
  DiagnosticSignHint = 4,
}

-- Pad sign text to 2 cells, matching the width of the built-in sign column.
---@param text? string
---@return string
local function pad(text)
  text = text or ''
  return text .. string.rep(' ', math.max(0, 2 - vim.api.nvim_strwidth(text)))
end

-- Wrap text in a highlight group, then reset to the default highlight.
---@param text? string
---@param hl? string
---@return string
local function sign_segment(text, hl)
  if not text then return pad() end
  return '%#' .. hl .. '#' .. pad(text) .. '%*'
end

-- Get the git and diagnostic sign shown on a buffer line.
-- Both gitsigns.nvim and vim.diagnostic place signs as extmarks,
-- so they can be told apart by their highlight group.
---@param buf integer
---@param lnum integer 1-based line number
---@return string? git_text, string? git_hl, string? diag_text, string? diag_hl
function M.get_signs(buf, lnum)
  local git_text, git_hl, diag_text, diag_hl
  local best_diag_rank = math.huge

  local marks = vim.api.nvim_buf_get_extmarks(buf, -1, { lnum - 1, 0 }, { lnum - 1, -1 }, { type = 'sign', details = true })

  for _, mark in ipairs(marks) do
    local details = mark[4]
    if details == nil then goto continue end

    local hl = details.sign_hl_group
    if hl == nil then goto continue end

    if not git_text and hl:find '^GitSigns' then
      git_text, git_hl = details.sign_text, hl
    elseif hl:find '^DiagnosticSign' then
      local rank = diag_rank[hl] or 5
      if rank < best_diag_rank then -- Show the most severe diagnostic
        best_diag_rank = rank
        diag_text, diag_hl = details.sign_text, hl
      end
    end

    ::continue::
  end

  return git_text, git_hl, diag_text, diag_hl
end

-- Get the first mark (a-z or A-Z) placed on a buffer line.
---@param buf integer
---@param lnum integer 1-based line number
---@return string? mark_letter
function M.get_mark(buf, lnum)
  for _, m in ipairs(vim.fn.getmarklist(buf)) do -- buffer-local marks a-z
    if m.pos[2] == lnum and m.mark:find "^'%l" then return m.mark:sub(2) end
  end

  local bufname = vim.api.nvim_buf_get_name(buf)
  if bufname == '' then return end
  bufname = vim.fn.fnamemodify(bufname, ':p') -- marks may store the path with '~'

  for _, m in ipairs(vim.fn.getmarklist()) do -- global file marks A-Z
    if m.pos[2] == lnum and m.mark:find "^'%u" and m.file and vim.fn.fnamemodify(m.file, ':p') == bufname then return m.mark:sub(2) end
  end
end

---@return string
function M.render()
  local win = tonumber(vim.g.statusline_winid) or vim.api.nvim_get_current_win()
  local buf = vim.api.nvim_win_get_buf(win)

  local git_text, git_hl, diag_text, diag_hl, mark_text
  if vim.v.virtnum == 0 then
    git_text, git_hl, diag_text, diag_hl = M.get_signs(buf, vim.v.lnum)
    mark_text = M.get_mark(buf, vim.v.lnum)
  end

  -- Git / marks: marks take priority, but are colored like the git sign
  local left = mark_text and sign_segment(mark_text, git_hl or 'Special') or sign_segment(git_text, git_hl)

  -- Diagnostics / folds: diagnostics take priority (same 2-cell width)
  local middle = diag_text and sign_segment(diag_text, diag_hl) or '%C '

  return table.concat {
    left,
    middle,
    '%=%l ', -- line numbers (right aligned, respects 'number'/'relativenumber')
  }
end

return M

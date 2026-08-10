local vscode = require 'vscode'
vim.notify = vscode.notify

vim.keymap.set('n', '<leader>s', function() vscode.action 'workbench.action.files.save' end, { desc = 'Save Buffer' })
vim.keymap.set('n', '<leader>ff', function() vscode.action 'workbench.action.quickOpen' end, { desc = 'Find File' })
vim.keymap.set('n', '<leader>fe', function() vscode.action 'workbench.view.explorer' end, { desc = 'Open File Explorer' })
vim.keymap.set('n', '<leader>fg', function() vscode.action 'workbench.view.search' end, { desc = 'Search in Project' })
vim.keymap.set('n', '<leader>ft', function() vscode.action 'workbench.action.toggleSidebarVisibility' end, { desc = 'Toggle Sidebar' })
vim.keymap.set('n', '<leader><tab>', function() vscode.action 'workbench.action.quickOpenPreviousRecentlyUsedEditor' end, { desc = 'Toggle File Explorer' })
vim.keymap.set('n', '<leader><space>', function() vscode.action 'workbench.action.quickOpenPreviousRecentlyUsedEditor' end, { desc = 'Toggle File Explorer' })

vim.keymap.set({ 'n', 'x' }, '<leader>/', function() vscode.action 'editor.action.commentLine' end, { desc = 'Toggle comment line' })
vim.keymap.set('n', '<leader>|', function() vscode.action 'workbench.action.splitEditorRight' end, { desc = 'Split Window Vertically' })
vim.keymap.set('n', '<leader>\\', function() vscode.action 'workbench.action.splitEditorDown' end, { desc = 'Split Window Horizontally' })

vim.keymap.set('n', '<leader>wo', function() vscode.action 'workbench.action.closeEditorsInOtherGroups' end, { desc = 'Close Other Splits' })
vim.keymap.set('n', '<leader>wq', function() vscode.action 'workbench.action.closeEditorsInGroup' end, { desc = 'Close Buffer' })

vim.keymap.set('n', ']c', function() vscode.action 'workbench.action.editor.nextChange' end, { desc = 'Next git change' })
vim.keymap.set('n', '[c', function() vscode.action 'workbench.action.editor.previousChange' end, { desc = 'Previous git change' })

vim.keymap.set('n', '<leader>gg', function() vscode.action 'workbench.view.scm' end, { desc = 'Open Git Sidebar' })
vim.keymap.set('n', '<leader>ga', function() vscode.action 'git.stage' end, { desc = 'Stage current hunk' })
vim.keymap.set('n', '<leader>gu', function() vscode.action 'git.unstage' end, { desc = 'Unstage current hunk' })

vim.keymap.set('n', '<leader>gs', function()
  local root = vim.fn.system('git rev-parse --show-toplevel 2>/dev/null'):gsub('%s+$', '')
  if root == '' then
    vim.notify('Not a git repository', vim.log.levels.ERROR)
    return
  end

  local output = vim.fn.system('git -C ' .. vim.fn.shellescape(root) .. ' status --porcelain')
  if output == '' then
    vim.notify('Working tree clean', vim.log.levels.INFO)
    return
  end

  local items = {}
  for line in output:gmatch '[^\n]+' do
    local status = line:sub(1, 2)
    local file = line:sub(4)
    table.insert(items, { file = file, label = status .. '  ' .. file })
  end

  vim.ui.select(items, {
    prompt = 'Git Changed Files',
    format_item = function(item) return item.label end,
  }, function(choice)
    if choice then vim.cmd('edit ' .. vim.fn.fnameescape(choice.file)) end
  end)
end, { desc = 'Git Status - Changed Files' })

vim.keymap.set('n', '<leader>aa', function() vscode.action 'workbench.action.chat.toggle' end, { desc = 'Toggle Chat Sidebar' })

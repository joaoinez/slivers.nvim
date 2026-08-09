vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking (copying) text',
  group = vim.api.nvim_create_augroup('slivers-highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

if not vim.g.vscode then
  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('slivers-lsp-attach', { clear = true }),
    callback = function(event)
      vim.keymap.set('n', 'grn', vim.lsp.buf.rename, { buffer = event.buf, desc = 'Rename' })
      vim.keymap.set('n', '<leader>cr', vim.lsp.buf.rename, { buffer = event.buf, desc = 'Rename' })

      vim.keymap.set(
        'n',
        'gd',
        function() Snacks.picker.lsp_definitions { layout = { preset = 'dropdown' } } end,
        { buffer = event.buf, desc = 'Goto Definition (snacks)' }
      )
      vim.keymap.set('n', 'gs', function()
        vim.cmd 'split'

        Snacks.picker.lsp_definitions { layout = { preset = 'dropdown' } }
      end, { buffer = event.buf, desc = 'Goto Definition (split)' })
      vim.keymap.set('n', 'gv', function()
        vim.cmd 'vsplit'

        Snacks.picker.lsp_definitions { layout = { preset = 'dropdown' } }
      end, { buffer = event.buf, desc = 'Goto Definition (vsplit)' })
      vim.keymap.set(
        'n',
        'gr',
        function() Snacks.picker.lsp_references { layout = { preset = 'dropdown' } } end,
        { buffer = event.buf, desc = 'Goto References (snacks)', nowait = true }
      )
      vim.keymap.set(
        'n',
        'gI',
        function() Snacks.picker.lsp_implementations { layout = { preset = 'dropdown' } } end,
        { buffer = event.buf, desc = 'Goto Implementation (snacks)' }
      )
      vim.keymap.set(
        'n',
        'gt',
        function() Snacks.picker.lsp_type_definitions { layout = { preset = 'dropdown' } } end,
        { buffer = event.buf, desc = 'Goto Type Definition (snacks)' }
      )
      vim.keymap.set('n', 'grD', vim.lsp.buf.declaration, { buffer = event.buf, desc = 'Goto Declaration' })
      vim.keymap.set('n', 'gD', vim.lsp.buf.declaration, { buffer = event.buf, desc = 'Goto Declaration' })
      vim.keymap.set('n', 'gK', function() return vim.lsp.buf.signature_help() end, { buffer = event.buf, desc = 'Signature Help' })
      vim.keymap.set('i', '<C-k>', function() return vim.lsp.buf.signature_help() end, { buffer = event.buf, desc = 'Signature Help' })
      vim.keymap.set({ 'n', 'x' }, 'gra', vim.lsp.buf.code_action, { buffer = event.buf, desc = 'Code Action' })
      vim.keymap.set({ 'n', 'x' }, '<leader>ca', vim.lsp.buf.code_action, { buffer = event.buf, desc = 'Code Action' })
      vim.keymap.set('x', '<leader>cl', vim.lsp.codelens.run, { buffer = event.buf, desc = 'Code Lens' })

      -- The following two autocommands are used to highlight references of the
      -- word under your cursor when your cursor rests there for a little while.
      --    See `:help CursorHold` for information about when this is executed
      --
      -- When you move your cursor, the highlights will be cleared (the second autocommand).
      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/documentHighlight', event.buf) then
        local highlight_augroup = vim.api.nvim_create_augroup('slivers-lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.document_highlight,
        })

        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, {
          buffer = event.buf,
          group = highlight_augroup,
          callback = vim.lsp.buf.clear_references,
        })

        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('slivers-lsp-detach', { clear = true }),
          callback = function(event2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'slivers-lsp-highlight', buffer = event2.buf }
          end,
        })
      end

      -- The following code creates a keymap to toggle inlay hints in your
      -- code, if the language server you are using supports them
      --
      -- This may be unwanted, since they displace some of your code
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        vim.keymap.set(
          'n',
          '<leader>th',
          function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end,
          { desc = '[T]oggle Inlay [H]ints' }
        )
      end
    end,
  })
end

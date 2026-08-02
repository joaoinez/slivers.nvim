return {
  'nvim-treesitter/nvim-treesitter',
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
  },
  lazy = false,
  build = ':TSUpdate',
  config = function()
    require('nvim-treesitter').install(require 'lua.slivers.highlighters')

    vim.api.nvim_create_autocmd('FileType', {
      callback = function(ev)
        local bufnr = ev.buf
        if vim.b[bufnr].large_buf then return end

        local ft = vim.bo[bufnr].filetype
        local lang = vim.treesitter.language.get_lang(ft)
        if not lang then return end

        local ok = vim.treesitter.language.add(lang)
        if not ok then return end

        vim.treesitter.start(bufnr)
        vim.bo[bufnr].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.wo[0][0].foldmethod = 'expr'
      end,
    })
  end,
}

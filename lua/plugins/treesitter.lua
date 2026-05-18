---@type LazySpec
return {
  'nvim-treesitter/nvim-treesitter',
  enabled = true,
  dependencies = {
    'nvim-treesitter/nvim-treesitter-textobjects',
    {
      'hiphish/rainbow-delimiters.nvim',
      config = function()
        require('rainbow-delimiters.setup').setup {
          query = {
            javascript = 'rainbow-parens',
            typescript = 'rainbow-parens',
            tsx = 'rainbow-parens',
            lua = 'rainbow-blocks',
          },
        }
      end,
    },
    'andymass/vim-matchup',
    {
      'JoosepAlviste/nvim-ts-context-commentstring',
      opts = {
        enable_autocmd = false,
      },
    },
  },
  build = ':TSUpdate',
  lazy = false,
  cmd = {
    'TSInstall',
    'TSInstallFromGrammar',
    'TSUninstall',
    'TSUpdate',
    'TSLog',
  },
  config = function()
    require('nvim-treesitter').install(LangSliver.get_highlighters())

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

    -- HACK: This is needed for `nvim-html-css` to work with razor files.
    -- I'm not sure if this breaks anything else.
    vim.treesitter.language.register('html', 'razor')
  end,
}

local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    css = { "prettierd" },
    html = { "prettierd" },
    javascript = { "prettierd" },
    javascriptreact = { "prettierd" },
    typescript = { "prettierd" },
    typescriptreact = { "prettierd" },
    json = { "prettierd" },
    yaml = { "prettierd" },
    -- markdown = { "prettier" },
    markdown = { "prettierd", "injected" },
    c = { "clang-format" },
    cpp = { "clang-format" },
    python = { "black" },
    tex = { "tex-fmt" },
    bib = { "bibtex-tidy" },
    go = { "goimports" },
    asm = { "asmfmt" },

    -- Use the "injected" formatter for markdown/quarto
    -- This will find python blocks and use the 'black' config defined above
    quarto = { "injected" },
    toml = { "tombi" },
  },

  format_on_save = {
    -- timeout_ms = 500,
    lsp_fallback = true,
    async = false,
  },

  -- formatters = {
  --   prettier = {
  --     -- This is where you set the 80 char limit
  --     prepend_args = { "--prose-wrap", "always", "--print-width", "80" },
  --   },
  -- },
}

return options

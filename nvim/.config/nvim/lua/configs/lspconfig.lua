require("nvchad.configs.lspconfig").defaults()

-- local servers = { "html", "cssls", "clangd", "ts_ls", "marksman", "emmet_language_server", "texlab", "pyright", "ruff" }
local servers = {
  "html",
  "cssls",
  "clangd",
  "ts_ls",
  "marksman",
  "emmet_language_server",
  "texlab",
  "pyright",
  "gopls",
  "asm_lsp",
  "tombi",
}
vim.lsp.enable(servers)

-- read :h vim.lsp.config for changing options of lsp servers

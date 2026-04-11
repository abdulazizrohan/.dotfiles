return {
  "lervag/vimtex",
  lazy = false,
  init = function()
    vim.g.vimtex_compiler_method = "latexmk"
    vim.g.vimtex_view_method = "zathura"
    vim.g.vimtex_compiler_latexmk = {
      build_dir = "build",
      options = {
        "-lualatex", -- Use LuaLaTeX engine
        "-shell-escape", -- Allow shell escape
        "-verbose",
        "-file-line-error",
        "-synctex=1",
        "-interaction=nonstopmode",
      },
    }

    -- Explicitly set the callback mode
    vim.g.vimtex_compiler_latexmk_engines = {
      _ = "-lualatex",
      lualatex = "-lualatex",
      pdflatex = "-pdf",
    }
  end,
}

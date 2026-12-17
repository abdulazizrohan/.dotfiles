return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "quarto" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      -- render_modes = { "n", "c", "t" },
      render_modes = false,
      code = {
        width = "block",
        min_width = 45,
        left_pad = 2,
        language_pad = 2,
        border = "thick",
      },
      pipe_table = { preset = "round" },
    },
    config = function()
      vim.keymap.set("n", "<leader>mdt", function()
        require("render-markdown").toggle()
      end, { desc = "Toggle markdown rendering" })

      vim.keymap.set("n", "<leader>mdp", function()
        require("render-markdown").preview()
      end, { desc = "Live preview markdown in a split window" })

      require("render-markdown").setup {
        completions = { lsp = { enabled = true } },
      }

      require("render-markdown").disable()
    end,
  },
}

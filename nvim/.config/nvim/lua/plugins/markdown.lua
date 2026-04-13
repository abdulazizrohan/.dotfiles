return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    ft = { "markdown", "quarto" },
    dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-tree/nvim-web-devicons" },
    ---@module 'render-markdown'
    ---@type render.md.UserConfig
    opts = {
      render_modes = { "n", "c", "t" },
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
      vim.keymap.set("n", "<leader>mrp", function()
        require("render-markdown").preview()
      end, { desc = "Live preview markdown in a split window" })

      require("render-markdown").setup {
        completions = { lsp = { enabled = true } },
      }
    end,
  },

  {
    "brianhuster/live-preview.nvim",
    lazy = false,
    dependencies = {
      "nvim-telescope/telescope.nvim",
    },
  },
}

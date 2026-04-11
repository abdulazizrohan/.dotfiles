return {
  {
    "olrtg/nvim-emmet",
    lazy = false,
    config = function()
      -- vim.keymap.set({ "n", "v" }, "<A-w>", require("nvim-emmet").wrap_with_abbreviation)
      vim.keymap.set(
        { "n", "v" },
        "<leader>we",
        require("nvim-emmet").wrap_with_abbreviation,
        { desc = "wrap with abbreviation" }
      )
    end,
  },

  {
    "mattn/emmet-vim",
    lazy = false,
    config = function()
      -- emmet keymaps
      vim.keymap.set("v", "<A-m>", ':call emmet#expandAbbr(2,"")<cr>')
      vim.keymap.set("i", "<A-m>", '<c-r>=emmet#expandAbbr(0,"")<cr>')
    end,
  },
}

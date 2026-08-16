return {
  "xeluxee/competitest.nvim",
  dependencies = "muniftanjim/nui.nvim",
  event = "VeryLazy",
  keys = {
    { "<localleader>cp", "<cmd>CompetiTest receive problem<cr>", desc = "CompetiTest: Receive Problem" },
    { "<localleader>cr", "<cmd>CompetiTest run<cr>", desc = "CompetiTest: Run Test Cases" },
    { "<localleader>cn", "<cmd>CompetiTest run_no_compile<cr>", desc = "CompetiTest: Run (No Compile)" },
  },
  config = function()
    require("competitest").setup()
  end,
}

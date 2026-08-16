return {
  -- "barrett-ruth/live-server.nvim",
  "https://git.barrettruth.com/barrettruth/live-server.nvim",
  dependencies = "lukahartwig/pnpm.nvim",
  build = "pnpm add -g live-server",
  cmd = { "LiveServerStart", "LiveServerStop" },
  lazy = false,
  -- config = true
  config = function()
    require "live-server"
    vim.keymap.set("n", "<leader>ls", "<Plug>(live-server-start)", { desc = "Live server start" })
    vim.keymap.set("n", "<leader>lx", "<Plug>(live-server-stop)", { desc = "Live server stop" })
    vim.keymap.set("n", "<leader>lt", "<Plug>(live-server-toggle)", { desc = "Live server toggle" })
  end,
}

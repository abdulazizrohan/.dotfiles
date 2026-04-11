return {
  "barrett-ruth/live-server.nvim",
  dependencies = "lukahartwig/pnpm.nvim",
  build = "pnpm add -g live-server",
  cmd = { "LiveServerStart", "LiveServerStop" },
  lazy = false,
  -- config = true
  config = function()
    require "live-server"
  end,
}

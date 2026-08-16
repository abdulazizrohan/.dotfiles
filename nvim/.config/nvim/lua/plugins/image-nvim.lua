return {
  -- see the image.nvim readme for more information about configuring this plugin
  "3rd/image.nvim",
  lazy = false,
  opts = {
    backend = "kitty", -- whatever backend you would like to use
    processor = "magick_cli",
    max_width = 100,
    max_height = 12,
    max_height_window_percentage = math.huge,
    max_width_window_percentage = math.huge,
    window_overlap_clear_enabled = true, -- toggles images when windows are overlapped
    window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    integrations = {
      markdown = {
        only_render_image_at_cursor = true, -- defaults to false
        only_render_image_at_cursor_mode = "inline", -- "popup" or "inline", defaults to "popup"
      },
      html = {
        enabled = false, -- Disable inline images in HTML files
      },
    },
  },
}

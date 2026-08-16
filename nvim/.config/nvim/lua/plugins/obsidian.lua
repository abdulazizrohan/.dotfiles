return {
  "obsidian-nvim/obsidian.nvim",
  version = "*", -- use latest release, remove to use latest commit
  lazy = true,
  -- ft = "markdown",
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  event = {
    -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
    -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
    -- refer to `:h file-pattern` for more examples
    "BufReadPre " .. "/home/abdulazizrohan/Projects/Notes/*.md",
    "BufNewFile " .. "/home/abdulazizrohan/Projects/Notes/*.md",
  },
  dependencies = {
    -- Required.
    "nvim-lua/plenary.nvim",

    -- see below for full list of optional dependencies 👇
  },
  opts = {
    legacy_commands = false, -- this will be removed in 4.0.0
    workspaces = {
      {
        name = "Notes",
        path = "~/Projects/Notes/",
      },
    },
    ui = { enable = false },
    templates = { folder = "5. Templates" },
    attachments = {
      img_folder = "6. Attachments",

      -- Optional, customize the default name or prefix when pasting images via `:ObsidianPasteImg`.
      ---@return string
      img_name_func = function()
        -- Prefix image names with timestamp.
        -- return string.format("Pasted image %s", os.time())
        return string.format("Pasted image %s", os.date "%Y%m%d%H%M%S")
      end,

      -- A function that determines the text to insert in the note when pasting an image.
      -- It takes two arguments, the `obsidian.Client` and an `obsidian.Path` to the image file.
      -- This is the default implementation.
      ---@param client obsidian.Client
      ---@param path obsidian.Path the absolute path to the image file
      ---@return string

      -- img_text_func = function(client, path)
      --   path = client:vault_relative_path(path) or path
      --   return string.format("![%s](%s)", path.name, path)
      -- end,
    },
  },
}

require "nvchad.mappings"

local map = vim.keymap.set

-- add yours here

-- spellchecking
map("n", "<leader>cs", function()
  vim.o.spell = not vim.o.spell
  print("Spell check: " .. (vim.o.spell and "On" or "Off"))
end, { desc = "Toggle spell check" })

-- create and switch tabs
map({ "n", "i" }, "<A-t>c", "<cmd>tabnew<cr>", { desc = "Create new tab" })
map({ "n", "i" }, "<A-t>n", "<cmd>tabnext<cr>", { desc = "Go to next tab" })
map({ "n", "i" }, "<A-t>p", "<cmd>tabprevious<cr>", { desc = "Go to previous tab" })
map({ "n", "i" }, "<A-t>x", "<cmd>tabclose<cr>", { desc = "Close current tab" })

-- telescope
map("n", "<leader>fn", function()
  require("telescope.builtin").find_files {
    cwd = vim.fn.stdpath "config",
  }
end, { desc = "telescope find in neovim config" })

map("n", "<leader>gm", function()
  require("telescope.builtin").git_commits()
end, { desc = "telescope git commits" })

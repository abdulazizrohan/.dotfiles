require "nvchad.mappings"

-- add yours here

local map = vim.keymap.set

-- map("n", ";", ":", { desc = "CMD enter command mode" })
-- map("i", "jk", "<ESC>")

-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- live-server.nvim
map("n", "<leader>ls", "<Plug>(live-server-start)")
map("n", "<leader>lx", "<Plug>(live-server-stop)")
map("n", "<leader>lt", "<Plug>(live-server-toggle)")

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

-- oil.nvim
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- telescope
map("n", "<leader>fn", function()
  require("telescope.builtin").find_files {
    cwd = vim.fn.stdpath "config",
  }
end, { desc = "telescope find in neovim config" })

map("n", "<leader>gm", function()
  require("telescope.builtin").git_commits()
end, { desc = "telescope git commits" })

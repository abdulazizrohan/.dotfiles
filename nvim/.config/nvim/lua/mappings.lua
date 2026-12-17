require "nvchad.mappings"

local map = vim.keymap.set

-- add yours here

-- spellchecking
map("n", "<leader>cs", function()
  vim.o.spell = not vim.o.spell
  print("Spell check: " .. (vim.o.spell and "On" or "Off"))
end, { desc = "Toggle spell check" })

-- title caps
map("n", "<leader>cp", "<cmd>s/\\v<(.)(\\w*)/\\u\\1\\L\\2/g<CR>", { desc = "Make title capitalization" })
-- Visual mode: title-case selected lines
map("x", "<leader>cp", ":s/\\v<(.)(\\w*)/\\u\\1\\L\\2/g<CR>", {
  desc = "Make title capitalization (selection)",
})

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

-- up and down half pages
map("n", "<C-d>", "<C-d>zz", { desc = "Go down half page" })
map("n", "<C-u>", "<C-u>zz", { desc = "Go up half page" })

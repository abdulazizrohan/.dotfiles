require "nvchad.autocmds"

-- vim.api.nvim_create_autocmd({ "BufWritePost", "BufEnter", "InsertLeave" }, {
--   callback = function()
--     -- try_lint without arguments runs the linters defined in `linters_by_ft`
--     -- for the current filetype
--     require("configs.lint").try_lint()
--
--     -- You can call `try_lint` with a linter name or a list of names to always
--     -- run specific linters, independent of the `linters_by_ft` configuration
--     -- require("lint").try_lint "cspell"
--   end,
-- })

vim.api.nvim_create_autocmd("FileType", {
  pattern = "tex",
  callback = function(args)
    vim.schedule(function()
      if not vim.api.nvim_buf_is_valid(args.buf) then
        return
      end
      pcall(vim.treesitter.stop, args.buf)
      vim.bo[args.buf].syntax = "ON"
    end)
  end,
})

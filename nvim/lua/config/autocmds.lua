-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- Auto-reload buffers when files change externally
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold" }, {
  callback = function()
    if vim.fn.mode() ~= "c" then
      vim.cmd("checktime")
    end
  end,
})

-- Refresh copilot when file changes externally
vim.api.nvim_create_autocmd({ "FocusGained", "BufReadPost" }, {
  callback = function()
    pcall(function()
      vim.cmd("Copilot enable")
    end)
  end,
})

-- Ensure Elixir file type detection persists across buffer changes
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile", "FileChangedShellPost" }, {
  pattern = { "*.ex", "*.exs", "*.eex", "*.heex", "*.leex" },
  callback = function()
    vim.bo.filetype = "elixir"
    -- Force vim-test to re-detect the test framework
    vim.g["test#last_position"] = vim.g["test#last_position"]
  end,
})

-- Preserve vim-test context for Elixir files
vim.api.nvim_create_autocmd({ "FileType" }, {
  pattern = "elixir",
  callback = function()
    -- Ensure exunit runner is set for elixir files
    vim.b["test#elixir#runner"] = "exunit"
  end,
})

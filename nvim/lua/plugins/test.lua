return {
  "vim-test/vim-test",
  event = { "BufReadPre", "BufNewFile", "FileChangedShellPost" },
  ft = { "elixir", "javascript", "typescript", "python", "ruby", "go", "rust" },
  keys = {
    { "<leader>t", desc = "+test" },
    { "<leader>tn", "<cmd>TestNearest<CR>", desc = "Run Nearest" },
    { "<leader>tf", "<cmd>TestFile<CR>", desc = "Run File" },
    { "<leader>ts", "<cmd>TestSuite<CR>", desc = "Run Suite" },
    { "<leader>tl", "<cmd>TestLast<CR>", desc = "Run Last" },
    { "<leader>tv", "<cmd>TestVisit<CR>", desc = "Visit Last Test" },
  },
  config = function()
    vim.g["test#strategy"] = "neovim"
    vim.g["test#elixir#exunit#options"] = "--trace"
    vim.g["test#neovim_sticky#term_position"] = "botright 15" -- Sets the terminal height to 15 lines

    -- Explicitly set elixir runner
    vim.g["test#elixir#runner"] = "exunit"

    -- Preserve position across buffer changes
    vim.g["test#preserve_screen"] = 1

    -- Custom test patterns for elixir
    vim.g["test#elixir#exunit#file_pattern"] = "\\v_test\\.(ex|exs)$"

    -- Ensure the terminal stays open after tests run
    vim.g["test#neovim#term_position"] = "botright"
  end,
}

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- Or for specific filetypes:
vim.api.nvim_create_autocmd("FileType", {
  pattern = "markdown",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.textwidth = 80
    vim.opt_local.linebreak = true
    -- Add more settings for markdown here
  end,
})

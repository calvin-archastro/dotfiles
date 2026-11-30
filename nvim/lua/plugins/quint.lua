return {
  {
    "neovim/nvim-lspconfig",
    init = function()
      vim.filetype.add({
        extension = {
          qnt = "quint",
        },
      })

      -- nvim-lspconfig is normally loaded after the first buffer. Registering
      -- Quint with Neovim up front also attaches the server when Neovim is
      -- launched directly with a .qnt file.
      vim.lsp.config("quint", {
        cmd = { "quint-language-server", "--stdio" },
        filetypes = { "quint" },
        root_markers = { "quint.json", ".git" },
        workspace_required = false,
      })
      vim.lsp.enable("quint")

      vim.api.nvim_create_autocmd("FileType", {
        pattern = "quint",
        callback = function()
          vim.bo.commentstring = "// %s"
          vim.bo.comments = "s1:/*,mb:*,ex:*/,://"
        end,
      })
    end,
    opts = {
      servers = {
        quint = {
          cmd = { "quint-language-server", "--stdio" },
          filetypes = { "quint" },
          root_markers = { "quint.json", ".git" },
          workspace_required = false,
          mason = false,
        },
      },
    },
  },
}

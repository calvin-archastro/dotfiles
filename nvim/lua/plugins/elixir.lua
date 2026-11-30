return {
  -- Use Expert as the Elixir LSP instead of ElixirLS.
  --
  -- nvim-lspconfig ships lsp/expert.lua (cmd + filetypes), so we just enable the
  -- server here. The worktree-wide root_dir override — one Expert instance per
  -- worktree so symbol search spans every project you open — lives in
  -- after/lsp/expert.lua.
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        expert = {},
      },
    },
  },

  -- Treesitter parsers for Elixir
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "elixir", "heex", "eex" },
    },
  },
}

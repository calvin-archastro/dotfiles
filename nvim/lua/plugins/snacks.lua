return -- Snacks: wire picker keys to populate quickfix/loclist (no Alt used)
{
  "folke/snacks.nvim",
  optional = true, -- LazyVim may load this already
  opts = {
    picker = {
      -- Add universal picker keymaps (insert & normal mode)
      win = {
        input = {
          keys = {
            -- Send current selection(s) to Quickfix and keep picker open
            ["<C-q>"] = { "qflist", mode = { "n", "i" } },
            -- Send to Location list
            ["<C-l>"] = { "loclist", mode = { "n", "i" } },
            -- Open current quickfix list within a picker for fuzzy jumping
            ["<C-r>"] = {
              function()
                require("snacks").picker.qflist()
              end,
              mode = { "n", "i" },
            },
          },
        },
      },
    },
  },
}

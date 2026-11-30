-- Lean 4: goals and proof state in an infoview beside the buffer.
-- Set up as lean.nvim's README says: there is no `setup()`, the plugin reads
-- `vim.g.lean_config`. (LazyVim's `lang.lean` extra still passes `opts`, which fails.)
return {
  {
    "Julian/lean.nvim",
    event = { "BufReadPre *.lean", "BufNewFile *.lean" },
    init = function()
      ---@type lean.Config
      vim.g.lean_config = {
        -- <LocalLeader>i toggles the infoview, <LocalLeader>p pauses it, <LocalLeader>x pins
        mappings = true,
      }
    end,
  },
}

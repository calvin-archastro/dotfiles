return {
  {
    "NeogitOrg/neogit",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "nvim-lua/plenary.nvim", -- required
      "sindrets/diffview.nvim", -- optional - Diff integration

      -- Only one of these is needed.
      "nvim-telescope/telescope.nvim", -- optional
    },
    cmd = "Neogit",
    keys = {
      { "<leader>gg", "<cmd>Neogit<cr>", desc = "Open Neogit" },
      {
        "<leader>gc",
        function()
          require("neogit").open({ "commit" })
        end,
        desc = "Commit",
      },
      {
        "<leader>gp",
        function()
          require("neogit").open({ "push" })
        end,
        desc = "Push",
      },
      {
        "<leader>gl",
        function()
          require("neogit").open({ "log" })
        end,
        desc = "Log",
      },
      {
        "<leader>gb",
        function()
          require("neogit").open({ "blame" })
        end,
        desc = "Blame",
      },
      {
        "<leader>gd",
        function()
          require("neogit").open({ "diff" })
        end,
        desc = "Diff",
      },
    },
  },
  {
    "lewis6991/gitsigns.nvim",
    event = { "BufReadPre", "BufNewFile" },
    keys = {
      { "<leader>h", group = "Hunks" },
    },
    config = function()
      require("gitsigns").setup({
        signs = {
          add = { text = "┃" },
          change = { text = "┃" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
          untracked = { text = "┆" },
        },
        signs_staged = {
          add = { text = "┃" },
          change = { text = "┃" },
          delete = { text = "_" },
          topdelete = { text = "‾" },
          changedelete = { text = "~" },
          untracked = { text = "┆" },
        },
        signs_staged_enable = true,
        signcolumn = true, -- Toggle with `:Gitsigns toggle_signs`
        auto_attach = true,
        update_debounce = 200,
        attach_to_untracked = false, -- Prevent crashes on untracked files
        watch_gitdir = {
          enable = true,
          follow_files = true,
        },
        status_formatter = nil, -- Use default
        max_file_length = 40000, -- Disable if file is longer than this (in lines)
        preview_config = {
          -- Options passed to nvim_open_win
          style = "minimal",
          relative = "cursor",
          row = 0,
          col = 1,
        },
        on_attach = function(bufnr)
          local gitsigns = require("gitsigns")

          local function map(mode, l, r, opts)
            opts = opts or {}
            opts.buffer = bufnr
            vim.keymap.set(mode, l, r, opts)
          end

          map("n", "]c", function()
            gitsigns.nav_hunk("next")
          end, { desc = "Next Hunk" })
          map("n", "[c", function()
            gitsigns.nav_hunk("prev")
          end, { desc = "Prev Hunk" })

          -- Actions
          map("n", "<leader>hs", gitsigns.stage_hunk, { desc = "Stage hunk" })
          map("n", "<leader>hr", gitsigns.reset_hunk, { desc = "Reset hunk" })

          map("v", "<leader>hs", function()
            gitsigns.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { desc = "Stage selection" })

          map("v", "<leader>hr", function()
            gitsigns.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
          end, { desc = "Reset selection" })

          map("n", "<leader>hS", gitsigns.stage_buffer, { desc = "Stage buffer" })
          map("n", "<leader>hR", gitsigns.reset_buffer, { desc = "Reset buffer" })
          map("n", "<leader>hp", gitsigns.preview_hunk, { desc = "Preview hunk" })
          map("n", "<leader>hi", gitsigns.preview_hunk_inline, { desc = "Preview hunk (inline)" })

          map("n", "<leader>hb", function()
            gitsigns.blame_line({ full = true })
          end, { desc = "Blame line (fulle)" })

          map("n", "<leader>hd", gitsigns.diffthis, { desc = "Diff this" })

          map("n", "<leader>hD", function()
            gitsigns.diffthis("~")
          end, { desc = "Diff vs ~" })

          map("n", "<leader>hQ", function()
            gitsigns.setqflist("all")
          end, { desc = "Send hunk to quickfix (all)" })
          map("n", "<leader>hq", gitsigns.setqflist, { desc = "Send hunks to quickfix" })

          -- Toggles
          map("n", "<leader>tb", gitsigns.toggle_current_line_blame, { desc = "Toggle blame" })
          map("n", "<leader>tw", gitsigns.toggle_word_diff, { desc = "Toggle word-diff" })

          -- Text object
          map({ "o", "x" }, "ih", gitsigns.select_hunk, { desc = "Inside hunk" })
        end,
      })
    end,
  },
}

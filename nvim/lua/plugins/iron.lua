return {
  "Vigemus/iron.nvim",
  config = function()
    local iron = require("iron.core")
    local view = require("iron.view")

    iron.setup({
      -- 1. Plugin behavior settings go here
      config = {
        should_map_plug = false,
        scratch_repl = true,
        repl_open_cmd = view.split.vertical.botright(0.40),
        repl_definition = {
          python = {
            command = { "ipython", "--no-autoindent" },
          },
        },
      },
      -- 2. Keymaps must live OUTSIDE the config block above
      keymaps = {
        toggle_repl = "<leader>rt", -- Open/hide the IPython window
        send_line = "<leader>rl", -- Send current line
        visual_send = "<leader>rv", -- Send visual selection (Visual Mode)
        send_paragraph = "<leader>rp", -- Send current paragraph
        clear = "<leader>rc", -- Clear screen
      },
    })
  end,
}

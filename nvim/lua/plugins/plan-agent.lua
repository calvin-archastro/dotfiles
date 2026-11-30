return {
  dir = vim.fn.expand("~/projects/plan-agent.nvim"),
  config = function()
    require("plan-agent").setup({})
    vim.keymap.set("i", "<Tab>", function()
      if require("plan-agent").accept_ghost() then
        return ""
      end
      return vim.api.nvim_replace_termcodes("<Tab>", true, false, true)
    end, { expr = true, desc = "plan-agent: accept ghost or fall through" })
    vim.keymap.set("n", "ga", function()
      require("plan-agent").instruct_ask()
    end, { desc = "plan-agent: anchored instruction" })
    vim.keymap.set("x", "ga", function()
      require("plan-agent").instruct_visual()
    end, { desc = "plan-agent: rewrite selection" })
    vim.keymap.set("n", "gA", function()
      require("plan-agent").pass_ask()
    end, { desc = "plan-agent: whole-document pass" })
  end,
}

-- Markdown diagnostics off by default (lint virtual text and LSP alike).
-- :MarkdownDiagnosticsToggle flips the global switch. Takes effect for
-- freshly opened buffers immediately; already-open markdown buffers update
-- on the next write or buffer switch.
if vim.g.markdown_diagnostics == nil then
  vim.g.markdown_diagnostics = false
end

local function apply(bufnr)
  bufnr = bufnr or vim.api.nvim_get_current_buf()
  if vim.bo[bufnr].filetype ~= "markdown" then
    return
  end
  vim.diagnostic.enable(vim.g.markdown_diagnostics, { bufnr = bufnr })
  if not vim.g.markdown_diagnostics then
    for name, id in pairs(vim.api.nvim_get_namespaces()) do
      if name == "markdownlint-cli2" or name == "markdownlint" then
        vim.diagnostic.reset(id, bufnr)
      end
    end
  end
end

vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost" }, {
  group = vim.api.nvim_create_augroup("markdown_diagnostics", { clear = true }),
  pattern = "*.md",
  callback = function(args)
    apply(args.buf)
  end,
})

vim.api.nvim_create_user_command("MarkdownDiagnosticsToggle", function()
  vim.g.markdown_diagnostics = not vim.g.markdown_diagnostics
  vim.notify(
    "markdown diagnostics " .. (vim.g.markdown_diagnostics and "on" or "off"),
    vim.log.levels.INFO
  )
  local ok, lint = pcall(require, "lint")
  if vim.g.markdown_diagnostics then
    if ok then
      lint.linters_by_ft.markdown = { "markdownlint-cli2" }
      lint.try_lint()
    end
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      apply(buf)
    end
  else
    if ok then
      lint.linters_by_ft.markdown = {}
    end
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      apply(buf)
    end
  end
end, { desc = "Toggle all markdown diagnostics" })

return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      -- Belt: never schedule markdownlint while the switch is off.
      -- Suspenders is the autocmd above, which wins regardless of load order.
      opts.linters_by_ft = opts.linters_by_ft or {}
      opts.linters_by_ft.markdown = {}
    end,
  },
}

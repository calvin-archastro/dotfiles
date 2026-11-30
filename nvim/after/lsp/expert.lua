-- Override Expert's root_dir so ONE Expert instance covers the whole worktree
-- (rooted at the .git toplevel) instead of one instance per mix.exs project.
-- Expert adds each sub-project lazily as you open its files, so workspace-symbol
-- search and cross-project go-to-definition span every project you've opened in
-- the worktree. Falls back to the nearest mix.exs outside a git repo.
--
-- Lives in after/lsp/ so it merges over nvim-lspconfig's bundled lsp/expert.lua.
local function expert_root_dir(arg, on_dir)
  local fname = type(arg) == "number" and vim.api.nvim_buf_get_name(arg) or arg
  local dir = vim.fs.root(fname, ".git") or vim.fs.root(fname, "mix.exs") or vim.fn.getcwd()
  if on_dir then
    on_dir(dir)
  else
    return dir
  end
end

return {
  root_dir = expert_root_dir,
}

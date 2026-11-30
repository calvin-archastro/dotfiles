return {
  {
    "neovim/nvim-lspconfig",
    opts = function(_, opts)
      local util = require("lspconfig.util")

      local function workspace_root(fname)
        -- Prefer *.xcworkspace / *.xcodeproj
        local ws = vim.fs.find(function(name)
          return name:match("%.xcworkspace$") or name:match("%.xcodeproj$")
        end, { upward = true, path = fname })[1]
        if ws then
          return util.path.dirname(ws)
        end

        -- Or a nearby buildServer.json
        local bsp = vim.fs.find("buildServer.json", { upward = true, path = fname })[1]
        if bsp then
          return util.path.dirname(bsp)
        end

        -- Fall back (SwiftPM/git)
        return util.root_pattern("Package.swift")(fname) or util.find_git_ancestor(fname) or util.path.dirname(fname)
      end

      opts.servers = opts.servers or {}
      opts.servers.sourcekit = vim.tbl_deep_extend("force", opts.servers.sourcekit or {}, {
        cmd = { "xcrun", "sourcekit-lsp" },
        root_dir = function()
          return vim.fn.getcwd()
        end,
      })
    end,
  },
}

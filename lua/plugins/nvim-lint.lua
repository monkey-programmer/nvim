return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local lint = require("lint")

      -- Go workspaces (go.work at repo root, per-module go.mod files):
      -- nvim-lint defaults to running golangci-lint from the workspace
      -- root, which has no go.mod, so the linter exits with code 3 on
      -- every Go file ("directory prefix . does not contain modules
      -- listed in go.work"). Set cwd to the file's enclosing go.mod
      -- directory so golangci-lint runs INSIDE the right module and
      -- ./... resolves correctly.
      lint.linters.golangcilint.cwd = function(file)
        local dir = vim.fs.dirname(file)
        while dir and dir ~= "/" do
          if vim.fn.filereadable(dir .. "/go.mod") == 1 then
            return dir
          end
          dir = vim.fs.dirname(dir)
        end
        return vim.fn.getcwd()
      end

      return opts
    end,
  },
}

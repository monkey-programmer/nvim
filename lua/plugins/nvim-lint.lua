return {
  {
    "mfussenegger/nvim-lint",
    opts = function(_, opts)
      local gcl = require("lint").linters.golangcilint
      -- Workaround: from a Go workspace root (go.work present, no go.mod),
      -- `go env GOMOD` is /dev/null and nvim-lint falls back to passing the
      -- buffer file as the lint target — which breaks typecheck across
      -- sibling files in the same package. Force directory-mode always.
      if type(gcl.args) == "table" then
        for i, a in ipairs(gcl.args) do
          if type(a) == "function" then
            gcl.args[i] = function()
              return vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":h")
            end
          end
        end
      end
      return opts
    end,
  },
}

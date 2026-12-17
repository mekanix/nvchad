local options = {
  formatters_by_ft = {
    lua = { "stylua" },
    rust = { "cargo_fmt", "topcoat_fmt" },
    -- css = { "prettier" },
    -- html = { "prettier" },
  },

  formatters = {
    cargo_fmt = {
      command = "cargo",
      args = { "fmt", "--", "--emit=stdout" },
    },
    topcoat_fmt = {
      command = "topcoat",
      args = { "fmt", "--stdin" },
      condition = function(_, ctx)
        local manifest = vim.fs.find("Cargo.toml", { upward = true, path = ctx.dirname })[1]
        if not manifest then
          return false
        end

        local contents = table.concat(vim.fn.readfile(manifest), "\n")
        return contents:match("%f[%w_]topcoat%f[^%w_]") ~= nil
      end,
    },
  },

  -- format_on_save = {
  --   -- These options will be passed to conform.format()
  --   timeout_ms = 500,
  --   lsp_fallback = true,
  -- },
}

return options

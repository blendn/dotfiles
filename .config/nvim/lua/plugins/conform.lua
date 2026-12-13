return {
  "stevearc/conform.nvim",
  opts = function(_, opts)
    -- LazyVim handles formatting on save and LSP fallback.
    local ft = opts.formatters_by_ft
    ft.python = { "isort", "black" }
    ft.rust = { "rustfmt", lsp_format = "fallback" }
    ft.javascript = { "prettierd", "prettier", stop_after_first = true }
  end,
}

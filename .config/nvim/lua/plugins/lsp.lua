return {
  "mason-org/mason.nvim",
  opts = function(_, opts)
    vim.list_extend(opts.ensure_installed, {
      "stylua",
      "black",
      "isort",
      "prettierd",
      "shellcheck",
      "tailwindcss-language-server",
      "typescript-language-server",
      "css-lsp",
    })
  end,
}

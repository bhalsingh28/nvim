return {
  "stevearc/conform.nvim",
  opts = {
    format_on_save = {
      timeout_ms = 1000,
      lsp_fallback = true,
    },
    formatters_by_ft = {
      python = { "black" },
      cpp = { "clang_format" },
      javascript = { "prettier" },
      typescript = { "prettier" },
      html = { "prettier" },
      css = { "prettier" },
      lua = { "stylua" },
      go = { "gofmt" },
      rust = { "rustfmt" },
      sh = { "shfmt" },
    },
  },
}

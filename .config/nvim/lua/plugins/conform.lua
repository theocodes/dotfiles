return {
  'stevearc/conform.nvim',
  opts = {
    formatters_by_ft = {
      lua = { 'stylua' },
      javascript = { 'prettierd', 'prettier', stop_after_first = true },
      zig = { 'zig fmt' },
      terraform = { 'tofu_fmt' },
      tf = { 'tofu_fmt' },
      ["terraform-vars"] = { 'tofu_fmt' },
    },
    formatters = {
      tofu_fmt = {
        command = 'tofu',
        args = { 'fmt', '-' },
        stdin = true,
      },
    },

    format_on_save = {
      -- These options will be passed to conform.format()
      timeout_ms = 500,
      lsp_format = 'fallback',
    },
  },
}

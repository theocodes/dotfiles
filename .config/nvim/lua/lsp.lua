-- vim.lsp.enable('tofu_ls')
vim.lsp.enable('terraformls')
vim.lsp.enable('lua_ls')
vim.lsp.enable('ruby_ls')
vim.lsp.enable('zls')

-- vim.api.nvim_create_autocmd("LspAttach", {
--   callback = function(ev)
--     -- local client = vim.lsp.get_client_by_id(ev.data.client_id)
--   end
-- })

vim.diagnostic.config({
  virtual_lines = {
    current_line = true,
  },
})

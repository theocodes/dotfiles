---@brief
---
--- [OpenTofu Language Server](https://github.com/opentofu/tofu-ls)
---

---@type vim.lsp.Config
return {
  cmd = { 'tofu-ls', 'serve' },
  filetypes = { 'opentofu', 'opentofu-vars', 'terraform', 'tf', 'terraform-vars', 'hcl' },
  root_markers = { '.terraform', '.git' },
}

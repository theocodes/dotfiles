return {
  'folke/noice.nvim',
  event = 'VeryLazy',
  enabled = true,
  opts = {
    messages = {
      enabled = false,
    },
    presets = {
      lsp_doc_border = true,
      inc_rename = true,
      bottom_search = true,
      long_message_to_split = true,
      command_palette = true,
    },
  },
  dependencies = {
    -- if you lazy-load any plugin below, make sure to add proper `module="..."` entries
    'MunifTanjim/nui.nvim',
  },
}

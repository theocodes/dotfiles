return {
  'cbochs/grapple.nvim',
  opts = {
    scope = 'cwd',
  },
  event = { 'BufReadPost', 'BufNewFile' },
  cmd = 'Grapple',
  dependencies = {
    { "nvim-tree/nvim-web-devicons", lazy = true }
  },
}

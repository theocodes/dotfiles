return {
  'folke/snacks.nvim',
  enabled = true,
  config = function()
    local Snacks = require 'snacks'

    Snacks.setup {
      dashboard = {},
      gitbrowse = {
        branch = 'main',
      },
      animate = {
        enabled = false,
        duration = 20, -- ms per step
        easing = 'linear',
        fps = 60,      -- frames per second. Global setting for all animations
      },

      notifier = {},
      dim = {},
      terminal = {
        win = {
          border = 'single',
        },
      },
      toggle = {},
      -- indent = {},
      words = {},
      scroll = {
        enabled = false,
        animate = {
          duration = { step = 10, total = 150 },
          easing = 'linear',
        },
        spamming = 10, -- threshold for spamming detection
      },
      explorer = {
        replace_netrw = false,
      },
      statuscolumn = {},
      picker = {
        enabled = true,
        layout = {
          preset = 'ivy',
        },
        matcher = {
          frecency = true,
          history_bonus = true,
        },
        formatters = {
          file = {
            truncate = 70,
          },
        },
      },
    }

    Snacks.toggle.option('spell', { name = 'Spelling' }):map '<leader>ts'
    Snacks.toggle.option('wrap', { name = 'Wrap' }):map '<leader>tw'
    Snacks.toggle.option('relativenumber', { name = 'Relative Number' }):map '<leader>tl'
    Snacks.toggle.dim():map '<leader>td'
    -- Snacks.toggle
    --   .new({
    --     name = 'Copilot',
    --     get = function()
    --       return vim.g.auto_suggestion_enabled
    --     end,
    --     set = function(value)
    --       vim.g.auto_suggestion_enabled = value
    --       vim.cmd [[Copilot suggestion toggle_auto_trigger]]
    --     end,
    --   })
    --   :map '<leader>tc'

    Snacks.toggle
        .new({
          name = 'Inlay Hints',
          get = function()
            return vim.lsp.inlay_hint.is_enabled()
          end,
          set = function(value)
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
          end,
        })
        :map '<leader>th'
  end,
}

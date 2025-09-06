return {
  'echasnovski/mini.nvim',
  version = '*',
  config = function()
    -- Sensible nvim config defaults
    require('mini.basics').setup {
      mappings = {
        windows = true,
      },
    }

    -- better diffs
    require('mini.diff').setup()

    -- Select with around/inside delimiters
    require('mini.ai').setup()

    -- Align text with 'ga' on the selection
    require('mini.align').setup()

    -- File manipulation
    require("mini.files").setup()

    -- Picker
    require("mini.pick").setup({
      mappings = {
        move_down = '<C-j>',
        move_up   = '<C-k>',
      }
    })

    require("mini.tabline").setup()

    -- For moving text around with Alt-[hjkl]
    -- require('mini.move').setup()

    -- Performs text edit operatiosn
    -- 'g=' on selection to eval and replace with output
    -- 'gm' to multiply selection (same as yyp but without register use)
    -- 'gs' to sort selection
    require('mini.operators').setup()

    -- Autopairs
    -- require('mini.pairs').setup {
    --   mappings = {
    --     ['('] = { action = 'open', pair = '()', neigh_pattern = '[^\\].' },
    --     ['['] = { action = 'open', pair = '[]', neigh_pattern = '[^\\].' },
    --     ['{'] = { action = 'open', pair = '{}', neigh_pattern = '[^\\].' },
    --
    --     [')'] = { action = 'close', pair = '()', neigh_pattern = '[^\\].' },
    --     [']'] = { action = 'close', pair = '[]', neigh_pattern = '[^\\].' },
    --     ['}'] = { action = 'close', pair = '{}', neigh_pattern = '[^\\].' },
    --
    --     ['"'] = { action = 'closeopen', pair = '""', neigh_pattern = '[^\\].', register = { cr = false } },
    --     ["'"] = false,
    --     -- ["'"] = { action = 'closeopen', pair = "''", neigh_pattern = '[^%a\\].', register = { cr = false } },
    --     ['`'] = { action = 'closeopen', pair = '``', neigh_pattern = '[^\\].', register = { cr = false } },
    --   },
    -- }

    -- Split or join arg lists, maps etc. with 'gS'
    require('mini.splitjoin').setup()

    -- Surround actions
    -- 'sa' (v mode) to add
    -- 'sd' deletes
    require('mini.surround').setup()

    -- nicer statusline
    -- require('mini.statusline').setup()
    require('mini.git').setup()

    -- require('mini.comment').setup()
  end,
}

local set = vim.keymap.set

set("n", "<leader>.", "<cmd>Oil --float<cr>", { desc = "Oil in cwd" })

set("n", "<C-p>", "<cmd>FzfLua files<cr>", { desc = "Files" })
set("n", "<C-s>", "<cmd>FzfLua blines<cr>", { desc = "Lines" })

set("n", "<leader>pf", "<cmd>FzfLua files<cr>", { desc = "Files" })
set("n", "<leader>bb", "<cmd>FzfLua buffers<cr>", { desc = "Buffers" })
set("n", "<leader>pg", "<cmd>FzfLua live_grep<cr>", { desc = "Grep" })
set("n", "<leader>bd", "<cmd>lua Snacks.bufdelete()<cr>", { desc = "Delete buffer" })

-- Run tests
set("n", "<leader>mts", "<cmd>RspecSpec<cr>", { desc = "Run nearest spec" })
set("n", "<leader>mtv", "<cmd>RspecFile<cr>", { desc = "Run whole spec file" })

-- Copy Full File-Path
set("n", "<leader>pa", function()
  local path = vim.fn.expand("%:p")
  vim.fn.setreg("+", path)
  print("file:", path)
end)

-- Center screen when jumping
set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
set("n", "N", "Nzzzv", { desc = "Previous search result (centered)" })
-- set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
-- set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- Delete without yanking
set({ "n", "v" }, "<leader>d", '"_d', { desc = "Delete without yanking" })

-- Buffer navigation
set("n", "L", "<cmd>bnext<CR>", { desc = "Next buffer" })
set("n", "H", "<cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Save and quit
set("n", "Q", ":qa!<CR>", { desc = "Save and quit" })

-- Splitting & Resizing
set("n", "<leader>sv", ":vsplit<CR>", { desc = "Split window vertically" })
set("n", "<leader>sh", ":split<CR>", { desc = "Split window horizontally" })
set("n", "<C-Up>", ":resize +2<CR>", { desc = "Increase window height" })
set("n", "<C-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
set("n", "<C-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
set("n", "<C-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

-- Move lines up/down
set("n", "<A-j>", ":m .+1<CR>==", { desc = "Move line down" })
set("n", "<A-k>", ":m .-2<CR>==", { desc = "Move line up" })
set("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
set("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Better indenting in visual mode
set("v", "<S-TAB>", "<gv", { desc = "De-indent left and reselect" })
set("v", "<TAB>", ">gv", { desc = "Indent right and reselect" })

-- Better J behavior
set("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

-- Go to previous buffer
set('n', '<leader><tab>', ':b#<CR>', { noremap = true, silent = true })

set('n', '<C-b>', '<cmd>:lua Snacks.explorer()<cr>', {})

-- Claude code
-- set('n', '<C-o>', '<cmd>ClaudeCode<cr>', { noremap = true, silent = true })

-- Grapple
set("n", '<leader>`', '<cmd>Grapple toggle_tags<cr>', { desc = 'Grapple open tags window' })
-- set("n", 'L', '<cmd>Grapple cycle_tags next<cr>', { desc = 'Next tag' })
-- set("n", 'H', '<cmd>Grapple cycle_tags prev<cr>', { desc = 'Previous tag' })
set("n", '<leader>1', '<cmd>Grapple select index=1<cr>', { desc = 'Select first tag' })
set("n", '<leader>2', '<cmd>Grapple select index=2<cr>', { desc = 'Select first tag' })
set("n", '<leader>3', '<cmd>Grapple select index=3<cr>', { desc = 'Select first tag' })
set("n", '<leader>4', '<cmd>Grapple select index=4<cr>', { desc = 'Select first tag' })
set("n", '<leader>5', '<cmd>Grapple select index=5<cr>', { desc = 'Select first tag' })
set("n", '`', function()
  local grapple = require("grapple")

  if grapple.exists() then
    vim.notify("Untagged buffer")
  else
    vim.notify("Tagged buffer")
  end

  grapple.toggle()
end, { desc = 'Grapple open tags window' })

-- VCS
set("n", '<leader>gb', '<cmd>:lua Snacks.git.blame_line()<cr>', { desc = 'blame line' })
set("n", '<leader>jj', function()
  require("utils").run_cmd("jjui", { auto_close = true })
end, { desc = 'blame line' })

-- LSP
set('n', 'gd', '<cmd>FzfLua lsp_definitions<CR>', {})

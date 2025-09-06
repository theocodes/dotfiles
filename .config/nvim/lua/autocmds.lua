local augroup = vim.api.nvim_create_augroup("UserConfig", {})

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
  group = augroup,
  callback = function()
    vim.highlight.on_yank()
  end,
})

-- Return to last edit position when opening files
vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Set filetype-specific settings
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "go" },
  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.shiftwidth = 4
  end,
})

-- Disable line numbers in terminal
vim.api.nvim_create_autocmd("TermOpen", {
  group = augroup,
  callback = function()
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.signcolumn = "no"
  end,
})

-- Create directories when saving files
vim.api.nvim_create_autocmd("BufWritePre", {
  group = augroup,
  callback = function()
    -- Skip oil buffers
    if vim.bo.filetype == "oil" then
      return
    end

    local bufname = vim.api.nvim_buf_get_name(0)
    if bufname:match("^oil://") then
      return
    end

    local dir = vim.fn.expand('<afile>:p:h')
    if vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, 'p')
    end
  end,
})

-- Auto-reload files when changed externally
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "CursorHoldI" }, {
  group = augroup,
  callback = function()
    if vim.fn.mode() ~= 'c' then
      vim.cmd('checktime')
    end
  end,
})


-- Delete claude-code buffers on quit
vim.api.nvim_create_autocmd({ "VimLeavePre", "QuitPre" }, {
  callback = function()
    for _, buf in ipairs(vim.api.nvim_list_bufs()) do
      if vim.api.nvim_buf_is_valid(buf) then
        local bufname = vim.api.nvim_buf_get_name(buf)
        if bufname:match("claude%-code") or bufname:match("claude") then
          vim.api.nvim_buf_delete(buf, { force = true })
        end
      end
    end
  end,
})

-- Unlist claude-code buffers
vim.api.nvim_create_autocmd({ "TermOpen" }, {
  pattern = "*",
  callback = function(args)
    local bufname = vim.api.nvim_buf_get_name(args.buf)
    local buftype = vim.bo[args.buf].buftype

    if bufname:match("claude%-code") or
        (buftype == "terminal" and (bufname:match("term://") and bufname:match("claude"))) then
      vim.bo[args.buf].buflisted = false
    end
  end,
})

-- Unlist jj buffers
vim.api.nvim_create_autocmd({ "BufNew" }, {
  pattern = "*",
  callback = function(args)
    local bufname = vim.api.nvim_buf_get_name(args.buf)

    if bufname:match("%.jj") then
      vim.bo[args.buf].buflisted = false
    end
  end,
})

-- Delete jj buffers
vim.api.nvim_create_autocmd({ "VimLeavePre", "QuitPre" }, {
  pattern = "*",
  callback = function(args)
    local bufname = vim.api.nvim_buf_get_name(args.buf)

    if bufname:match("%.jj") then
      vim.api.nvim_buf_delete(args.buf, { force = true })
    end
  end,
})

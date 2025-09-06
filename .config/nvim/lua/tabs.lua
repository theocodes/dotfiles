local grapple = require("grapple")
local M = {}

-- Initialize globals if they don't exist
vim.g.tabs_buf = vim.g.tabs_buf or nil
vim.g.tabs_win = vim.g.tabs_win or nil
vim.g.tabs_paths = vim.g.tabs_paths or {}

-- Create namespace once for all extmarks
local ns_id = vim.api.nvim_create_namespace('tabs')

function M.setup()
  -- Clean up existing buffer and window
  if vim.g.tabs_win and vim.api.nvim_win_is_valid(vim.g.tabs_win) then
    vim.api.nvim_win_close(vim.g.tabs_win, true)
    vim.g.tabs_win = nil
  end

  if vim.g.tabs_buf and vim.api.nvim_buf_is_valid(vim.g.tabs_buf) then
    vim.api.nvim_buf_delete(vim.g.tabs_buf, { force = true })
    vim.g.tabs_buf = nil
  end

  vim.g.tabs_buf = vim.api.nvim_create_buf(false, true)
  vim.bo[vim.g.tabs_buf].buftype = 'nofile'
  vim.bo[vim.g.tabs_buf].bufhidden = 'hide'
  vim.bo[vim.g.tabs_buf].swapfile = false
  vim.bo[vim.g.tabs_buf].modifiable = false
  vim.bo[vim.g.tabs_buf].buflisted = false

  local height = 1
  local width = vim.o.columns

  -- Create floating window with anchor at top
  vim.g.tabs_win = vim.api.nvim_open_win(vim.g.tabs_buf, false, {
    relative = 'editor',
    anchor = 'NW',
    row = 0,
    col = 0,
    width = width,
    height = height,
    style = 'minimal',
    focusable = false,
    zindex = 50,
  })

  vim.wo[vim.g.tabs_win].winhighlight = 'Normal:TabLine'

  -- Add padding to current window to prevent content from being hidden
  local current_win = vim.api.nvim_get_current_win()
  if current_win ~= vim.g.tabs_win then
    vim.wo[current_win].winbar = ' '
  end
end

function M.get_paths()
  local paths = {}
  for _, tag in ipairs(grapple.tags()) do
    table.insert(paths, tag.path)
  end
  return paths
end

function M.update_buffer_content(paths)
  local filenames = {}
  for _, path in ipairs(paths) do
    local filename = vim.fn.fnamemodify(path, ':t')
    table.insert(filenames, filename)
  end
  local tabs_string = table.concat(filenames, "  ")

  vim.bo[vim.g.tabs_buf].modifiable = true
  vim.api.nvim_buf_set_lines(vim.g.tabs_buf, 0, -1, false, { tabs_string })
  vim.bo[vim.g.tabs_buf].modifiable = false
end

function M.highlight_active_tab(paths)
  vim.api.nvim_buf_clear_namespace(vim.g.tabs_buf, ns_id, 0, -1)

  local current_buf_path = vim.api.nvim_buf_get_name(0)
  local col_offset = 0

  vim.api.nvim_set_hl(0, "TabLineSel", { bg = "none", fg = "White" })

  for _, path in ipairs(paths) do
    local filename = vim.fn.fnamemodify(path, ':t')
    if path == current_buf_path then
      local filename_len = string.len(filename)
      vim.api.nvim_buf_set_extmark(vim.g.tabs_buf, ns_id, 0, col_offset, {
        end_col = col_offset + filename_len,
        hl_group = 'TabLineSel'
      })
      break
    end
    col_offset = col_offset + string.len(filename) + 2
  end
end

function M.render_tabs()
  if not vim.g.tabs_buf or not vim.api.nvim_buf_is_valid(vim.g.tabs_buf) then
    M.setup()
  end

  -- Update padding for current window
  local current_win = vim.api.nvim_get_current_win()
  if current_win ~= vim.g.tabs_win then
    vim.wo[current_win].winbar = ' '
  end

  local paths = M.get_paths()

  -- Check if paths have changed
  local paths_changed = false
  if #paths ~= #vim.g.tabs_paths then
    paths_changed = true
  else
    for i, path in ipairs(paths) do
      if path ~= vim.g.tabs_paths[i] then
        paths_changed = true
        break
      end
    end
  end

  -- Update buffer content only if paths changed
  if paths_changed then
    M.update_buffer_content(paths)
    vim.g.tabs_paths = paths
  end

  -- Always update highlighting
  M.highlight_active_tab(paths)
end

-- Auto-render only on BufEnter for named buffers
vim.api.nvim_create_autocmd('BufEnter', {
  callback = function()
    local buf_name = vim.api.nvim_buf_get_name(0)
    if buf_name and buf_name ~= '' then
      M.render_tabs()
    end
  end
})

-- Auto-render when cursor holds (this will catch grapple changes)
vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, {
  callback = function()
    if vim.g.tabs_buf and vim.api.nvim_buf_is_valid(vim.g.tabs_buf) then
      M.render_tabs()
    end
  end
})

return M

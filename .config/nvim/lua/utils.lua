local M = {}

M.run_cmd = function(command, opts)
  local options = opts or {}
  local cmd = 'mise x -- ' .. command
  Snacks.terminal.toggle(cmd, options)
end

-- M.rspec_file = function()
--   local path = vim.fn.expand '%:p'
--   local cmd = 'bundle exec rspec --fail-fast ' .. path
--
--   M.run_cmd(cmd)
-- end
--
-- M.rspec_spec = function()
--   local path = vim.fn.expand '%:p'
--   local line = vim.fn.line '.'
--   local cmd = 'bundle exec rspec --fail-fast ' .. path .. ':' .. line
--
--   M.run_cmd(cmd)
-- end

M.zellij_run = function(command, opts)
  local options = opts or {
    close_on_exit = false,
    floating = true,
  }

  local flags = ""

  if options.close_on_exit then
    flags = flags .. " -c"
  end

  if options.floating then
    flags = flags .. ' --floating --width "80%" --height "80%" -x "10%" -y "10%"'
  end

  local cmd = 'zellij run ' .. flags .. ' -- mise x -- ' .. command
  vim.fn.system(cmd)
end

M.zellij_split_run = function(command, opts)
  local options = opts or {
    close_on_exit = false,
    direction = "down",
    floating = false
  }

  local flags = ""

  if options.close_on_exit then
    flags = flags .. " -c"
  end

  local cmd = 'zellij run -d down' .. flags .. ' -- mise x -- ' .. command
  vim.fn.system(cmd)
end

M.rspec_file = function()
  local path = vim.fn.expand '%:p'
  local cmd = 'bundle exec rspec --fail-fast ' .. path

  -- M.tmux_run(cmd)
  M.zellij_run(cmd)
end

M.rspec_spec = function()
  local path = vim.fn.expand '%:p'
  local line = vim.fn.line '.'
  local cmd = 'bundle exec rspec --fail-fast ' .. path .. ':' .. line

  -- M.tmux_run(cmd)
  M.zellij_run(cmd)
end

M.tmux_run = function(command, opts)
  local options = opts or { close_on_exit = false }
  local flags = ""

  if options.close_on_exit then
    flags = flags .. " --close"
  end

  local cmd = 'split' .. flags .. ' "' .. command .. '"'
  vim.fn.system(cmd)
end

return M

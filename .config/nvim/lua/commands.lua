local utils = require 'utils'

vim.api.nvim_create_user_command('RspecSpec', function()
  utils.rspec_spec()
end, {})

vim.api.nvim_create_user_command('RspecFile', function()
  utils.rspec_file()
end, {})

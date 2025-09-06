return {
  'williamboman/mason.nvim',
  dependencies = {
    'williamboman/mason-lspconfig.nvim',
    'neovim/nvim-lspconfig',
  },
  enabled = false,
  config = function()
    require('mason').setup()

    local capabilities = vim.lsp.protocol.make_client_capabilities()

    local on_attach = function(client, bufnr)
      local function buf_set_keymap(...)
        vim.api.nvim_buf_set_keymap(bufnr, ...)
      end
      local function buf_set_option(...)
        vim.api.nvim_buf_set_option(bufnr, ...)
      end

      buf_set_option('omnifunc', 'v:lua.vim.lsp.omnifunc')
      local opts = { noremap = true, silent = true }

      buf_set_keymap('n', 'gD', '<cmd>lua Snacks.picker.lsp_type_definitions()<CR>', opts)
      buf_set_keymap('n', 'gd', '<cmd>FzfLua lsp_definitions<CR>', opts)
      buf_set_keymap('n', 'K', '<cmd>lua vim.lsp.buf.hover()<CR>', opts)
      buf_set_keymap('n', 'gh', '<cmd>lua vim.lsp.buf.signature_help()<CR>', opts)
      buf_set_keymap('n', 'gi', '<cmd>lua Snacks.picker.lsp_implementations()<CR>', opts)
      buf_set_keymap('n', 'gr', '<cmd>lua Snacks.picker.lsp_references()<CR>', opts)
      buf_set_keymap('n', '[d', '<cmd>lua vim.diagnostic.goto_prev()<CR>', opts)
      buf_set_keymap('n', ']d', '<cmd>lua vim.diagnostic.goto_next()<CR>', opts)
      buf_set_keymap('n', '<leader>ll', '<cmd>lua vim.lsp.codelens.run()<cr>', opts)
      buf_set_keymap('n', '<leader>lR', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
      client.server_capabilities.document_formatting = true
    end

    local handlers = {
      -- default handler for servers without a specific handler
      function(server_name)
        require('lspconfig')[server_name].setup {
          capabilities = capabilities,
          on_attach = on_attach,
        }
      end,

      ['tofu_ls'] = function()
        require('lspconfig').tofu_ls.setup {
          capabilities = capabilities,
          on_attach = on_attach,
          filetypes = { 'terraform', 'tf', 'terraform-vars', 'hcl' },
        }
      end,

      ['lua_ls'] = function()
        local lspconfig = require 'lspconfig'

        lspconfig.lua_ls.setup {
          capabilities = capabilities,
          on_attach = on_attach,
          on_init = function(client)
            if client.workspace_folders then
              local path = client.workspace_folders[1].name
              if path ~= vim.fn.stdpath 'config' and (vim.loop.fs_stat(path .. '/.luarc.json') or vim.loop.fs_stat(path .. '/.luarc.jsonc')) then
                return
              end
            end

            client.config.settings.Lua = vim.tbl_deep_extend('force', client.config.settings.Lua, {
              runtime = {
                version = 'LuaJIT',
              },
              workspace = {
                checkThirdParty = false,
                library = {
                  vim.env.VIMRUNTIME,
                },
              },
            })
          end,
          settings = {
            Lua = {
              telemetry = {
                enable = false,
              },
            },
          },
        }
      end,
    }

    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
    -- vim.diagnostic.config {
    --   virtual_lines = true,
    --
    --   -- Alternatively, customize specific options
    --   -- virtual_lines = {
    --   --  -- Only show virtual line diagnostics for the current cursor line
    --   --  current_line = true,
    --   -- },
    -- }

    vim.diagnostic.config { virtual_text = true }

    require('mason-lspconfig').setup {
      ensure_installed = { 'lua_ls', 'tofu_ls' },
      automatic_installation = false,
      handlers = handlers,
    }
  end,
}

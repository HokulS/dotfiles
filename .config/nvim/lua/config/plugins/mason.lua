return {
    {
        'williamboman/mason.nvim',
        opts = {}
    },
    {
        'williamboman/mason-lspconfig.nvim',
        opts = {}
    },
    {
        'neovim/nvim-lspconfig',
        dependencies = {
            "saghen/blink.cmp", {
            "folke/lazydev.nvim",
            ft = "lua",
            opts = {
                library = {
                    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                },
            },
        }
        },
        config = function()
            vim.diagnostic.config({ virtual_text = { current_line = true } })
            vim.keymap.set('n', '<leader>a', vim.lsp.buf.code_action)
            local capabilities = require 'blink.cmp'.get_lsp_capabilities()
            -- Lua set up
            vim.lsp.config.lua_ls = { capabilities = capabilities }
            vim.lsp.enable('lua_ls')
            -- HTML set up
            vim.lsp.config.html = { capabilities = capabilities }
            vim.lsp.config.cssls = { capabilities = capabilities }
            vim.lsp.config.eslint = { capabilities = capabilities }
            vim.lsp.enable('html')
            vim.lsp.enable('cssls')
            vim.lsp.enable('eslint')

            -- Haskell setup
            vim.lsp.config.hls = { capabilities = capabilities }
            vim.lsp.enable('hls')

            -- C++ set up
            -- vim.lsp.config.clangd = { capabilities = capabilities }
            -- vim.lsp.enable('clangd')
	    
	    -- Python setup
	    vim.lsp.config.basedpyright = { capabilities = capabilities }
	    vim.lsp.enable('basedpyright')


            vim.api.nvim_create_autocmd('LspAttach', {
                callback = function(args)
                    local client = vim.lsp.get_client_by_id(args.data.client_id)
                    if client == nil then
                        return
                    end

                    if client.server_capabilities.inlayHintProvider and vim.lsp.inlay_hint then
                        vim.keymap.set('n', '<leader>h', function()
                            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
                        end)
                    end
                end
            })
        end
    }
}

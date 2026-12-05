return {
    {
        'nvim-telescope/telescope.nvim',
        tag = 'v0.2.1',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-tree/nvim-web-devicons',
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release && cmake --build build --config Release' }
        },
        config = function()
            require('telescope').setup {
                defaults = {
                    theme = "ivy"
                },
                pickers = {
                    find_files = {
                        theme = "ivy"
                    },
                    live_grep = {
                        theme = "ivy"
                    },
                    buffers = {
                        theme = "ivy"
                    },
                    help_tags = {
                        theme = "ivy"
                    },
                    git_branches = {
                        theme = "ivy"
                    },
                    old_files = {
                        theme = "ivy"
                    },
                    lsp_document_symbols = {
                        theme = "ivy"
                    },
                },
            }
            local builtin = require('telescope.builtin')
            vim.keymap.set('n', '<leader>ff', builtin.find_files, { desc = 'Telescope find files' })
            vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
            vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
            vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
            vim.keymap.set('n', '<leader>gb', builtin.git_branches, { desc = 'Telescope branches' })
            vim.keymap.set('n', '<leader>fs', builtin.lsp_document_symbols, { desc = 'Telescope document symbols' })
            vim.keymap.set('n', '<leader>fo', builtin.oldfiles, { desc = 'Telescope oldfiles' })
            vim.keymap.set('n', '<leader>en', function()
                builtin.find_files {
                    cwd = vim.fn.stdpath("config")
                }
            end, { desc = 'Telescope nvim config' })
            require('telescope').load_extension('fzf')
        end

    }

}

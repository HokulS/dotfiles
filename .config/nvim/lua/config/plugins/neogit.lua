return {
    {
        "NeogitOrg/neogit",
        dependencies = {
            "nvim-lua/plenary.nvim",  -- required
            "sindrets/diffview.nvim", -- optional - Diff integration

            -- Only one of these is needed.
            "nvim-telescope/telescope.nvim", -- optional
        },
        config = function()
            vim.keymap.set('n', '<leader>gs', '<cmd>Neogit<cr>', { desc = "Open Neogit Status" })
            vim.keymap.set('n', '<leader>gl', '<cmd>NeogitLog<cr>', { desc = "Open Neogit Log" })
            vim.keymap.set('n', '<leader>gc', '<cmd>NeogitCommit<cr>', { desc = "Open Neogit Commit" })

            local neogit = require("neogit")
            neogit.setup {
                graph_style = "kitty",
            }
        end,
    }
}

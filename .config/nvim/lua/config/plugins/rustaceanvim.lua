return {
    {
        'mrcjkb/rustaceanvim',
        version = '^9', -- Recommended
        lazy = false,   -- This plugin is already lazy
        config = function()
            vim.g.rustaceanvim = {
                server = {
                    default_settings = {
                        ['rust-analyzer'] = {
                            -- sever = {
                            -- extraEnv = { {["RA_LOG"]="project_model=debug"} },
                            -- },
                            -- cargo = {
                            --     features = false
                            -- },
                            -- procMacro = {
                            --     enabled = "true",
                            --     ignored = {
                            --         leptos_macro = { "server" },
                            --     }
                            -- },
                            rustfmt = {
                                overrideCommand = { "leptosfmt", "--stdin", "--rustfmt" }
                            },
                        }
                    }
                }
            }
        end
    }
}

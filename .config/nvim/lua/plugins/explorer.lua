return {
    {
        'kyazdani42/nvim-tree.lua',
        lazy = true,
        dependencies = { 'kyazdani42/nvim-web-devicons' },
        keys = {
            {
                '<C-\\>',
                function()
                    require("nvim-tree.api").tree.toggle()
                    -- The highlight group is somehow reset when first the tree
                    -- is toggled for the first time. Manually link the highlight
                    -- groups so the color doesn't look odd.
                    vim.cmd [[
                        highlight! link NvimTreeNormal Normal
                    ]]
                    vim.cmd [[
                        highlight! link NvimTreeEndOfBuffer Conceal
                    ]]
                end,
                mode = 'n',
                desc = 'Toggle file tree',
            },
        },
        config = function()
            require("nvim-tree").setup {
                filters = {
                    custom = { '^.git$' }
                },
                renderer = {
                    highlight_git = true,
                },
                actions = {
                    open_file = {
                        window_picker = {
                            enable = false,
                        },
                    }
                },
                view = {
                    float = {
                        enable = false,
                        open_win_config = {
                            relative = "editor",
                            border = "rounded",
                            width = 30,
                            height = 30,
                            row = 0.5,
                            col = 0.5,
                        }
                    }
                }
            }
        end
    },

    {
        'kazhala/close-buffers.nvim',
        lazy = true,
        cmd = { 'Bdi' },
        config = function()
            local close_buffers = require("close_buffers")
            close_buffers.setup({})

            -- :Bdi to wipe all hidden buffer
            vim.api.nvim_create_user_command('Bdi', function()
                close_buffers.wipe({ type = 'hidden' })
            end, { force = true })
        end
    },

    {
        'stevearc/oil.nvim',
        lazy = true,
        cmd = { 'Oil' },
        opts = {},
        -- Optional dependencies
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },

}

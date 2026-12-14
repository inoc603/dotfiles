return {
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            -- A list of parser names to install.
            require('nvim-treesitter').install { "lua", "typescript", "tsx", "markdown" }

            -- Use Neovim's built-in treesitter highlighting for every filetype
            -- that has an installed parser.
            vim.api.nvim_create_autocmd('FileType', {
                callback = function()
                    pcall(vim.treesitter.start)
                end,
            })
        end,
    },
    {
        'nvim-treesitter/nvim-treesitter-textobjects',
        branch = 'main',
        dependencies = {
            'nvim-treesitter/nvim-treesitter',
        },
        config = function()
            require('nvim-treesitter-textobjects').setup {
                select = {
                    -- Automatically jump forward to textobj, similar to targets.vim
                    lookahead = true,

                    -- You can choose the select mode (default is charwise 'v')
                    --
                    -- Can also be a function which gets passed a table with the keys
                    -- * query_string: eg '@function.inner'
                    -- * method: eg 'v' or 'o'
                    -- and should return the mode ('v', 'V', or '<c-v>') or a table
                    -- mapping query_strings to modes.
                    selection_modes = {
                        ['@parameter.outer'] = 'v', -- charwise
                        ['@function.outer'] = 'V',  -- linewise
                        ['@class.outer'] = '<c-v>', -- blockwise
                    },

                    -- If you set this to `true` (default is `false`) then any textobject is
                    -- extended to include preceding or succeeding whitespace. Succeeding
                    -- whitespace has priority in order to act similarly to eg the built-in
                    -- `ap`.
                    --
                    -- Can also be a function which gets passed a table with the keys
                    -- * query_string: eg '@function.inner'
                    -- * selection_mode: eg 'v'
                    -- and should return true of false
                    include_surrounding_whitespace = false,
                },
            }

            local function select_textobject(query, query_group)
                return function()
                    require('nvim-treesitter-textobjects.select').select_textobject(query, query_group)
                end
            end

            -- Use the capture groups defined in textobjects.scm
            vim.keymap.set({ 'x', 'o' }, 'af', select_textobject('@function.outer', 'textobjects'))
            vim.keymap.set({ 'x', 'o' }, 'if', select_textobject('@function.inner', 'textobjects'))
            vim.keymap.set({ 'x', 'o' }, 'ac', select_textobject('@class.outer', 'textobjects'))
            vim.keymap.set({ 'x', 'o' }, 'ic', select_textobject('@class.inner', 'textobjects'),
                { desc = 'Select inner part of a class region' })
            -- Also use captures from other query groups like locals.scm
            vim.keymap.set({ 'x', 'o' }, 'as', select_textobject('@local.scope', 'locals'),
                { desc = 'Select language scope' })
        end,
    },
}

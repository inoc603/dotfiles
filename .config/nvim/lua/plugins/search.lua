return {
    {
        'nvim-telescope/telescope.nvim',
        lazy = true,
        cmd = 'Telescope',
        dependencies = {
            'nvim-lua/plenary.nvim',
            'nvim-telescope/telescope-fzf-native.nvim',
            'tom-anders/telescope-vim-bookmarks.nvim',
            'MattesGroeger/vim-bookmarks',
        },
        init = function()
            local builtin = function()
                return require('telescope.builtin')
            end

            local project_files = function()
                local b = builtin()
                vim.fn.system('git rev-parse --is-inside-work-tree')
                if vim.v.shell_error == 0 then
                    b.git_files()
                else
                    b.find_files()
                end
            end

            local search_lsp_symbols = function(symbol)
                return function()
                    builtin().lsp_dynamic_workspace_symbols({ symbols = symbol })
                end
            end

            local get_visual_selection = function()
                vim.cmd('noau normal! "vy"')
                local text = vim.fn.getreg('v')
                vim.fn.setreg('v', {})

                text = string.gsub(text, "\n", "")
                if #text > 0 then
                    return text
                else
                    return ''
                end
            end

            local n = function(l, r)
                vim.keymap.set("n", l, r, { silent = true })
            end

            n('<C-p>', project_files)
            n('<leader>p', function()
                builtin().find_files({ no_ignore = true, hidden = true })
            end)
            n('<leader><leader>a', function()
                builtin().live_grep({ glob_pattern = '!.git/*' })
            end)
            n('<leader>fb', function()
                builtin().buffers()
            end)
            n('<leader>rp', function()
                builtin().grep_string()
            end)

            n('<leader><leader>p', function()
                builtin().resume()
            end)

            n('<leader>ll', function()
                builtin().lsp_dynamic_workspace_symbols()
            end)

            n('<leader>lf', search_lsp_symbols("function"))
            n('<leader>lm', search_lsp_symbols("method"))
            n('<leader>lv', search_lsp_symbols("variable"))

            n('<leader>m', function()
                local extensions = require('telescope').extensions
                extensions.vim_bookmarks.all {
                    attach_mappings = function(_, map)
                        map('n', 'dd', extensions.vim_bookmarks.actions.delete_selected_or_at_cursor)
                        return true
                    end
                }
            end)

            vim.keymap.set("v", "<leader>*", function()
                local text = get_visual_selection()
                builtin().live_grep({ default_text = text })
            end, { silent = true })
        end,
        config = function()
            require("telescope").setup({
                defaults = {
                    vimgrep_arguments = {
                        "rg",
                        "--color=never",
                        "--no-heading",
                        "--with-filename",
                        "--line-number",
                        "--column",
                        "--smart-case",
                        "--hidden",
                        "--trim" -- add this value
                    },
                },
                extensions = {
                    fzf = {
                        fuzzy = true,                   -- false will only do exact matching
                        override_generic_sorter = true, -- override the generic sorter
                        override_file_sorter = true,    -- override the file sorter
                        case_mode = "smart_case",       -- or "ignore_case" or "respect_case"
                        -- the default case_mode is "smart_case"
                    }
                }
            })

            require('telescope').load_extension('fzf')
            require('telescope').load_extension('vim_bookmarks')
        end
    },
    {
        'nvim-telescope/telescope-fzf-native.nvim',
        lazy = true,
        build =
            'cmake -S. -Bbuild -DCMAKE_BUILD_TYPE=Release &&' ..
            'cmake --build build --config Release &&' ..
            'cmake --install build --prefix build'
    },
    'tpope/vim-abolish', -- Search and replace
}

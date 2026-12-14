return {
    -- Show git diff
    'airblade/vim-gitgutter',
    -- Git intergration
    'tpope/vim-fugitive',
    -- Using tig in vim
    {
        'iberianpig/tig-explorer.vim',
        lazy = true,
        cmd = { 'Tig', 'TigOpenProjectRootDir', 'TigOpenCurrentFile' },
        keys = {
            { '<Leader>T', '<cmd>TigOpenProjectRootDir<CR>', mode = 'n', desc = 'Open tig at project root' },
        },
    },
    {
        'sindrets/diffview.nvim',
        cmd = { 'DiffviewOpen', 'DiffviewClose', 'DiffviewFileHistory', 'DiffviewToggleFiles', 'DiffviewFocusFiles' },
        opts = {},
    },
    {
        'akinsho/git-conflict.nvim',
        config = function()
            require('git-conflict').setup({
                highlights = {
                    incoming = 'DiffAdd',
                    current = 'DiffChange',
                    ancestor = 'Folded',
                }
            })
        end
    },
}

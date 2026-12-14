return {
    {
        "linux-cultist/venv-selector.nvim",
        dependencies = {
            "neovim/nvim-lspconfig",
            "nvim-telescope/telescope.nvim",
        },
        opts = {
            -- Your options go here
            name = {
                "venv",
                ".venv",
            },
            -- auto_refresh = false
            search_venv_managers = false,
            stay_on_this_version = true,
            parents = 0,
            search = {
                uv = {
                    command = "fd 'python$' ~/.cache/uv/environments-v2",
                },
            },
        },
        lazy = true,
        cmd = { "VenvSelect", "VenvSelectCached" },
    }
}

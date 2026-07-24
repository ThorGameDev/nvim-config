return {
    {
        "nvim-treesitter/nvim-treesitter",
        lazy = false,
        build = ":TSUpdate",
        config = function()
            require('nvim-treesitter').setup({
                ensure_installed = { "lua", "typescript", "python" },
                highlight = { enabled = true },
                indent = { enabled = true },
                --autopairs = { enabled = true }, -- if using nvim-treesitter-autopairs
            })
        end
    },
}

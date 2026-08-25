return {
    {
        "romus204/tree-sitter-manager.nvim",
        dependencies = {}, -- tree-sitter CLI must be installed system-wide
        opts = {
            auto_install = true,
            noauto_install = { "c", "lua", "vim" }
        }
    }
}

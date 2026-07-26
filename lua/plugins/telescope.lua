return {
    {
        'nvim-telescope/telescope.nvim',
        version = '*',
        dependencies = {
            'nvim-lua/plenary.nvim',
            -- optional but recommended
            { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        },
        config = function()
            local builtin = require('telescope.builtin')
            local actions = require('telescope.actions')
            vim.keymap.set('n', '<leader>f', builtin.find_files, { desc = 'Telescope find files' })
            vim.keymap.set('n', '<leader>g', builtin.live_grep, { desc = 'Telescope live grep' })
            vim.keymap.set('n', '<leader>s', builtin.buffers, { desc = 'Telescope buffers' })
            vim.keymap.set('n', '<leader>h', builtin.help_tags, { desc = 'Telescope help tags' })
            require("telescope").setup({
                defaults = {
                    mappings = {
                        i = {
                            ["<esc>"] = actions.close,
                            ["<C-k>"] = actions.preview_scrolling_up,
                            ["<C-j>"] = actions.preview_scrolling_down,
                            ["<C-y>"] = actions.select_default,
                            ["<C-u>"] = false,
                            ["<C-d>"] = false,
                        },
                        n = {
                            ["<C-k>"] = actions.preview_scrolling_up,
                            ["<C-j>"] = actions.preview_scrolling_down,
                            ["<C-u>"] = false,
                            ["<C-d>"] = false,
                        },
                    }
                }
            })
        end
    }
}

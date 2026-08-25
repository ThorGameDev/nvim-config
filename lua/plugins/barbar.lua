return {
    {
        'romgrk/barbar.nvim',
        dependencies = {
            'lewis6991/gitsigns.nvim',     -- OPTIONAL: for git status
            'nvim-tree/nvim-web-devicons', -- OPTIONAL: for file icons
        },
        config = function()
            vim.g.barbar_auto_setup = false
            require("barbar").setup {
                animation = true,
                auto_hide = 1,
                icons = {
                    -- Configure the base icons on the bufferline.
                    -- Valid options to display the buffer index and -number are `true`, 'superscript' and 'subscript'
                    buffer_index = false,
                    buffer_number = false,
                    button = '',
                    -- Enables / disables diagnostic symbols
                    diagnostics = {
                        [vim.diagnostic.severity.ERROR] = { enabled = true, icon = 'ﬀ' },
                        [vim.diagnostic.severity.WARN] = { enabled = false },
                        [vim.diagnostic.severity.INFO] = { enabled = false },
                        [vim.diagnostic.severity.HINT] = { enabled = true },
                    },
                    gitsigns = {
                        added = { enabled = true, icon = '+' },
                        changed = { enabled = true, icon = '~' },
                        deleted = { enabled = true, icon = '-' },
                    },
                    filetype = {
                        -- Sets the icon's highlight group.
                        -- If false, will use nvim-web-devicons colors
                        custom_colors = false,

                        -- Requires `nvim-web-devicons` if `true`
                        enabled = true,
                    },
                    separator = { left = '▎', right = '' },

                    -- If true, add an additional separator at the end of the buffer list
                    separator_at_end = true,

                    -- Configure the icons on the bufferline when modified or pinned.
                    -- Supports all the base icon options.
                    modified = { button = '●' },
                    pinned = { button = '', filename = true },

                    -- Use a preconfigured buffer appearance— can be 'default', 'powerline', or 'slanted'
                    preset = 'default',

                    -- Configure the icons on the bufferline based on the visibility of a buffer.
                    -- Supports all the base icon options, plus `modified` and `pinned`.
                    alternate = { filetype = { enabled = false } },
                    current = { buffer_index = true },
                    inactive = { button = '×' },
                    visible = { modified = { buffer_number = false } },
                },
            }
            local map = vim.api.nvim_set_keymap
            local opts = { noremap = true, silent = true }

            -- Move to previous/next
            map('n', '<A-h>', '<Cmd>BufferPrevious<CR>', opts)
            map('n', '<A-l>', '<Cmd>BufferNext<CR>', opts)

            -- exit the terminal by movement
            map('t', '<A-h>', '<C-\\><C-n><Cmd>BufferPrevious<CR>', opts)
            map('t', '<A-l>', '<C-\\><C-n><Cmd>BufferNext<CR>', opts)

            -- Re-order to previous/next
            map('n', '<A-H>', '<Cmd>BufferMovePrevious<CR>', opts)
            map('n', '<A-L>', '<Cmd>BufferMoveNext<CR>', opts)
            --Do the same in terminal mode
            map('t', '<A-H>', '<Cmd>BufferMovePrevious<CR>', opts)
            map('t', '<A-L>', '<Cmd>BufferMoveNext<CR>', opts)


            for i = 1, 9 do
                map('n', '<A-' .. i .. '>', '<Cmd>BufferGoto ' .. i .. '<CR>', opts)
            end
            map('n', '<A-0>', '<Cmd>BufferLast<CR>', opts)


            -- Pin/unpin buffer
            map('n', '<A-p>', '<Cmd>BufferPin<CR>', opts)

            -- Goto pinned/unpinned buffer
            --                 :BufferGotoPinned
            --                 :BufferGotoUnpinned

            -- Close buffer
            map('n', '<A-c>', '<Cmd>BufferClose<CR>', opts)
            map('n', '<A-C>', '<Cmd>BufferClose!<CR>', opts)

            -- Restore buffer
            map('n', '<A-r>', '<Cmd>BufferRestore<CR>', opts)

            -- Wipeout buffer
            --                 :BufferWipeout

            -- Close commands
            --                 :BufferCloseAllButCurrent
            --                 :BufferCloseAllButPinned
            --                 :BufferCloseAllButCurrentOrPinned
            --                 :BufferCloseBuffersLeft
            --                 :BufferCloseBuffersRight

            -- Magic buffer-picking mode
            map('n', '<C-p>', '<Cmd>BufferPick<CR>', opts)
            map('n', '<C-s-p>', '<Cmd>BufferPickDelete<CR>', opts)

            -- Sort automatically by...
            map('n', '<leader>bb', '<Cmd>BufferOrderByBufferNumber<CR>', opts)
            map('n', '<leader>bn', '<Cmd>BufferOrderByName<CR>', opts)
            map('n', '<leader>bd', '<Cmd>BufferOrderByDirectory<CR>', opts)
            map('n', '<leader>bl', '<Cmd>BufferOrderByLanguage<CR>', opts)
            map('n', '<leader>bw', '<Cmd>BufferOrderByWindowNumber<CR>', opts)

            -- Other:
            -- :BarbarEnable - enables barbar (enabled by default)
            -- :BarbarDisable - very bad command, should never be used
        end,
        version = '^1.0.0', -- optional: only update when a new 1.x version is released
    },
}

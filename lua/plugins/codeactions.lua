return {
    {
        "rachartier/tiny-code-action.nvim",
        event = "LspAttach",
        opts = {
            --- The backend to use, currently only "vim", "delta", "difftastic", "diffsofancy" are supported
            backend = "difftastic",

            -- The picker to use, "telescope", "snacks", "select", "buffer", "fzf-lua" are supported
            -- And it's opts that will be passed at the picker's creation, optional
            --
            -- You can also set `picker = "<picker>"` without any opts.
            picker = "telescope",
            backend_opts = {
                difftastic = {
                    header_lines_to_remove = 1,

                    -- The arguments to pass to difftastic
                    args = {
                        "--color=always",
                        "--display=inline",
                        "--syntax-highlight=on",
                    },
                },
            },

            resolve_timeout = 100, -- Timeout in milliseconds to resolve code actions

            -- Notification settings
            notify = {
                enabled = true, -- Enable/disable all notifications
                on_empty = true, -- Show notification when no code actions are found
            },

            -- Customize how action titles are displayed in the picker
            -- Function receives (action, client) and returns a formatted string
            -- Default: action.title
            format_title = nil,

            -- The icons to use for the code actions
            -- You can add your own icons, you just need to set the exact action's kind of the code action
            -- You can set the highlight like so: { link = "DiagnosticError" } or  like nvim_set_hl ({ fg ..., bg..., bold..., ...})
            signs = {
                quickfix = { "", { link = "DiagnosticWarning" } },
                others = { "", { link = "DiagnosticWarning" } },
                refactor = { "", { link = "DiagnosticInfo" } },
                ["refactor.move"] = { "󰪹", { link = "DiagnosticInfo" } },
                ["refactor.extract"] = { "", { link = "DiagnosticError" } },
                ["source.organizeImports"] = { "", { link = "DiagnosticWarning" } },
                ["source.fixAll"] = { "󰃢", { link = "DiagnosticError" } },
                ["source"] = { "", { link = "DiagnosticError" } },
                ["rename"] = { "󰑕", { link = "DiagnosticWarning" } },
                ["codeAction"] = { "", { link = "DiagnosticWarning" } },
            },
        },
        config = function()
            vim.keymap.set({ "n", "x" }, "<leader>a", function()
                require("tiny-code-action").code_action()
            end, { noremap = true, silent = true, desc = "Code Actions" })
        end
    }
}

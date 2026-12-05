vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

require("config.lazy")

vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.encoding = "utf-8"
--vim.opt.fileformat = "unix"
vim.opt.number = true
vim.opt.relativenumber = true

vim.opt.list = true
vim.opt.listchars = {
    tab = '»·',
    trail = "●",
    nbsp = '␣',
    extends = '❯',
    precedes = '❮',
    leadmultispace = '•·',
}

vim.opt.foldcolumn = "1"
vim.opt.foldlevel = 99
vim.opt.foldlevelstart = 99
vim.opt.foldenable = true
vim.opt.autoindent = true
vim.opt.updatetime = 1000

vim.opt.spelllang = "en_us"
vim.opt.spell = true
vim.opt.hlsearch = true
vim.opt.incsearch = true
vim.opt.wildmenu = true
vim.opt.undodir = vim.fn.expand("~/.local/share/nvim/undo//")
vim.opt.undofile = true
vim.opt.history = 500
vim.opt.cursorline = true

vim.opt.background = "dark"
vim.opt.termguicolors = true

-- Set treesitter folding, highlighting, and indentation
vim.cmd([[syntax enable]])
vim.api.nvim_create_autocmd('FileType', {
    pattern = { '<filetype>' },
    callback = function()
        vim.treesitter.start()
        vim.wo[0][0].foldexpr = 'v:lua.vim.treesitter.foldexpr()'
        vim.wo[0][0].foldmethod = 'expr'
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end,
})

-- Disable spellcheck in the terminal
vim.api.nvim_create_autocmd("TermOpen", {
    pattern = "*",
    command = "setlocal nospell",
})

-- Automatically capture cursor when entering terminal
vim.api.nvim_create_autocmd({ "TermOpen", "BufEnter", "WinEnter" }, {
    pattern = { "term://*", "term://*:*" },
    callback = function()
        if vim.bo.buftype == "terminal" then
            vim.cmd("startinsert")
        end
    end
})

-- Configure diagnostics to prioritize errors
vim.diagnostic.config({
    underline = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "",
            [vim.diagnostic.severity.WARN]  = "",
            [vim.diagnostic.severity.INFO]  = "",
            [vim.diagnostic.severity.HINT]  = "",
        },
--        linehl = {
 --           [vim.diagnostic.severity.ERROR] = 'ErrorMsg',
  --      },
        numhl = {
            [vim.diagnostic.severity.WARN] = 'WarningMsg',
            [vim.diagnostic.severity.ERROR] = 'ErrorMsg',
        },
    },
    update_in_insert = false,
    severity_sort = true,
})

-- Show diagnostic messages on hover
vim.api.nvim_create_autocmd("CursorHold", {
    callback = function()
        vim.diagnostic.open_float(nil, {focus = false})
    end
})

-- GDScript
vim.lsp.config('gdscript', {
  cmd = vim.lsp.rpc.connect('127.0.0.1', 6005),
  filetypes = { 'gd', 'gdscript', 'gdscript3' },
  root_markers = { 'project.godot', '.git' },
})
vim.lsp.enable('gdscript')

-- Switch to english when exiting insert mode
vim.api.nvim_create_autocmd("InsertLeave", {
    pattern = "*",
    callback = function()
        vim.fn.jobstart("fcitx5-remote -s keyboard-us")
    end,
})

local map = vim.api.nvim_set_keymap

-- GDScript Autocomplete

-- space + r to rename a variable
map('n', '<leader>r', '<Cmd>lua vim.lsp.buf.rename()<CR>', { noremap = true, silent = true, desc = "Rename variable"})

-- leader + c to run formatter
map('n', '<leader>c', '<Cmd>lua vim.lsp.buf.format({ async = true })<CR>', { desc = 'Conform. Run formatter' })

-- Open the terminal with space + t
map('n', '<leader>t', '<Cmd>terminal<CR>', { noremap = true, silent = true, desc = "Open the terminal"})

-- Exit the terminal with double escape
map('t', '<Esc><Esc>', '<C-\\><C-n>', {noremap = true})

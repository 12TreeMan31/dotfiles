-- Disable netrw
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

vim.pack.add({
    { src = "https://github.com/neovim/nvim-lspconfig" },
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    { src = "https://github.com/nvim-tree/nvim-web-devicons" },
    { src = "https://github.com/nvim-mini/mini.files" },

    { src = "https://github.com/nyoom-engineering/oxocarbon.nvim" },
    { src = "https://github.com/rebelot/kanagawa.nvim" },

    { src = "https://github.com/saghen/blink.lib" },
    { src = "https://github.com/saghen/blink.cmp" },
})

require("mini.files").setup({
    windows = {
        preview = true,
    },
})

require("gitsigns").setup()

require("nvim-treesitter").setup({
    install_dir = vim.fn.stdpath("data") .. "/site",
})
vim.api.nvim_create_autocmd("FileType", {
    pattern = { "c", "cpp", "lua", "nix", "rust" },
    callback = function(event)
        pcall(vim.treesitter.start, event.buf)
    end,
})

local blink = require("blink.cmp")
blink.build():pwait()
blink.setup({
    keymap = {
        preset = "default",
    },

    appearance = {
        nerd_font_variant = "mono",
    },

    sources = {
        default = { "lsp", "path", "snippets", "buffer" },
    },

    completion = {
        documentation = {
            auto_show = true,
        },
    },

    fuzzy = {
        implementation = "rust",
    },
})

vim.cmd.colorscheme("oxocarbon")
-- vim.cmd.colorscheme("kanagawa-wave")

vim.api.nvim_create_autocmd("LspAttach", {
    callback = function(event)
        if vim.bo[event.buf].filetype == "rust" then
            vim.lsp.inlay_hint.enable(true, {
                bufnr = event.buf,
            })
        end
    end,
})

vim.lsp.enable({
    "rust_analyzer",
    "clangd",
    "nixd",
    "lua_ls",
})

require("config")

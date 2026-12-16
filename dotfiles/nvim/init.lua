-- NvimTree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

require("config")

vim.pack.add{
    { src = 'https://github.com/neovim/nvim-lspconfig' },
    { src = 'https://github.com/nvim-treesitter/nvim-treesitter' },
    { src = 'https://github.com/lewis6991/gitsigns.nvim' },
    { src = 'https://github.com/nvim-tree/nvim-web-devicons' },
    { src = 'https://github.com/nvim-mini/mini.files'},

    { src = 'https://github.com/nyoom-engineering/oxocarbon.nvim' },
    { src = 'https://github.com/rebelot/kanagawa.nvim' },
    { src = 'https://github.com/saghen/blink.lib' },
    { src = 'https://github.com/saghen/blink.cmp' },
}
require('mini.files').setup({
    windows = {
        preview = true,
    },
})

require("blink.cmp").setup({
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
        implementation = "prefer_rust",
    },
})

require("blink.cmp").build():wait()


-- vim.cmd("colorscheme kanagawa-wave")
vim.cmd("colorscheme oxocarbon")

vim.lsp.enable({
	"rust_analyzer",
	"clangd",
    "nixd",
})

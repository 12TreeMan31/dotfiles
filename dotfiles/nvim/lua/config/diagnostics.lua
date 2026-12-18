vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = false,
    severity_sort = true,
    float = {
        border = 'rounded',
        source = 'if_many',
    },
})

vim.api.nvim_set_hl(0, 'DiagnosticError', { fg = '#ff5555' })
vim.api.nvim_set_hl(0, 'DiagnosticWarn', { fg = '#f1c40f' })
vim.api.nvim_set_hl(0, "LspInlayHint", { fg = '#A6E3A1' })

vim.g.mapleader = " "

vim.keymap.set('n', '<leader>f', function()
  vim.lsp.buf.format({ async = true })
end, { desc = 'Format buffer (LSP)' })

vim.keymap.set('n', '<leader>o', function()
    require("mini.files").open()
end, { desc = 'File Expolorer' })

vim.keymap.set('n', '<leader>t', function()
    vim.api.nvim_open_term()
end, {desc = 'Open Terminal'})

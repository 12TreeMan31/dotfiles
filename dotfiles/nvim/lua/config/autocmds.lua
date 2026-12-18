vim.g.mapleader = " "

vim.keymap.set('n', '<leader>f', function()
    vim.lsp.buf.format({ async = true })
end, { desc = 'Format buffer (LSP)' })

vim.keymap.set('n', '<leader>o', function()
    require("mini.files").open()
end, { desc = 'File Expolorer' })

vim.keymap.set('n', '<leader>t', function()
    local buf = vim.api.nvim_create_buf(false, true);
    local w = vim.api.nvim_open_win(buf, true, { split = 'below', win = 0, })
    vim.fn.termopen(vim.o.shell)
    vim.cmd('startinsert')
end, { desc = 'Open Terminal' })

vim.keymap.set('t', '<Esc>', function()
    vim.api.nvim_win_close(0, true)
end, { desc = 'Close terminal window' })

vim.keymap.set('n', '<leader><leader>', function()
    local w = vim.api.nvim_open_win(0, true, { split = 'right', win = 0, })
end, { desc = 'Split and Focus' })

vim.keymap.set('n', 'K', vim.lsp.buf.hover, {
    desc = 'Hover Documentation',
})

vim.keymap.set('n', '<leader>h', '<C-w>h', {
    desc = 'Focus Left Window',
})
vim.keymap.set('n', '<leader>l', '<C-w>l', {
    desc = 'Focus Right Window',
})
vim.keymap.set('n', '<leader>j', '<C-w>j', {
    desc = 'Focus Lower Window',
})
vim.keymap.set('n', '<leader>k', '<C-w>k', {
    desc = 'Focus Upper Window',
})

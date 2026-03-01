vim.api.nvim_create_autocmd('BufEnter', {
    callback = function()
        -- Check if the buffer we just entered is a regular file (not a special buffer)
        if vim.bo.buftype == '' then
            -- Attempt to close Neo-tree. The command is safe even if the tree isn't open.
            vim.cmd 'Neotree close'
        end
    end,
})
-- Highlight when yanking (copying) text
--  Try it with `yap` in normal mode
--  See `:help vim.hl.on_yank()`
vim.api.nvim_create_autocmd('TextYankPost', {
    desc = 'Highlight when yanking (copying) text',
    group = vim.api.nvim_create_augroup('kickstart-highlight-yank', { clear = true }),
    callback = function() vim.hl.on_yank() end,
})

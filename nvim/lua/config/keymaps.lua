-- Movement remapping: hjkl → jkl;
local opts = { noremap = true, silent = true }

-- Modes to apply remapping
local modes = { 'n', 'v', 'o' }

-- Define remappings
local remaps = {
    h = '<Nop>',
    j = 'h',     -- Move left
    k = 'j',     -- Move down
    l = 'k',     -- Move up
    [';'] = 'l', -- Move right
}

-- Apply remappings across modes
for _, mode in ipairs(modes) do
    for new_key, original_key in pairs(remaps) do
        vim.keymap.set(mode, new_key, original_key, opts)
    end
end

vim.g.mapleader = " "
vim.keymap.set("n", "<leader>e", vim.cmd.Ex)

vim.keymap.set("v", "K", ":m '>+1<CR>gv=gv")
vim.keymap.set("v", "L", ":m '<-2<CR>gv=gv")

vim.keymap.set('n', 'n', 'nzz')
vim.keymap.set('n', 'N', 'Nzz')

vim.keymap.set("i", "kk", "<Esc>")
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end)

vim.keymap.set('n', '<leader>|', ':vsplit<CR>')
vim.keymap.set('n', '<leader>-', ':split<CR>')

vim.keymap.set('n', '<A-;>', ':bnext<CR>')
vim.keymap.set('n', '<A-j>', ':bprevious<CR>')

vim.keymap.set('n', '<leader>w', function()
    vim.lsp.buf.format()
    vim.cmd('w!')
end)
vim.keymap.set('n', '<leader>Q', ':q<CR>')
vim.keymap.set('n', '<leader>q', ':bdelete<CR>')

vim.keymap.set('n', '<C-_>', '<C-w>-')
vim.keymap.set('n', '<C-+>', '<C-w>+')
vim.keymap.set('n', '<C->>', '<C-w>>')
vim.keymap.set('n', '<C-<>', '<C-w><')

vim.keymap.set('n', '<A-d>', 'Yp')
vim.keymap.set("n", '<leader>i',
    function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ 0 }), { 0 })
    end)

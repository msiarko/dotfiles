local opts = { silent = true }
local modes = { 'n', 'x', 'o' }

local remaps = {
    h = '<Nop>',
    j = 'h',     -- Move left
    k = 'j',     -- Move down
    l = 'k',     -- Move up
    [';'] = 'l', -- Move right
}

for _, mode in ipairs(modes) do
    for new_key, original_key in pairs(remaps) do
        vim.keymap.set(mode, new_key, original_key, opts)
    end
end

vim.keymap.set("n", "<leader>e", vim.cmd.Ex, { desc = "Open file explorer" })
vim.keymap.set("n", "<leader>qf", function()
    vim.diagnostic.setqflist({ open = true })
end, { desc = "Show diagnostics in quickfix" })

vim.keymap.set("x", "K", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down" })
vim.keymap.set("x", "L", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up" })

vim.keymap.set('n', 'n', 'nzz', { desc = "Next search match (centered)" })
vim.keymap.set('n', 'N', 'Nzz', { desc = "Previous search match (centered)" })

vim.keymap.set("i", "kk", "<Esc>", { desc = "Escape insert mode" })
vim.keymap.set("n", "<leader><leader>", function()
    local ft = vim.bo.filetype
    if ft == 'lua' or ft == 'vim' then
        vim.cmd("source %")
        vim.notify("Sourced " .. vim.fn.expand("%:t"), vim.log.levels.INFO)
    else
        vim.notify("Cannot source filetype: " .. (ft ~= '' and ft or 'none'), vim.log.levels.WARN)
    end
end, { desc = "Source current Lua/Vim file" })

vim.keymap.set('n', '<leader>|', ':vsplit<CR>', { desc = "Split window vertically" })
vim.keymap.set('n', '<leader>-', ':split<CR>', { desc = "Split window horizontally" })

vim.keymap.set('n', '<A-;>', ':bnext<CR>', { desc = "Next buffer" })
vim.keymap.set('n', '<A-j>', ':bprevious<CR>', { desc = "Previous buffer" })

vim.keymap.set('n', '<leader>w', function()
    local clients = vim.lsp.get_clients({ bufnr = 0, method = 'textDocument/formatting' })
    if #clients > 0 then
        vim.lsp.buf.format({ async = false, timeout_ms = 2000 })
    end
    vim.cmd('write')
end, { desc = "Format and save buffer" })
vim.keymap.set('n', '<leader>Q', ':q<CR>', { desc = "Quit editor" })
vim.keymap.set('n', '<leader>q', ':bdelete<CR>', { desc = "Delete buffer" })

vim.keymap.set('n', '<C-_>', '<C-w>-', { desc = "Decrease window height" })
vim.keymap.set('n', '<C-+>', '<C-w>+', { desc = "Increase window height" })
vim.keymap.set('n', '<C->>', '<C-w>>', { desc = "Increase window width" })
vim.keymap.set('n', '<C-<>', '<C-w><', { desc = "Decrease window width" })

vim.keymap.set('n', '<A-d>', 'yyp', { desc = "Duplicate current line down" })
vim.keymap.set("n", '<leader>i', function()
    vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
end, { desc = "Toggle inlay hints" })

vim.keymap.set('n', '<C-w>j', '<C-w>h', { desc = 'Move to left split' })
vim.keymap.set('n', '<C-w>k', '<C-w>j', { desc = 'Move to below split' })
vim.keymap.set('n', '<C-w>l', '<C-w>k', { desc = 'Move to above split' })
vim.keymap.set('n', '<C-w>;', '<C-w>l', { desc = 'Move to right split' })

vim.keymap.set('i', '<CR>', function()
    if vim.fn.pumvisible() ~= 0 and vim.fn.complete_info({ 'selected' }).selected ~= -1 then
        return vim.keycode('<C-y>')
    end
    return require('nvim-autopairs').autopairs_cr()
end, { expr = true, replace_keycodes = false, silent = true, desc = 'Accept completion or newline' })

vim.keymap.set('i', '<Tab>', function()
    if vim.fn.pumvisible() ~= 0 then
        return '<C-n>'
    elseif vim.snippet.active({ direction = 1 }) then
        return '<Cmd>lua vim.snippet.jump(1)<CR>'
    end
    return '<Tab>'
end, { expr = true, silent = true, desc = 'Next completion item or snippet jump' })

vim.keymap.set('i', '<S-Tab>', function()
    if vim.fn.pumvisible() ~= 0 then
        return '<C-p>'
    elseif vim.snippet.active({ direction = -1 }) then
        return '<Cmd>lua vim.snippet.jump(-1)<CR>'
    end
    return '<S-Tab>'
end, { expr = true, silent = true, desc = 'Previous completion item or snippet jump' })

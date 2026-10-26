local opts = { noremap = true, silent = true }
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

vim.keymap.set("v", "K", ":m '>+1<CR>gv=gv", { desc = "Move selected lines down" })
vim.keymap.set("v", "L", ":m '<-2<CR>gv=gv", { desc = "Move selected lines up" })

vim.keymap.set('n', 'n', 'nzz', { desc = "Next search match (centered)" })
vim.keymap.set('n', 'N', 'Nzz', { desc = "Previous search match (centered)" })

vim.keymap.set("i", "kk", "<Esc>", { desc = "Escape insert mode" })
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end, { desc = "Source current file" })

vim.keymap.set('n', '<leader>|', ':vsplit<CR>', { desc = "Split window vertically" })
vim.keymap.set('n', '<leader>-', ':split<CR>', { desc = "Split window horizontally" })

vim.keymap.set('n', '<A-;>', ':bnext<CR>', { desc = "Next buffer" })
vim.keymap.set('n', '<A-j>', ':bprevious<CR>', { desc = "Previous buffer" })

vim.keymap.set('n', '<leader>w', function()
    vim.lsp.buf.format({ async = false })
    vim.cmd('w!')
end, { desc = "Format and force save buffer" })
vim.keymap.set('n', '<leader>Q', ':q<CR>', { desc = "Quit editor" })
vim.keymap.set('n', '<leader>q', ':bdelete<CR>', { desc = "Delete buffer" })

vim.keymap.set('n', '<C-_>', '<C-w>-', { desc = "Decrease window height" })
vim.keymap.set('n', '<C-+>', '<C-w>+', { desc = "Increase window height" })
vim.keymap.set('n', '<C->>', '<C-w>>', { desc = "Increase window width" })
vim.keymap.set('n', '<C-<>', '<C-w><', { desc = "Decrease window width" })

vim.keymap.set('n', '<A-d>', 'yyp', { desc = "Duplicate current line down" })
vim.keymap.set("n", '<leader>i',
    function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = 0 }), { bufnr = 0 })
    end, { desc = "Toggle inlay hints" })


vim.keymap.set('n', '<C-w>j', '<C-w>h', { desc = 'Move to left split' })
vim.keymap.set('n', '<C-w>k', '<C-w>j', { desc = 'Move to below split' })
vim.keymap.set('n', '<C-w>l', '<C-w>k', { desc = 'Move to above split' })
vim.keymap.set('n', '<C-w>;', '<C-w>l', { desc = 'Move to right split' })

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP keymaps and configurations',
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        local buffer = args.buf

        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buffer, silent = true, desc = desc })
        end

        if client and client:supports_method('textDocument/completion') then
            map("i", "<C-Space>", vim.lsp.completion.get, "Trigger Autocompletion")
            vim.keymap.set('i', '<CR>', function()
                if vim.fn.pumvisible() ~= 0 then
                    return vim.keycode('<C-y>')
                end
                return require('nvim-autopairs').autopairs_cr()
            end, { expr = true, replace_keycodes = false, buffer = buffer, silent = true, desc = "Accept Completion" })
        end

        map('n', 'gd', vim.lsp.buf.definition, "Go to definition")
        map('n', 'gD', vim.lsp.buf.type_definition, "Go to type definition")
        map('n', 'gi', vim.lsp.buf.implementation, "Go to implementation")
        map('n', 'gr', vim.lsp.buf.references, "Go to references")
        map('n', 'go', vim.lsp.buf.declaration, "Go to declaration")
        map('n', 'gs', vim.lsp.buf.signature_help, "Show signature help")
        map('n', 'rr', vim.lsp.buf.rename, "Rename symbol")
        vim.keymap.set({ 'n', 'x' }, '<F3>', function()
            vim.lsp.buf.format({ async = true })
        end, { buffer = buffer, silent = true, desc = "Format code" })
        map('n', 'g.', vim.lsp.buf.code_action, "Show code actions")
        vim.keymap.set("n", "K", function()
            vim.lsp.buf.hover({
                focusable = true,
                wrap = true,
            })
        end, { buffer = buffer, silent = true, desc = "LSP hover with rounded border" })
    end
})

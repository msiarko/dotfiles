vim.o.autocomplete = false
vim.o.pumborder = 'rounded'
vim.o.completeopt = 'menu,menuone,noinsert,popup,fuzzy'
vim.o.updatetime = 200
vim.o.winborder = 'rounded'

local kind_icons = {
    Text = "",
    Method = "󰆧",
    Function = "󰊕",
    Constructor = "",
    Field = "󰇽",
    Variable = "󊠑",
    Class = "󱪗",
    Interface = "",
    Module = "",
    Property = "󰜢",
    Unit = "",
    Value = "󰎟",
    Enum = "",
    Keyword = "󰌋",
    Snippet = "",
    Color = "󰏘",
    File = "󰈙",
    Reference = "",
    Folder = "󰉋",
    EnumMember = "",
    Constant = "󰏿",
    Struct = "",
    Event = "",
    Operator = "󰆕",
    TypeParameter = "󰅲",
}

local function truncate(str, max_len)
    if str and #str > max_len then
        return string.sub(str, 1, max_len) .. "…"
    end
    return str or ""
end

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)

        if client and client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, args.buf, {
                autotrigger = true,
                convert = function(item)
                    local kind_name = vim.lsp.protocol.CompletionItemKind[item.kind] or 'Unknown'
                    local icon = kind_icons[kind_name] or "?"

                    return {
                        word = item.label,
                        abbr = string.format("%s %s", icon, truncate(item.label, 15)),
                        kind = "",
                        menu = truncate(item.detail, 50),
                    }
                end,
            })
            vim.keymap.set("i", "<C-Space>", vim.lsp.completion.get, { desc = "Trigger Autocompletion" })
            vim.keymap.set('i', '<CR>', function()
                if vim.fn.pumvisible() ~= 0 then
                    return '<C-y>'
                end
                return '<CR>'
            end, { expr = true })
        end

        vim.keymap.set('n', 'gd', vim.lsp.buf.definition, { desc = "Go to definition" })
        vim.keymap.set('n', 'gD', vim.lsp.buf.type_definition, { desc = "Go to type definition" })
        vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, { desc = "Go to implementation" })
        vim.keymap.set('n', 'gr', vim.lsp.buf.references, { desc = "Go to references" })
        vim.keymap.set('n', 'go', vim.lsp.buf.declaration, { desc = "Go to declaration" })
        vim.keymap.set('n', 'gs', vim.lsp.buf.signature_help, { desc = "Show signature help" })
        vim.keymap.set('n', 'rr', vim.lsp.buf.rename, { desc = "Rename symbol" })
        vim.keymap.set({ 'n', 'x' }, '<F3>', function()
            vim.lsp.buf.format({ async = true })
        end, { desc = "Format code" })
        vim.keymap.set('n', 'g.', vim.lsp.buf.code_action, { desc = "Show code actions" })
        vim.keymap.set("n", "K", function()
            vim.lsp.buf.hover({
                focusable = true,
                wrap = true,
            })
        end, { desc = "LSP hover with rounded border" })
    end
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true
vim.lsp.config('*', {
    capabilities = capabilities,
})

local servers = { 'lua_ls', 'zls', 'rust_analyzer', 'roslyn_ls' }
for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

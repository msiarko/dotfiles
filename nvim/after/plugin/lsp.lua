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
        end
    end
})


local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config('*', {
    capabilities = capabilities,
})

local servers = { 'zls', 'rust_analyzer', 'roslyn_ls', 'fsautocomplete' }
for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

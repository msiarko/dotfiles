vim.o.pumborder = 'rounded'
vim.o.completeopt = 'menu,menuone,noselect,popup,fuzzy'
vim.o.winborder = 'rounded'
vim.o.autocomplete = false
vim.o.complete = '.^5,w^5,b^5,u^5'

-- Remove default gr* LSP mappings so `gr` (references) triggers without timeoutlen delay
pcall(vim.keymap.del, 'n', 'grn')
pcall(vim.keymap.del, { 'n', 'x' }, 'gra')
pcall(vim.keymap.del, 'n', 'grr')
pcall(vim.keymap.del, 'n', 'gri')
pcall(vim.keymap.del, 'n', 'grt')
pcall(vim.keymap.del, 'n', 'grx')

local kind_icons = {
    Text = "",
    Method = "󰆧",
    Function = "󰊕",
    Constructor = "",
    Field = "󰇽",
    Variable = "󰀫",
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
    if str and vim.fn.strchars(str) > max_len then
        return vim.fn.strcharpart(str, 0, max_len) .. "…"
    end
    return str or ""
end

local function should_enable_buffer_autocomplete(bufnr)
    if vim.bo[bufnr].buftype ~= '' then
        return false
    end
    if vim.api.nvim_win_get_config(0).relative ~= '' then
        return false
    end
    return #vim.lsp.get_clients({ bufnr = bufnr, method = 'textDocument/completion' }) == 0
end

local native_ac_group = vim.api.nvim_create_augroup('NativeAutocomplete', { clear = true })
vim.api.nvim_create_autocmd('InsertEnter', {
    group = native_ac_group,
    desc = 'Enable native buffer autocomplete only in normal non-LSP buffers',
    callback = function(args)
        vim.bo[args.buf].autocomplete = should_enable_buffer_autocomplete(args.buf)
    end,
})

local lsp_trigger_timers = {}

local function stop_trigger_timer(bufnr)
    local timer = lsp_trigger_timers[bufnr]
    if timer then
        timer:stop()
        timer:close()
        lsp_trigger_timers[bufnr] = nil
    end
end

local function is_server_trigger_char(bufnr, char)
    for _, c in ipairs(vim.lsp.get_clients({ bufnr = bufnr, method = 'textDocument/completion' })) do
        local provider = c.server_capabilities.completionProvider
        local triggers = provider and provider.triggerCharacters
        if triggers and vim.list_contains(triggers, char) then
            return true
        end
    end
    return false
end

local function setup_lsp_autotrigger(bufnr)
    vim.bo[bufnr].autocomplete = false

    local group = vim.api.nvim_create_augroup('LspAutocomplete_' .. bufnr, { clear = true })

    vim.api.nvim_create_autocmd('InsertCharPre', {
        group = group,
        buffer = bufnr,
        desc = 'Trigger LSP completion while typing identifiers',
        callback = function()
            stop_trigger_timer(bufnr)
            if vim.fn.pumvisible() ~= 0 then
                return
            end

            local char = vim.v.char
            if not char:match('[%a_]') or is_server_trigger_char(bufnr, char) then
                return
            end

            local timer = assert(vim.uv.new_timer())
            lsp_trigger_timers[bufnr] = timer
            timer:start(25, 0, function()
                stop_trigger_timer(bufnr)
                vim.schedule(function()
                    if vim.api.nvim_buf_is_valid(bufnr)
                        and vim.api.nvim_get_current_buf() == bufnr
                        and vim.api.nvim_get_mode().mode == 'i'
                        and vim.fn.pumvisible() == 0
                    then
                        vim.lsp.completion.get()
                    end
                end)
            end)
        end,
    })

    vim.api.nvim_create_autocmd({ 'InsertLeave', 'BufUnload' }, {
        group = group,
        buffer = bufnr,
        callback = function()
            stop_trigger_timer(bufnr)
        end,
    })
end

local lsp_group = vim.api.nvim_create_augroup('UserLspConfig', { clear = true })

vim.api.nvim_create_autocmd('LspAttach', {
    group = lsp_group,
    desc = 'LSP actions and buffer keymaps',
    callback = function(args)
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if not client then
            return
        end

        local buffer = args.buf
        local function map(mode, lhs, rhs, desc)
            vim.keymap.set(mode, lhs, rhs, { buffer = buffer, silent = true, desc = desc })
        end

        if client:supports_method('textDocument/completion') then
            vim.lsp.completion.enable(true, client.id, buffer, {
                autotrigger = true,
                convert = function(item)
                    local kind_name = vim.lsp.protocol.CompletionItemKind[item.kind] or 'Unknown'
                    local icon = kind_icons[kind_name] or "?"

                    return {
                        abbr = string.format("%s %s", icon, truncate(item.label, 15)),
                        kind = kind_name,
                        menu = truncate(item.detail, 50),
                    }
                end,
            })
            setup_lsp_autotrigger(buffer)
            map('i', '<C-Space>', vim.lsp.completion.get, 'Trigger Autocompletion')
        end

        if client:supports_method('textDocument/definition') then
            map('n', 'gd', vim.lsp.buf.definition, 'Go to definition')
        end
        if client:supports_method('textDocument/typeDefinition') then
            map('n', 'gD', vim.lsp.buf.type_definition, 'Go to type definition')
        end
        if client:supports_method('textDocument/implementation') then
            map('n', 'gi', vim.lsp.buf.implementation, 'Go to implementation')
        end
        if client:supports_method('textDocument/references') then
            map('n', 'gr', vim.lsp.buf.references, 'Go to references')
        end
        if client:supports_method('textDocument/declaration') then
            map('n', 'go', vim.lsp.buf.declaration, 'Go to declaration')
        end
        if client:supports_method('textDocument/signatureHelp') then
            map('n', 'gs', vim.lsp.buf.signature_help, 'Show signature help')
        end
        if client:supports_method('textDocument/rename') then
            map('n', 'rr', vim.lsp.buf.rename, 'Rename symbol')
        end
        if client:supports_method('textDocument/formatting') or client:supports_method('textDocument/rangeFormatting') then
            map({ 'n', 'x' }, '<F3>', function()
                vim.lsp.buf.format({ async = true })
            end, 'Format code')
        end
        if client:supports_method('textDocument/codeAction') then
            map('n', 'g.', vim.lsp.buf.code_action, 'Show code actions')
        end
        if client:supports_method('textDocument/hover') then
            map('n', 'K', function()
                vim.lsp.buf.hover({
                    focusable = true,
                    wrap = true,
                })
            end, 'LSP hover with rounded border')
        end
    end,
})

vim.api.nvim_create_autocmd('LspDetach', {
    group = lsp_group,
    desc = 'Clean up LSP autotrigger when last completion LSP detaches',
    callback = function(args)
        local bufnr = args.buf
        if not vim.api.nvim_buf_is_valid(bufnr) then
            return
        end

        local remaining = vim.tbl_filter(function(c)
            return c.id ~= args.data.client_id
        end, vim.lsp.get_clients({ bufnr = bufnr, method = 'textDocument/completion' }))

        if #remaining == 0 then
            stop_trigger_timer(bufnr)
            pcall(vim.api.nvim_del_augroup_by_name, 'LspAutocomplete_' .. bufnr)
        end
    end,
})

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities.textDocument.completion.completionItem.snippetSupport = true

vim.lsp.config('*', {
    capabilities = capabilities,
})

vim.lsp.config("roslyn_ls", {
    filetypes = { "razor", "cs" },
})

local servers = { 'zls', 'roslyn_ls', 'rust_analyzer', 'lua_ls', 'tsc', 'html', 'cssls', 'jsonls' }
for _, server in ipairs(servers) do
    vim.lsp.enable(server)
end

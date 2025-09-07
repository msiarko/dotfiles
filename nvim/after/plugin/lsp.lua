vim.keymap.set('n', 'gl', '<cmd>lua vim.diagnostic.open_float()<cr>')

vim.diagnostic.config({
    virtual_text = true
})

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function(args)
        local opts = {
            buffer = args.buf
        }

        vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
        vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.type_definition()', opts)
        vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
        vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
        -- end
        vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
        vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
        vim.keymap.set('n', 'rr', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
        vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
        vim.keymap.set('n', 'g.', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
    end
})

local ensure_installed = { 'zls', 'lua_ls', 'fsautocomplete', 'marksman', 'taplo', 'lemminx', 'gopls' }

require('mason-lspconfig').setup({
    ensure_installed = ensure_installed,
    automatic_enable = false,
})

require('blink.cmp').setup({
    keymap = {
        preset = 'enter',
        ['<K>'] = {
            function(cmp)
                cmp.show_documentation()
            end
        },
        ['<C-Space>'] = { function(cmp) cmp.show({ providers = { 'lsp' } }) end },
    },
    appearance = {
        nerd_font_variant = 'mono'
    },
    completion = {
        documentation = {
            auto_show = false
        },
        menu = {
            draw = {
                columns = { { 'kind_icon', gap = 1, 'label' } },
            }
        }
    },
    sources = {
        default = { 'lsp', 'buffer', 'path', 'snippets' }
    },
    fuzzy = {
        implementation = "rust",
    },
    signature = { enabled = true }
})

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
lsp_capabilities = vim.tbl_deep_extend('force', lsp_capabilities, require('blink.cmp').get_lsp_capabilities({}, false))
local lsp_config = require('lspconfig')

local merge_table = function(table1, table2)
    for _, value in ipairs(table2) do
        if value ~= nil then
            table1[#table1 + 1] = value
        end
    end
    return table1
end

local split_by_new_line = function(glob)
    local pathes = vim.fn.glob(vim.fn.getcwd() .. '\\' .. glob)
    if pathes == nil then
        return {}
    end
    return vim.split(pathes, '\n', {
        trimempty = true
    })
end

for _, server in ipairs(ensure_installed) do
    if lsp_config[server] then
        lsp_config[server].setup({
            capabilities = lsp_capabilities
        })
    end
end

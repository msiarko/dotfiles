require('blink.cmp').setup({
    keymap = {
        preset = 'enter',
        ['<L>'] = {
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

vim.api.nvim_create_autocmd('LspAttach', {
    desc = 'LSP actions',
    callback = function(args)
        local opts = {
            buffer = args.buf
        }

        vim.keymap.set('n', 'gd', '<cmd>lua vim.lsp.buf.definition()<cr>', opts)
        vim.keymap.set('n', 'gD', '<cmd>lua vim.lsp.buf.type_definition()<cr>', opts)
        vim.keymap.set('n', 'gi', '<cmd>lua vim.lsp.buf.implementation()<cr>', opts)
        vim.keymap.set('n', 'gr', '<cmd>lua vim.lsp.buf.references()<cr>', opts)
        vim.keymap.set('n', 'go', '<cmd>lua vim.lsp.buf.declaration()<cr>', opts)
        vim.keymap.set('n', 'gs', '<cmd>lua vim.lsp.buf.signature_help()<cr>', opts)
        vim.keymap.set('n', 'rr', '<cmd>lua vim.lsp.buf.rename()<cr>', opts)
        vim.keymap.set({ 'n', 'x' }, '<F3>', '<cmd>lua vim.lsp.buf.format({async = true})<cr>', opts)
        vim.keymap.set('n', 'g.', '<cmd>lua vim.lsp.buf.code_action()<cr>', opts)
    end
})

local lsp_capabilities = vim.lsp.protocol.make_client_capabilities()
lsp_capabilities = vim.tbl_deep_extend('force', lsp_capabilities, require('blink.cmp').get_lsp_capabilities({}, false))

vim.lsp.config('*', {
  capabilities = lsp_capabilities,
  root_markers = { '.git' },
})

local servers = { 'lua', 'zls', 'gopls', 'rust_analyzer', 'roslyn' }

for _, server in ipairs(servers) do
    vim.lsp.config(server, {})
end

vim.lsp.enable(servers)

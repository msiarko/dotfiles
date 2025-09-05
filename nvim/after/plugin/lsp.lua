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

        -- local client = assert(vim.lsp.get_client_by_id(args.data.client_id))
        -- if client.name == 'omnisharp' then
        --     vim.keymap.set('n', 'gd', '<cmd>lua require("omnisharp_extended").lsp_definition()<cr>', opts)
        --     vim.keymap.set('n', 'gD', '<cmd>lua require("omnisharp_extended").lsp_type_definition()<cr>', opts)
        --     vim.keymap.set('n', 'gr', '<cmd>lua require("omnisharp_extended").lsp_references()<cr>', opts)
        --     vim.keymap.set('n', 'gi', '<cmd>lua require("omnisharp_extended").lsp_implementation()<cr>', opts)
        -- else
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

local ensure_installed = { 'zls', 'lua_ls', 'fsautocomplete', 'marksman', 'taplo', 'lemminx' }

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
        if server == 'omnisharp' then
            local solutions = split_by_new_line("*.sln")
            local solution_filters = split_by_new_line("*.slnf")
            local paths = merge_table(solutions, {})
            paths = merge_table(paths, solution_filters)

            local result = {}
            for i, line in pairs(paths) do
                result[i] = line
            end

            local has_only_one_sln = #result == 1
            local has_has_more_than_one_sln = #result > 1

            local solution_path = nil
            if has_has_more_than_one_sln then
                vim.ui.select(result, {
                    prompt = 'What solution you would like to work on?',
                    format_item = function(item)
                        return item:match("^.+\\(.+)$")
                    end
                }, function(input)
                    solution_path = input
                end)
            elseif has_only_one_sln then
                solution_path = result[1]
            end

            local omnisharp_bin = vim.fn.stdpath "data" .. "\\mason\\packages\\omnisharp\\OmniSharp.exe"
            local settings = {
                -- RoslynExtensionsOptions = {
                --     enableAnalyzersSupport = true,
                --     enableImportCompletion = true,
                --     enableDecompilationSupport = true,
                --     inlayHintsOptions = {
                --         enableForParameters = true,
                --         forLiteralParameters = true,
                --         forIndexerParameters = true,
                --         forObjectCreationParameters = true,
                --         forOtherParameters = true,
                --         suppressForParametersThatDifferOnlyBySuffix = false,
                --         suppressForParametersThatMatchMethodIntent = false,
                --         suppressForParametersThatMatchArgumentName = false,
                --         enableForTypes = true,
                --         forImplicitVariableTypes = true,
                --         forLambdaParameterTypes = true,
                --         forImplicitObjectCreation = true
                --     }
                -- },
            }
            local util = require('lspconfig/util')
            local cmd = { omnisharp_bin }
            if solution_path ~= nil then
                cmd = { omnisharp_bin, '-s', solution_path }
            end
            lsp_config[server].setup({
                cmd = cmd,
                capabilities = lsp_capabilities,
                root_dir = util.root_pattern('*.sln', '*.csproj'),
                settings = settings,
            })
        else
            lsp_config[server].setup({
                capabilities = lsp_capabilities
            })
        end
    end
end

return {
    -- LSP Support
    'neovim/nvim-lspconfig',
    {
        'williamboman/mason.nvim',
        opts = {
            registries = {
                "github:mason-org/mason-registry",
                "github:Crashdummyy/mason-registry",
            },
        }
    },
    'williamboman/mason-lspconfig.nvim',

    {
        'saghen/blink.cmp',
        dependencies = { 'rafamadriz/friendly-snippets' },
        version = '1.*',
        opts_extend = { "sources.default" }
    },
}

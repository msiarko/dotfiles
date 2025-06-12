return {
    -- LSP Support
    'neovim/nvim-lspconfig',
    {
        'williamboman/mason.nvim',
        opts = {}
    },
    'williamboman/mason-lspconfig.nvim',

    {
        'saghen/blink.cmp',
        dependencies = { 'rafamadriz/friendly-snippets' },
        version = '1.*',
        opts_extend = { "sources.default" }
    },
    'Hoffs/omnisharp-extended-lsp.nvim',
}

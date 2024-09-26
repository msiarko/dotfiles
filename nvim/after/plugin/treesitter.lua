-- local parser_config = require('nvim-treesitter.parsers').get_parser_configs()
-- parser_config.fsharp = {
--    install_info = {
--        url = 'https://github.com/ionide/tree-sitter-fsharp',
--        branch = 'main',
--        files = { 'src/scanner.c', 'src/parser.c' },
--        location = "fsharp"
--    },
--    requires_generate_from_grammar = false,
--    filetype = 'fsharp',
--}

require 'nvim-treesitter.configs'.setup {
    -- A list of parser names, or "all"
    ensure_installed = { "c_sharp", "javascript", "typescript", "regex", "bash", "markdown", "markdown_inline", "lua", "rust", "fsharp", "zig" },

    -- Install parsers synchronously (only applied to `ensure_installed`)
    sync_install = false,

    -- Automatically install missing parsers when entering buffer
    -- Recommendation: set to false if you don't have `tree-sitter` CLI installed locally
    auto_install = true,

    highlight = {
        -- `false` will disable the whole extension
        enable = true,

        -- Setting this to true will run `:h syntax` and tree-sitter at the same time.
        -- Set this to `true` if you depend on 'syntax' being enabled (like for indentation).
        -- Using this option may slow down your editor, and you may see some duplicate highlights.
        -- Instead of true it can also be a list of languages
        additional_vim_regex_highlighting = false,
    },
}

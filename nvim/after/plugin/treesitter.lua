require 'nvim-treesitter.configs'.setup {
    ensure_installed = {
        "c_sharp",
        "bash",
        "vimdoc",
        "lua",
        "zig",
        "rust",
        "json",
        "toml",
        "xml",
    },
    sync_install = false,
    auto_install = true,

    highlight = {
        enable = true,
        additional_vim_regex_highlighting = false,
    },
}

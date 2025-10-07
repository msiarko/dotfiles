require 'nvim-treesitter.configs'.setup {
    ensure_installed = {
        "c_sharp",
        "bash",
        "vimdoc",
        "lua",
        "zig",
        "go",
        "rust",
        "json",
        "gomod",
        "gowork",
        "gotmpl",
        "gosum",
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

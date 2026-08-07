require('nvim-treesitter').install({
    'javascript',
    'zig',
    'vimdoc',
    'json',
    'toml',
    'c_sharp',
    'rust',
    'fsharp'
})

require('nvim-treesitter-textobjects').setup({
    textobjects = {
        select = {
            enable = true,
            lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
            keymaps = {
                -- You can use the capture groups defined in textobjects.scm
                ["af"] = { query = "@function.outer", desc = "around function" },
                ["if"] = { query = "@function.inner", desc = "inside function" },
                ["ac"] = { query = "@class.outer", desc = "around class" },
                ["ic"] = { query = "@class.inner", desc = "inside class" },
                ["aa"] = { query = "@parameter.outer", desc = "around argument/parameter" },
                ["ia"] = { query = "@parameter.inner", desc = "inside argument/parameter" },
            },
        },
        move = {
            enable = true,
            set_jumps = true, -- whether to set jumps in the jumplist
            goto_next_start = {
                ["]m"] = { query = "@function.outer", desc = "Next function start" },
                ["]]"] = { query = "@class.outer", desc = "Next class start" },
            },
            goto_next_end = {
                ["]M"] = { query = "@function.outer", desc = "Next function end" },
                ["]["] = { query = "@class.outer", desc = "Next class end" },
            },
            goto_previous_start = {
                ["[m"] = { query = "@function.outer", desc = "Previous function start" },
                ["[["] = { query = "@class.outer", desc = "Previous class start" },
            },
            goto_previous_end = {
                ["[M"] = { query = "@function.outer", desc = "Previous function end" },
                ["[]"] = { query = "@class.outer", desc = "Previous class end" },
            },
        },
    },
})


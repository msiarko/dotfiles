local ensure_installed = {
    'zig',
    'vimdoc',
    'json',
    'toml',
    'c_sharp',
    'html',
    'typescript',
    'javascript',
}

local missing = vim.tbl_filter(function(lang)
    return #vim.api.nvim_get_runtime_file('parser/' .. lang .. '.*', false) == 0
end, ensure_installed)

if #missing > 0 then
    require('nvim-treesitter').install(missing)
end

local ts_group = vim.api.nvim_create_augroup('TreesitterStart', { clear = true })
vim.api.nvim_create_autocmd('FileType', {
    group = ts_group,
    callback = function(args)
        pcall(vim.treesitter.start, args.buf)
    end,
})

require('nvim-treesitter-textobjects').setup({
    select = {
        lookahead = true, -- Automatically jump forward to textobj, similar to targets.vim
    },
    move = {
        set_jumps = true, -- whether to set jumps in the jumplist
    },
})

local select = require('nvim-treesitter-textobjects.select')
local move = require('nvim-treesitter-textobjects.move')

local select_maps = {
    ["af"] = { query = "@function.outer", desc = "around function" },
    ["if"] = { query = "@function.inner", desc = "inside function" },
    ["ac"] = { query = "@class.outer", desc = "around class" },
    ["ic"] = { query = "@class.inner", desc = "inside class" },
    ["aa"] = { query = "@parameter.outer", desc = "around argument/parameter" },
    ["ia"] = { query = "@parameter.inner", desc = "inside argument/parameter" },
}

for key, map in pairs(select_maps) do
    vim.keymap.set({ "x", "o" }, key, function()
        select.select_textobject(map.query, "textobjects")
    end, { desc = map.desc })
end

local move_maps = {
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
}

for fn_name, maps in pairs(move_maps) do
    for key, map in pairs(maps) do
        vim.keymap.set({ "n", "x", "o" }, key, function()
            move[fn_name](map.query, "textobjects")
        end, { desc = map.desc })
    end
end

local fzf_lua = require('fzf-lua')
vim.keymap.set('n', '<leader>f', fzf_lua.files, {})
vim.keymap.set('n', '<leader>G', function()
    fzf_lua.grep({ search = vim.fn.input("Grep > ") })
end)
vim.keymap.set('n', '<leader>g', fzf_lua.live_grep, {})
vim.keymap.set('n', '<leader>b', fzf_lua.buffers, {})
vim.keymap.set('n', '<leader>t', fzf_lua.tags, {})

require("fzf-lua").setup({
    file_ignore_patterns = {
        ".git\\",
        "node_modules\\",
        "vendor\\",
        "dist\\",
        "build\\",
        "target\\",
        "out\\",
        "obj\\",
        "bin\\",
        "cache\\",
        "logs\\",
        "tmp\\",
        "temp\\",
        "backup\\",
        "%.lock",
        ".idea\\",
        ".zig-cache\\",
    }
})

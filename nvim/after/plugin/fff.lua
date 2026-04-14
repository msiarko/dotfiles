vim.g.fff = {
    prompt = '> ',
    lazy_sync = true, -- start syncing only when the picker is open
    debug = {
        enabled = false,
        show_scores = false,
    },
    layout = {
        prompt_position = 'top',
    },
    preview = {
        enabled = false,
    }
}

vim.keymap.set(
    'n',
    '<leader>f',
    function()
        require('fff').find_files()
    end,
    { desc = 'FFFind files' }
)

vim.keymap.set(
    'n',
    '<leader>g',
    function()
        require('fff').live_grep()
    end,
    { desc = 'FFFind live grep' }
)

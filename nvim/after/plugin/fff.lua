vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == 'fff.nvim' and (kind == 'install' or kind == 'update') then
            if not ev.data.active then vim.cmd.packadd('fff.nvim') end
            require('fff.download').download_or_build_binary()
        end
    end,
})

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
    { desc = 'File search' }
)

vim.keymap.set(
    'n',
    '<leader>g',
    function()
        require('fff').live_grep()
    end,
    { desc = 'Live grep' }
)

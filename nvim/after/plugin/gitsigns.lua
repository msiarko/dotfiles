require('gitsigns').setup({
    on_attach = function(bufnr)
        local gitsigns = require('gitsigns')

        local function map(mode, l, r, desc)
            vim.keymap.set(mode, l, r, { buffer = bufnr, silent = true, desc = desc })
        end

        -- Navigation
        map('n', ']c', function()
            if vim.wo.diff then
                vim.cmd.normal({ ']c', bang = true })
            else
                gitsigns.nav_hunk('next')
            end
        end, 'Next git hunk')

        map('n', '[c', function()
            if vim.wo.diff then
                vim.cmd.normal({ '[c', bang = true })
            else
                gitsigns.nav_hunk('prev')
            end
        end, 'Previous git hunk')

        -- Actions
        map('n', '<leader>js', gitsigns.stage_hunk, 'Stage hunk')
        map('n', '<leader>jr', gitsigns.reset_hunk, 'Reset hunk')

        map('x', '<leader>js', function()
            gitsigns.stage_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, 'Stage selected hunk')

        map('x', '<leader>jr', function()
            gitsigns.reset_hunk({ vim.fn.line('.'), vim.fn.line('v') })
        end, 'Reset selected hunk')

        map('n', '<leader>jS', gitsigns.stage_buffer, 'Stage buffer')
        map('n', '<leader>jR', gitsigns.reset_buffer, 'Reset buffer')
        map('n', '<leader>jp', gitsigns.preview_hunk, 'Preview hunk')
        map('n', '<leader>ji', gitsigns.preview_hunk_inline, 'Preview hunk inline')

        map('n', '<leader>jb', function()
            gitsigns.blame_line({ full = true })
        end, 'Blame line')

        map('n', '<leader>jd', gitsigns.diffthis, 'Diff this')

        map('n', '<leader>jD', function()
            gitsigns.diffthis('~')
        end, 'Diff against ~')

        map('n', '<leader>jQ', function() gitsigns.setqflist('all') end, 'Git hunks to quickfix (all)')
        map('n', '<leader>jq', gitsigns.setqflist, 'Git hunks to quickfix')

        -- Toggles
        map('n', '<leader>tb', gitsigns.toggle_current_line_blame, 'Toggle line blame')
        map('n', '<leader>tw', gitsigns.toggle_word_diff, 'Toggle word diff')

        -- Text object
        map({ 'o', 'x' }, 'ij', gitsigns.select_hunk, 'Select git hunk')
    end,
})

require("nvim-autopairs").setup({
    map_cr = false,
})

-- Integrates autopairs with completion selection
local autopairs_group = vim.api.nvim_create_augroup("AutopairsCompleteDone", { clear = true })
vim.api.nvim_create_autocmd("CompleteDone", {
    group = autopairs_group,
    callback = function()
        if vim.v.event.reason ~= "accept" or vim.snippet.active() then
            return
        end

        local info = vim.fn.complete_info()
        if info.selected == -1 then
            return
        end

        local item = info.items[info.selected + 1]
        if not item then
            return
        end

        local kind = item.kind
        -- If it's a function or a method, automatically append brackets
        if kind == "Function" or kind == "Method" then
            -- check if the cursor is followed by a '('
            local _, col = unpack(vim.api.nvim_win_get_cursor(0))
            local line = vim.api.nvim_get_current_line()
            local next_char = line:sub(col + 1, col + 1)
            if next_char ~= "(" then
                -- Insert brackets and move cursor inside
                vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("()<Left>", true, true, true), "n", true)
            end
        end
    end,
})

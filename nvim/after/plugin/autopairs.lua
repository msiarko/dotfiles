require("nvim-autopairs").setup({})

-- Integrates autopairs with completion selection
vim.api.nvim_create_autocmd("CompleteDone", {

    callback = function()
        local info = vim.fn.complete_info()
        -- Only trigger if autocomplete completed successfully
        if info.selected ~= -1 then
            local item = info.items[info.selected + 1]
            local kind = item.kind
            -- If it's a function or a method, automatically append brackets
            if kind == "Function" or kind == "Method" then
                -- check if the cursor is followed by a '('
                local row, col = unpack(vim.api.nvim_win_get_cursor(0))
                local line = vim.api.nvim_get_current_line()
                local next_char = line:sub(col + 1, col + 1)
                if next_char ~= "(" then
                    -- Insert brackets and move cursor inside
                    vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("()<Left>", true, true, true), "n", true)
                end
            end
        end
    end
})



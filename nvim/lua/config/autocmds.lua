local highlight_yank_group = vim.api.nvim_create_augroup("HighlightYankGroup", { clear = true })
vim.api.nvim_create_autocmd("TextYankPost", {
    group = highlight_yank_group,
    callback = function()
        vim.highlight.on_yank()
    end,
})

local auto_create_dir_group = vim.api.nvim_create_augroup("AutoCreateDir", { clear = true })
vim.api.nvim_create_autocmd({ "BufWritePre" }, {
    group = auto_create_dir_group,
    desc = "Automatically create parent directories on save",
    callback = function(event)
        if event.match:match("^%w%w+:[\\/][\\/]") then return end
        local file = vim.uv.fs_realpath(event.match) or event.match
        vim.fn.mkdir(vim.fn.fnamemodify(file, ":p:h"), "p")
    end,
})

local theme_group = vim.api.nvim_create_augroup("GruvboxMaterialOverrides", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
    group = theme_group,
    pattern = "gruvbox-material",
    callback = function()
        local black = "#000000"

        local popup_groups = {
            "NormalFloat",
            "Pmenu",
            "FloatBorder",
        }

        for _, group in ipairs(popup_groups) do
            local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
            hl.bg = black
            vim.api.nvim_set_hl(0, group, hl)
        end
    end,
})

vim.o.background = "dark"
vim.g.gruvbox_material_transparent_background = 1
vim.g.gruvbox_material_enable_italic = true
vim.g.gruvbox_material_better_performance = 1
vim.g.gruvbox_material_background = 'hard'
vim.cmd.colorscheme('gruvbox-material')

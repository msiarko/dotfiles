local lualine = require("lualine")

local opts = {
    options = {
        icons_enabled = true,
        theme = 'gruvbox-material'
    },
    sections = {
        lualine_a = { 'mode' },
        lualine_b = { 'branch', 'diff', 'diagnostics' },
        lualine_c = { 'lsp_status' },
        lualine_x = {},
        lualine_y = { 'encoding', 'fileformat', 'filetype' },
        lualine_z = { 'location', "os.date('%a %b %d %H:%M')" }
    },
    tabline = {
        lualine_a = { 'buffers' }
    }
}

lualine.setup(opts)

vim.opt.nu = true
vim.opt.relativenumber = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.ignorecase = true
vim.opt.smartcase = true

vim.opt.smartindent = true

vim.opt.wrap = false

vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fs.joinpath(vim.fn.stdpath("data"), "undodir")
vim.opt.undofile = true

vim.opt.hlsearch = false
vim.opt.incsearch = true

vim.opt.termguicolors = true

vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.isfname:append("@-@")

vim.opt.updatetime = 50
vim.opt.listchars = {
    eol = '⤶',
    space = '·',
    trail = '✚',
    extends = '◀',
    precedes = '▶',
    tab = '---'
}
vim.opt.list = true

local signs = {
    Error = " ",
    Warn = " ",
    Hint = "󰌵 ",
    Info = " "
}

local signConf = {
    text = {},
    texthl = {},
    numhl = {},
}

for type, icon in pairs(signs) do
    local severityName = string.upper(type)
    local severity = vim.diagnostic.severity[severityName]
    local hl = "DiagnosticSign" .. type
    signConf.text[severity] = icon
    signConf.texthl[severity] = hl
    signConf.numhl[severity] = hl
end

vim.diagnostic.config({
    signs = signConf,
})

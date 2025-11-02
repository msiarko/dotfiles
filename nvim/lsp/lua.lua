return {
  cmd = { vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", "lua-language-server.cmd") },
  filetypes = { 'lua' },
  root_markers = {
    '.luarc.json',
    '.luarc.jsonc',
    '.luacheckrc',
    '.stylua.toml',
    'stylua.toml',
    'selene.toml',
    'selene.yml',
    '.git',
  },
}

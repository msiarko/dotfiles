return {
  cmd = { vim.fs.joinpath(vim.fn.stdpath("data"), "mason", "bin", "zls.cmd") },
  filetypes = { 'zig', 'zir' },
  root_markers = { 'zls.json', 'build.zig', '.git' },
  workspace_required = false,
}
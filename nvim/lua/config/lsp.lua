vim.lsp.config("clangd", {
  cmd = { "clangd" },
  filetypes = { "c", "cpp", "objc", "objcpp" },
})

vim.lsp.config("nil", {
  cmd = { "nil" },
  filetypes = { "nix" },
})

vim.lsp.config("ols", {
  cmd = { "ols" },
  filetypes = { "odin" },
})

vim.lsp.enable({
  "clangd",
  "nil",
  "ols",
  "lua_ls"
})


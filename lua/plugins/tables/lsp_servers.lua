local servers = {
  clangd = { cmd = { 'clangd' } },
  cmake = {},
  lua_ls = {
    settings = {
      Lua = {
        completion = {
          callSnippet = 'Replace',
        },
      },
    },
  },
  -- cssls = {},
  -- html = {},
  gopls = {},
  pyright = { cmd = { 'pyright-langserver', '--stdio' } },
  omnisharp = {},
  ts_ls = {},
  vue_ls = {},
  -- ts_ls = {},
  -- glsl_analyzer = {},
}

return servers

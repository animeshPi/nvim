require("nvchad.configs.lspconfig").defaults()

-- Configure servers before enabling them.
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      staticcheck = true,

      analyses = {
        unusedparams = true,
        unusedwrite = true,
        shadow = true,
      },

      completeUnimported = true,
      usePlaceholders = true,
    },
  },
})

vim.lsp.config("basedpyright", {
  settings = {
    basedpyright = {
      analysis = {
        typeCheckingMode = "standard",
        autoSearchPaths = true,
        diagnosticMode = "openFilesOnly",
        useLibraryCodeForTypes = true,
      },
    },
  },
})

local servers = {
  "html",
  "cssls",
  "ts_ls",
  "rust_analyzer",
  "basedpyright",
  "gopls",
  "clangd",
  "lua_ls",
  "bashls",
}

vim.lsp.enable(servers)

-- Rounded, non-focusable diagnostic floats.
vim.diagnostic.config {
  float = {
    border = "rounded",
    focusable = false,
  },
}

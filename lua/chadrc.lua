-- This file needs to have same structure as nvconfig.lua
-- https://github.com/NvChad/ui/blob/v3.0/lua/nvconfig.lua
-- Please read that file to know all available options :(

---@type ChadrcConfig
local M = {}

M.base46 = {
  theme = "mountain",
  transparency = true,

  -- hl_override = {
  -- 	Comment = { italic = true },
  -- 	["@comment"] = { italic = true },
  -- },
}

M.mason = {
  pkgs = {
    -- Go
    "gopls",
    "goimports",
    "gofumpt",
    "delve",

    -- Lua
    "lua-language-server",
    "stylua",

    -- Python
    "pyright",
    "ruff",

    -- Rust
    "rust-analyzer",

    -- C / C++
    "clangd",
    "clang-format",

    -- JavaScript / TypeScript
    "typescript-language-server",
    "prettier",

    -- Shell
    "bash-language-server",
    "shfmt",
  },
}

M.ui = {
  telescope = { style = "bordered" },

  statusline = {
    theme = "vscode_colored",
    separator_style = "default",
    order = nil,
    modules = nil,
  },
}
-- M.nvdash = { load_on_startup = true }
-- M.ui = {
--       tabufline = {
--          lazyload = false
--      }
-- }

return M

return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require "configs.conform",
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "github/copilot.vim",
    lazy = false,
    config = function()
      vim.g.copilot_no_tab_map = true
      vim.g.copilot_assume_mapped = true
    end,
  },

  {
    "nvim-tree/nvim-tree.lua",
    opts = function(_, opts)
      opts.filters = opts.filters or {}
      opts.filters.git_ignored = false
    end,
  },

  {
    "lukas-reineke/indent-blankline.nvim",
    event = "User FilePost",
    main = "ibl",
    opts = {
      indent = {
        char = "│",
        tab_char = "│",
        highlight = "IblIndent",
      },
      scope = {
        enabled = true,
        show_start = false,
        show_end = false,
        highlight = "IblScope",
      },
      whitespace = {
        remove_blankline_trail = false,
      },
    },
    config = function(_, opts)
      -- keep NvChad's base46 highlight cache if present
      if vim.g.base46_cache then
        pcall(dofile, vim.g.base46_cache .. "blankline")
      end

      -- dots for leading (indentation) spaces only
      vim.opt.list = true
      vim.opt.listchars = {
        space = "·",
        tab = "│ ",
        trail = " ",
      }

      -- Blend the theme's text color into its background.
      -- amount: 0..1, smaller = closer to background = more subtle
      local function blend(bg, fg, amount)
        local function channel(shift)
          local b = bit.band(bit.rshift(bg, shift), 0xff)
          local f = bit.band(bit.rshift(fg, shift), 0xff)
          return math.floor(b + (f - b) * amount + 0.5)
        end
        return string.format("#%02x%02x%02x", channel(16), channel(8), channel(0))
      end

      local function apply_highlights()
        local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
        local bg = normal.bg or 0x1e222a -- fallback for transparent backgrounds
        local fg = normal.fg or 0xabb2bf

        vim.api.nvim_set_hl(0, "IblIndent", { fg = blend(bg, fg, 0.12), nocombine = true })
        vim.api.nvim_set_hl(0, "IblScope", { fg = blend(bg, fg, 0.25), nocombine = true })
        vim.api.nvim_set_hl(0, "Whitespace", { fg = blend(bg, fg, 0.09) })
      end

      apply_highlights()

      -- re-apply after theme changes (plain colorscheme and NvChad's theme switcher)
      vim.api.nvim_create_autocmd({ "ColorScheme", "User" }, {
        pattern = { "*", "NvChadThemeReload" },
        callback = function()
          vim.schedule(apply_highlights)
        end,
      })

      require("ibl").setup(opts)
    end,
  },

  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gdiffsplit", "Gread", "Gwrite", "Gblame", "Glog" },
    keys = {
      { "<leader>gs", "<cmd>Git<cr>", desc = "Git status" },
      { "<leader>gc", "<cmd>Gwrite<cr>", desc = "Git stage file" },
      { "<leader>gb", "<cmd>Gblame<cr>", desc = "Git blame" },
      { "<leader>gl", "<cmd>Glog<cr>", desc = "Git log" },
      { "<leader>gp", "<cmd>Git pull<cr>", desc = "Git pull" },
      { "<leader>gP", "<cmd>Git push<cr>", desc = "Git push" },
    },
  },

  {
    "folke/noice.nvim",
    event = "VeryLazy",
    opts = {
      lsp = {
        signature = {
          enabled = false,
        },
      },
      views = {
        cmdline_popup = {
          position = {
            row = "31%",
            col = "50%",
          },
        },
      },
    },
    dependencies = {
      "MunifTanjim/nui.nvim",
      {
        "rcarriga/nvim-notify",
        opts = {
          background_colour = "#1e222a",
        },
      },
    },
  },

  { import = "nvchad.blink.lazyspec" },

  {
    "leoluz/nvim-dap-go",
    ft = "go",
    dependencies = {
      "mfussenegger/nvim-dap",
    },
    config = function()
      require("dap-go").setup()
    end,
  },

  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false,
    build = ":TSUpdate",
    dependencies = {
      "neovim-treesitter/treesitter-parser-registry",
    },
    config = function()
      require("nvim-treesitter").setup()

      local parsers = {
        "vim",
        "lua",
        "vimdoc",
        "query",

        -- Go
        "go",
        "gomod",
        "gosum",
        "gowork",
        "gotmpl",

        -- Rust and C/C++
        "rust",
        "c",
        "cpp",

        -- Python
        "python",

        -- Web
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "json",

        -- General
        "bash",
        "yaml",
        "toml",
        "markdown",
        "markdown_inline",
        "regex",
        "diff",
        "dockerfile",
        "gitcommit",
      }

      require("nvim-treesitter").install(parsers)

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(args)
          local bufnr = args.buf
          local filetype = vim.bo[bufnr].filetype

          -- Resolve and load the Tree-sitter parser
          local language = vim.treesitter.language.get_lang(filetype)

          if not language then
            return
          end

          local ok = pcall(vim.treesitter.start, bufnr)

          if not ok then
            return
          end

          -- Configure folding for the window displaying this buffer
          local winid = vim.fn.bufwinid(bufnr)

          if winid == -1 then
            return
          end

          vim.wo[winid].foldmethod = "expr"
          vim.wo[winid].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[winid].foldlevel = 99
        end,
      })
    end,
  },
}

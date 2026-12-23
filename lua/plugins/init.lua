return {
  { -- Parser
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufNewFile", "BufReadPost" },
    config = require("configs.nvim-treesitter"),
  },
  { -- Completion
    "saghen/blink.cmp",
    version = "*",
    dependencies = "rafamadriz/friendly-snippets",
    event = { "CmdLineEnter", "InsertEnter" },
    opts = require("configs.blink"),
  },
  { 
    "folke/snacks.nvim", 
    lazy = false,
    priority = 1000,
    opts = {
      picker = { enabled = false },
      explorer = { enabled = false },
    },
    keys = {
      { "<leader>ff", function() Snacks.picker.smart() end, desc = "Find Files" },
      { "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep Project" },
      { "<leader>fw", function() Snacks.picker.grep_word() end, desc = "Grep Word", mode = { "n", "x" } },
    }
  },
  {
    "stevearc/oil.nvim",
    dependencies = { "nvim-mini/mini.icons", opts = {} },
    lazy = false,
    opts = require("configs.oil"),
  },
  { -- Portable package manager for LSP, DAP, linters, and formatters
    "mason-org/mason.nvim",
    build = ":MasonUpdate",
    cmd = "Mason",
    event = { "BufNewFile", "BufReadPost" },
    opts = require("configs.mason"),
  },

  { -- Configs for LSP
    "neovim/nvim-lspconfig",
    event = { "BufAdd", "BufNewFile", "BufReadPre" },
    config = require("configs.nvim-lspconfig"),
  },
  { -- Linter
    "mfussenegger/nvim-lint",
    event = { "BufNewFile", "BufReadPre", "BufWritePost" },
    config = require("configs.nvim-lint"),
  },

  { -- Formatter
    "stevearc/conform.nvim",
    event = "BufWritePre",
    opts = require("configs.conform"),
  },
}

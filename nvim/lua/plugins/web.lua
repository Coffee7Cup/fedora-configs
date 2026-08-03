return {
  -- LSP Support
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        html = {},
        cssls = {},
        tailwindcss = {}, -- Highly recommended since you use Tailwind
      },
    },
  },

  -- Treesitter (High-performance Highlighting)
  {
    "nvim-treesitter/nvim-treesitter",
    opts = {
      ensure_installed = { "html", "css", "javascript", "svelte" },
    },
  },

  -- Auto-close & Auto-rename (The "Web Dev" essentials)
  {
    "windwp/nvim-ts-autotag",
    opts = {}, -- This uses Treesitter to close tags automatically
  },

  -- Linting & Formatting
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        html = { "prettier" },
        css = { "prettier" },
      },
    },
  },
}

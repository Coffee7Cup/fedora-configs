-- ~/.config/nvim/lua/plugins/explorer.lua
return {
  "folke/snacks.nvim",
  opts = {
    picker = {
      sources = {
        explorer = {
          hidden = true,
          ignored = true,
          auto_close = true,
        },
        files = {
          hidden = true,
          ignored = true,
        },
      },
    },

    explorer = {

      keys = {
        {},
      },
    },
  },
}

-- bootstrap lazy.nvim, LazyVim and your plugins
require("config.lazy")

-- This must come after your require("lazy").setup(...) call
vim.cmd.colorscheme("kanagawa-dragon")

-- Execute visually selected Lua code with <leader>x
vim.keymap.set("v", "<leader>x", ":lua<CR>", { desc = "Execute selected Lua code" })

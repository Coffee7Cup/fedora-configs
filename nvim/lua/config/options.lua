-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here
--
-- Reduce number column width to 3 characters
vim.opt.numberwidth = 1

-- Optional: Reduce signcolumn width to 1 character (default is often 2)
vim.opt.signcolumn = "yes:1"

-- Optional: Customize the statuscolumn if the above doesn't fully resolve the width
-- LazyVim uses a custom statuscolumn; you can override it or tweak its components
vim.opt.statuscolumn = "%l%s"

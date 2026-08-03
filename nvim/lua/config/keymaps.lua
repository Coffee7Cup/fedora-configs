-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("n", "<C-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Next Buffer" })
vim.keymap.set("n", "<C-S-Tab>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Prev Buffer" })

-- Move to end of word with Ctrl + Right
vim.keymap.set("i", "<C-Right>", "<Esc>ea", { desc = "Move to end of word" })
vim.keymap.set("n", "<C-Right>", "e", { desc = "Move to end of word" })

-- Move to start of previous word with Ctrl + Left
vim.keymap.set("i", "<C-Left>", "<Esc>bi", { desc = "Move back a word" })
vim.keymap.set("n", "<C-Left>", "b", { desc = "Move back a word" })

-- File Explorer Toggle/Focus/Close on Ctrl + `
-- vim.keymap.set("n", "<C-`>", function()
--   Snacks.explorer()
-- end, { desc = "Toggle/Focus Snacks Explorer" })

-- Optional: If you want the same behavior in Insert mode
-- vim.keymap.set("i", "<C-`>", function()
--   vim.cmd.stopinsert()
--   Snacks.explorer()
-- end, { desc = "Open Explorer from Insert" })

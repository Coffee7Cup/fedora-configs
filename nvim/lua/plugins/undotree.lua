return {
  "mbbill/undotree",
  cmd = "UndotreeToggle",
  keys = {
    { "<leader>uu", "<cmd>UndotreeToggle<cr>", desc = "Toggle Undo Tree" },
  },
  config = function()
    -- Set window layout to match standard conventions (e.g. diff layout)
    vim.g.undotree_WindowLayout = 1
    -- Use short indicators to save horizontal space
    vim.g.undotree_ShortIndicators = 1
    -- Set the persistent undo directory correctly
    if vim.fn.has("persistent_undo") == 1 then
      local target_path = vim.fn.expand("~/.local/state/nvim/undo")
      if vim.fn.isdirectory(target_path) == 0 then
        vim.fn.mkdir(target_path, "p", 0700)
      end
      vim.opt.undodir = target_path
      vim.opt.undofile = true
    end
  end,
}

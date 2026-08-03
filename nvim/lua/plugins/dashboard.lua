return {
  "folke/snacks.nvim",
  opts = {
    dashboard = {
      preset = {
        header = [[
 ▄██   ▄      ▄████████    ▄████████    ▄█    █▄    
███   ██▄   ███    ███   ███    ███   ███    ███   
███▄▄▄███   ███    ███   ███    █▀    ███    ███   
▀▀▀▀▀▀███   ███    ███   ███         ▄███▄▄▄▄███▄▄ 
▄██   ███ ▀███████████ ▀███████████ ▀▀███▀▀▀▀███▀  
███   ███   ███    ███          ███   ███    ███   
███   ███   ███    ███    ▄█    ███   ███    ███   
 ▀█████▀    ███    █▀   ▄████████▀    ███    █▀    
      ]],
      },
      sections = {
        -- Left pane: YASH header + startup
        { section = "header", pane = 1, padding = 1 },
        { section = "startup", pane = 1 },

        -- Right pane: keys
        { section = "keys", pane = 2, gap = 1, padding = 1 },
      },
    },
  },
}

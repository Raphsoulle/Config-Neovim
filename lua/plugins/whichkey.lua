return {
  "folke/which-key.nvim",
  event = "VeryLazy",
  opts = {
    preset = "modern",
    delay = function(ctx)
      return ctx.plugin and 0 or 200
    end,
    spec = {
      { "<leader>b", group = "Buffer" },
      { "<leader>c", group = "Code" },
      { "<leader>d", group = "Diagnostics" },
      { "<leader>f", group = "Find / Fichier" },
      { "<leader>g", group = "Git" },
      { "<leader>h", group = "Hunk Git" },
      { "<leader>n", group = "No-Op / Aide" },
      { "<leader>r", group = "Refactor / Rename" },
      { "<leader>s", group = "Split" },
      { "<leader>t", group = "Terminal / Tabs" },
      { "<leader>u", group = "Toggle (UI)" },
      { "<leader>x", group = "Quickfix / Trouble" },
    },
  },
  keys = {
    {
      "<leader>?",
      function() require("which-key").show({ global = false }) end,
      desc = "Buffer Keymaps (which-key)",
    },
    {
      "<C-w><Space>",
      function() require("which-key").show({ keys = "<c-w>", loop = true }) end,
      desc = "Window Hydra Mode",
    },
  },
}

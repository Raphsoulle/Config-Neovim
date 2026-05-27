return {
  "folke/trouble.nvim",
  cmd = "Trouble",
  opts = {
    auto_close = false,
    auto_preview = true,
    focus = false,
    follow = true,
    win = {
      type = "split",
      position = "bottom",
      size = { height = 10 },
    },
  },
  keys = {
    { "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>",                        desc = "Diagnostics (Trouble)" },
    { "<leader>xX", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>",           desc = "Diagnostics buffer (Trouble)" },
    { "<leader>cs", "<cmd>Trouble symbols toggle focus=false<CR>",                desc = "Symboles (Trouble)" },
    { "<leader>cl", "<cmd>Trouble lsp toggle focus=false win.position=right<CR>", desc = "LSP refs/defs (Trouble)" },
    { "<leader>xL", "<cmd>Trouble loclist toggle<CR>",                            desc = "Loclist (Trouble)" },
    { "<leader>xQ", "<cmd>Trouble qflist toggle<CR>",                             desc = "Quickfix (Trouble)" },
    { "<leader>xt", "<cmd>Trouble todo toggle<CR>",                               desc = "TODOs (Trouble)" },
  },
}

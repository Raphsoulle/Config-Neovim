return {
  "lukas-reineke/indent-blankline.nvim",
  event = { "BufReadPost", "BufNewFile" },
  main = "ibl",
  opts = {
    indent = {
      char = "│",
      tab_char = "│",
    },
    scope = {
      enabled = true,
      show_start = false,
      show_end = false,
      include = {
        node_type = {
          ["*"] = {
            "class", "function", "method", "block", "list_literal",
            "selector", "^if", "^table", "if_statement", "while", "for",
          },
        },
      },
    },
    exclude = {
      filetypes = {
        "help", "alpha", "dashboard", "neo-tree", "Trouble", "trouble", "lazy",
        "mason", "notify", "toggleterm", "lazyterm", "lspinfo", "checkhealth",
        "TelescopePrompt", "TelescopeResults",
      },
    },
  },
}

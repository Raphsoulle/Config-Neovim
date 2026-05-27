-- Quelques modules mini.nvim utiles et légers
return {
  -- Fermeture intelligente de buffer (préserve la fenêtre)
  {
    "echasnovski/mini.bufremove",
    version = "*",
    keys = {
      {
        "<leader>bx",
        function() require("mini.bufremove").delete(0, false) end,
        desc = "Fermer buffer (garde la fenêtre)",
      },
      {
        "<leader>bX",
        function() require("mini.bufremove").delete(0, true) end,
        desc = "Fermer buffer (force)",
      },
    },
  },

  -- Améliore les textobjects a/i (a", a(, etc.) avec lookahead, treesitter, etc.
  {
    "echasnovski/mini.ai",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-treesitter/nvim-treesitter-textobjects" },
    opts = function()
      local ai = require("mini.ai")
      return {
        n_lines = 500,
        custom_textobjects = {
          o = ai.gen_spec.treesitter({
            a = { "@block.outer", "@conditional.outer", "@loop.outer" },
            i = { "@block.inner", "@conditional.inner", "@loop.inner" },
          }),
          f = ai.gen_spec.treesitter({ a = "@function.outer", i = "@function.inner" }),
          c = ai.gen_spec.treesitter({ a = "@class.outer", i = "@class.inner" }),
          t = { "<([%p%w]-)%f[^<%w][^<>]->.-</%1>", "^<.->().*()</[^/]->$" },
        },
      }
    end,
  },
}

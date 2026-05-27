return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    event = { "BufReadPost", "BufNewFile", "BufWritePre" },
    dependencies = {
      "nvim-treesitter/nvim-treesitter-textobjects",
    },
    cmd = { "TSUpdateSync", "TSUpdate", "TSInstall" },
    config = function()
      require("nvim-treesitter.configs").setup({
        -- langages installés automatiquement
        ensure_installed = {
          "bash",
          "c",
          "cmake",
          "cpp",
          "css",
          "diff",
          "dockerfile",
          "elm",
          "gitcommit",
          "gitignore",
          "go",
          "gomod",
          "gosum",
          "graphql",
          "html",
          "ini",
          "java",
          "javascript",
          "jsdoc",
          "json",
          "jsonc",
          "lua",
          "luadoc",
          "luap",
          "make",
          "markdown",
          "markdown_inline",
          "php",
          "python",
          "query",
          "regex",
          "ruby",
          "rust",
          "scss",
          "sql",
          "svelte",
          "toml",
          "tsx",
          "typescript",
          "vim",
          "vimdoc",
          "vue",
          "xml",
          "yaml",
        },

        -- auto_install=false évite les erreurs quand tree-sitter CLI manque
        -- pour installer un langage non listé : :TSInstall <lang>
        auto_install = false,
        sync_install = false,
        ignore_install = { "swift" },

        highlight = {
          enable = true,
          additional_vim_regex_highlighting = false,
        },

        indent = {
          enable = true,
          -- python a une indentation buggée en treesitter, on laisse vim s'en occuper
          disable = { "python", "yaml" },
        },

        incremental_selection = {
          enable = true,
          keymaps = {
            init_selection = "<C-space>",
            node_incremental = "<C-space>",
            scope_incremental = false,
            node_decremental = "<bs>",
          },
        },

        textobjects = {
          select = {
            enable = true,
            lookahead = true,
            keymaps = {
              ["af"] = { query = "@function.outer", desc = "Fonction (extérieur)" },
              ["if"] = { query = "@function.inner", desc = "Fonction (intérieur)" },
              ["ac"] = { query = "@class.outer", desc = "Classe (extérieur)" },
              ["ic"] = { query = "@class.inner", desc = "Classe (intérieur)" },
              ["aa"] = { query = "@parameter.outer", desc = "Argument (extérieur)" },
              ["ia"] = { query = "@parameter.inner", desc = "Argument (intérieur)" },
              ["al"] = { query = "@loop.outer", desc = "Boucle (extérieur)" },
              ["il"] = { query = "@loop.inner", desc = "Boucle (intérieur)" },
              ["ai"] = { query = "@conditional.outer", desc = "Condition (extérieur)" },
              ["ii"] = { query = "@conditional.inner", desc = "Condition (intérieur)" },
              ["a/"] = { query = "@comment.outer", desc = "Commentaire" },
            },
          },
          move = {
            enable = true,
            set_jumps = true,
            goto_next_start = {
              ["]f"] = { query = "@function.outer", desc = "Fonction suivante" },
              ["]c"] = { query = "@class.outer", desc = "Classe suivante" },
              ["]a"] = { query = "@parameter.inner", desc = "Argument suivant" },
            },
            goto_next_end = {
              ["]F"] = { query = "@function.outer", desc = "Fin fonction suivante" },
              ["]C"] = { query = "@class.outer", desc = "Fin classe suivante" },
            },
            goto_previous_start = {
              ["[f"] = { query = "@function.outer", desc = "Fonction précédente" },
              ["[c"] = { query = "@class.outer", desc = "Classe précédente" },
              ["[a"] = { query = "@parameter.inner", desc = "Argument précédent" },
            },
            goto_previous_end = {
              ["[F"] = { query = "@function.outer", desc = "Fin fonction précédente" },
              ["[C"] = { query = "@class.outer", desc = "Fin classe précédente" },
            },
          },
          swap = {
            enable = true,
            swap_next = {
              ["<A-,>"] = { query = "@parameter.inner", desc = "Échange avec argument suivant" },
            },
            swap_previous = {
              ["<A-;>"] = { query = "@parameter.inner", desc = "Échange avec argument précédent" },
            },
          },
        },
      })
    end,
  },
}

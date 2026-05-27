return {
  "nvim-telescope/telescope.nvim",
  branch = "0.1.x",
  cmd = "Telescope",
  dependencies = {
    "nvim-lua/plenary.nvim",
    { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
    "nvim-telescope/telescope-ui-select.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<leader>ff", "<cmd>Telescope find_files<CR>",                desc = "Trouver fichiers" },
    { "<leader>fF", "<cmd>Telescope find_files hidden=true<CR>",    desc = "Trouver fichiers (cachés)" },
    { "<leader>fg", "<cmd>Telescope live_grep<CR>",                 desc = "Recherche dans le contenu" },
    { "<leader>fb", "<cmd>Telescope buffers sort_mru=true<CR>",     desc = "Buffers" },
    { "<leader>fr", "<cmd>Telescope oldfiles<CR>",                  desc = "Fichiers récents" },
    { "<leader>fx", "<cmd>Telescope grep_string<CR>",               desc = "Mot sous le curseur" },
    { "<leader>fh", "<cmd>Telescope help_tags<CR>",                 desc = "Aide" },
    { "<leader>fk", "<cmd>Telescope keymaps<CR>",                   desc = "Keymaps" },
    { "<leader>fc", "<cmd>Telescope commands<CR>",                  desc = "Commandes" },
    { "<leader>fd", "<cmd>Telescope diagnostics<CR>",               desc = "Diagnostics workspace" },
    { "<leader>fs", "<cmd>Telescope lsp_document_symbols<CR>",      desc = "Symboles du document" },
    { "<leader>fS", "<cmd>Telescope lsp_workspace_symbols<CR>",     desc = "Symboles du workspace" },
    { "<leader>fm", "<cmd>Telescope marks<CR>",                     desc = "Marks" },
    { "<leader>fR", "<cmd>Telescope registers<CR>",                 desc = "Registres" },
    { "<leader>fz", "<cmd>Telescope current_buffer_fuzzy_find<CR>", desc = "Recherche dans buffer" },
    { "<leader>f/", "<cmd>Telescope search_history<CR>",            desc = "Historique de recherche" },
    { "<leader>f:", "<cmd>Telescope command_history<CR>",           desc = "Historique de commandes" },
    { "<leader>gc", "<cmd>Telescope git_commits<CR>",               desc = "Git commits" },
    { "<leader>gs", "<cmd>Telescope git_status<CR>",                desc = "Git status" },
    { "<leader>gb", "<cmd>Telescope git_branches<CR>",              desc = "Git branches" },
  },
  config = function()
    local telescope = require("telescope")
    local actions = require("telescope.actions")

    telescope.setup({
      defaults = {
        prompt_prefix = "   ",
        selection_caret = " ",
        path_display = { "truncate" },
        sorting_strategy = "ascending",
        layout_config = {
          horizontal = {
            prompt_position = "top",
            preview_width = 0.55,
          },
          width = 0.87,
          height = 0.80,
        },
        file_ignore_patterns = {
          "%.git/", "node_modules/", "%.venv/", "__pycache__/",
          "target/", "build/", "dist/", "%.lock", "%.min%.js",
        },
        mappings = {
          i = {
            ["<C-j>"] = actions.move_selection_next,
            ["<C-k>"] = actions.move_selection_previous,
            ["<C-q>"] = actions.send_to_qflist + actions.open_qflist,
            ["<Esc>"] = actions.close,
          },
          n = {
            ["q"] = actions.close,
          },
        },
      },
      pickers = {
        find_files = {
          hidden = false,
          find_command = {
            "rg", "--files", "--hidden", "--glob", "!**/.git/*",
          },
        },
        live_grep = {
          additional_args = function()
            return { "--hidden", "--glob", "!**/.git/*" }
          end,
        },
        buffers = {
          mappings = {
            i = { ["<C-d>"] = actions.delete_buffer },
            n = { ["d"] = actions.delete_buffer },
          },
        },
      },
      extensions = {
        ["ui-select"] = {
          require("telescope.themes").get_dropdown({}),
        },
      },
    })

    pcall(telescope.load_extension, "fzf")
    pcall(telescope.load_extension, "ui-select")
  end,
}

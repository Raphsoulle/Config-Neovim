return {
  "nvim-tree/nvim-tree.lua",
  version = "*",
  cmd = { "NvimTreeToggle", "NvimTreeFindFileToggle", "NvimTreeOpen" },
  keys = {
    { "<leader>e", "<cmd>NvimTreeFindFileToggle<CR>", desc = "Explorateur (fichier courant)" },
    { "<leader>E", "<cmd>NvimTreeToggle<CR>",         desc = "Explorateur (racine)" },
  },
  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },
  opts = {
    sort = { sorter = "name" },
    hijack_cursor = true,
    update_focused_file = {
      enable = true,
      update_root = false,
    },
    view = {
      width = 35,
      side = "left",
      preserve_window_proportions = true,
      signcolumn = "yes",
    },
    renderer = {
      group_empty = true,
      highlight_git = true,
      highlight_diagnostics = true,
      highlight_modified = "icon",
      indent_markers = {
        enable = true,
        icons = { corner = "└", edge = "│", item = "│", bottom = "─", none = " " },
      },
      icons = {
        git_placement = "before",
        diagnostics_placement = "signcolumn",
        modified_placement = "after",
        glyphs = {
          default = "",
          symlink = "",
          folder = {
            arrow_closed = "",
            arrow_open = "",
            default = "",
            open = "",
            empty = "",
            empty_open = "",
            symlink = "",
          },
          git = {
            unstaged = "✗",
            staged = "✓",
            unmerged = "",
            renamed = "➜",
            untracked = "★",
            deleted = "",
            ignored = "◌",
          },
        },
      },
    },
    diagnostics = {
      enable = true,
      show_on_dirs = true,
      icons = {
        hint = "󰌵",
        info = "",
        warning = "",
        error = "",
      },
    },
    git = {
      enable = true,
      ignore = false,
      timeout = 400,
    },
    modified = {
      enable = true,
      show_on_dirs = true,
    },
    actions = {
      open_file = {
        quit_on_open = false,
        resize_window = true,
        window_picker = { enable = true },
      },
      change_dir = {
        enable = true,
        global = false,
        restrict_above_cwd = false,
      },
    },
    filters = {
      dotfiles = false,
      git_ignored = false,
      custom = { "^\\.git$", "^node_modules$", "^\\.DS_Store$" },
    },
    live_filter = {
      prefix = "[FILTER]: ",
      always_show_folders = false,
    },
    filesystem_watchers = {
      enable = true,
      debounce_delay = 50,
      ignore_dirs = { "/.ccls-cache", "/build", "/node_modules", "/target" },
    },
  },
}

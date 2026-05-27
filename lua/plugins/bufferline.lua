return {
  "akinsho/bufferline.nvim",
  event = "VeryLazy",
  dependencies = { "nvim-tree/nvim-web-devicons" },
  version = "*",
  keys = {
    { "<leader>bp", "<cmd>BufferLineTogglePin<CR>",            desc = "Épingler buffer" },
    { "<leader>bP", "<cmd>BufferLineGroupClose ungrouped<CR>", desc = "Fermer non-épinglés" },
    { "[b",         "<cmd>BufferLineCyclePrev<CR>",            desc = "Buffer précédent" },
    { "]b",         "<cmd>BufferLineCycleNext<CR>",            desc = "Buffer suivant" },
    { "[B",         "<cmd>BufferLineMovePrev<CR>",             desc = "Déplacer buffer ←" },
    { "]B",         "<cmd>BufferLineMoveNext<CR>",             desc = "Déplacer buffer →" },
  },
  opts = {
    options = {
      mode = "buffers",
      themable = true,
      numbers = "none",
      close_command = "bdelete! %d",
      right_mouse_command = "bdelete! %d",
      diagnostics = "nvim_lsp",
      diagnostics_indicator = function(_, _, diag)
        local icons = { error = " ", warning = " ", info = " ", hint = "󰌵 " }
        local ret = (diag.error and icons.error .. diag.error .. " " or "")
          .. (diag.warning and icons.warning .. diag.warning or "")
        return vim.trim(ret)
      end,
      separator_style = "slant",
      offsets = {
        {
          filetype = "NvimTree",
          text = "  Explorateur",
          text_align = "left",
          separator = true,
          highlight = "Directory",
        },
      },
      show_buffer_close_icons = true,
      show_close_icon = false,
      color_icons = true,
      always_show_bufferline = false,
      hover = {
        enabled = true,
        delay = 200,
        reveal = { "close" },
      },
    },
  },
  config = function(_, opts)
    require("bufferline").setup(opts)
    -- Rafraîchit la barre quand on supprime un buffer
    vim.api.nvim_create_autocmd({ "BufAdd", "BufDelete" }, {
      callback = function()
        vim.schedule(function()
          pcall(nvim_bufferline)
        end)
      end,
    })
  end,
}

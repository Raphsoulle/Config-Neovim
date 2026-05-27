return {
  "okuuva/auto-save.nvim",
  event = { "InsertEnter", "TextChanged" },
  cmd = "ASToggle",
  keys = {
    { "<leader>ua", "<cmd>ASToggle<CR>", desc = "Toggle auto-save" },
  },
  opts = {
    enabled = true,
    trigger_events = {
      immediate_save = { "BufLeave", "FocusLost" },
      defer_save = { "InsertLeave", "TextChanged" },
      cancel_deferred_save = { "InsertEnter" },
    },
    -- ne pas sauvegarder les buffers non modifiables ou spéciaux
    condition = function(buf)
      local fn = vim.fn
      local utils = require("auto-save.utils.data")
      if
        fn.getbufvar(buf, "&modifiable") == 1
        and utils.not_in(fn.getbufvar(buf, "&filetype"), { "neo-tree", "nvim-tree", "lazy", "mason" })
      then
        return true
      end
      return false
    end,
    write_all_buffers = false,
    debounce_delay = 1000,
    noautocmd = false,
    -- pas de notification visuelle (noice.nvim gère déjà les messages)
    execution_message = {
      enabled = false,
    },
  },
}

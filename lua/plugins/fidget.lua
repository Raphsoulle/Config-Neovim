return {
  "j-hui/fidget.nvim",
  event = "LspAttach",
  opts = {
    progress = {
      poll_rate = 0,
      suppress_on_insert = false,
      ignore_done_already = false,
      ignore_empty_message = false,
      display = {
        render_limit = 16,
        done_ttl = 3,
        done_icon = "✔",
        progress_icon = { pattern = "dots", period = 1 },
        progress_style = "WarningMsg",
        group_style = "Title",
        icon_style = "Question",
        priority = 30,
      },
    },
    notification = {
      override_vim_notify = false, -- on garde nvim-notify configuré par noice.nvim
      window = {
        winblend = 0,
        border = "rounded",
        max_width = 60,
      },
    },
  },
}

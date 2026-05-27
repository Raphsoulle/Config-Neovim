return {
  "stevearc/conform.nvim",
  event = { "BufReadPre", "BufNewFile" },
  cmd = { "ConformInfo" },
  keys = {
    {
      "<leader>F",
      function()
        require("conform").format({ async = true, lsp_fallback = true })
      end,
      mode = { "n", "v" },
      desc = "Formate le buffer / la sélection",
    },
  },
  opts = {
    formatters_by_ft = {
      bash = { "shfmt" },
      c = { "clang-format" },
      cpp = { "clang-format" },
      css = { "prettierd", "prettier", stop_after_first = true },
      elm = { "elm_format" },
      go = { "goimports", "gofumpt" },
      graphql = { "prettierd", "prettier", stop_after_first = true },
      html = { "prettierd", "prettier", stop_after_first = true },
      java = { "google-java-format" },
      javascript = { "prettierd", "prettier", stop_after_first = true },
      javascriptreact = { "prettierd", "prettier", stop_after_first = true },
      json = { "prettierd", "prettier", stop_after_first = true },
      jsonc = { "prettierd", "prettier", stop_after_first = true },
      liquid = { "prettierd", "prettier", stop_after_first = true },
      lua = { "stylua" },
      markdown = { "prettierd", "prettier", stop_after_first = true },
      python = { "ruff_fix", "ruff_format", "ruff_organize_imports" },
      rust = { "rustfmt", lsp_format = "fallback" },
      scss = { "prettierd", "prettier", stop_after_first = true },
      sh = { "shfmt" },
      sql = { "sql-formatter" },
      svelte = { "prettierd", "prettier", stop_after_first = true },
      toml = { "taplo" },
      typescript = { "prettierd", "prettier", stop_after_first = true },
      typescriptreact = { "prettierd", "prettier", stop_after_first = true },
      vue = { "prettierd", "prettier", stop_after_first = true },
      yaml = { "prettierd", "prettier", stop_after_first = true },
      zsh = { "shfmt" },
    },

    formatters = {
      shfmt = {
        prepend_args = { "-i", "2", "-ci" },
      },
    },

    -- Format on save, mais skip dans certains cas
    format_on_save = function(bufnr)
      -- Désactivé par buffer (commande :FormatDisable / :FormatEnable)
      if vim.b[bufnr].disable_autoformat or vim.g.disable_autoformat then
        return
      end
      -- Skip c/cpp (souvent géré par .clang-format dans le projet)
      local ft = vim.bo[bufnr].filetype
      if ft == "c" or ft == "cpp" then
        return nil
      end
      return {
        lsp_fallback = true,
        async = false,
        timeout_ms = 1000,
      }
    end,

    notify_on_error = true,
  },

  init = function()
    -- Permet de désactiver l'auto-format via :FormatDisable / :FormatEnable
    vim.api.nvim_create_user_command("FormatDisable", function(args)
      if args.bang then
        vim.b.disable_autoformat = true
      else
        vim.g.disable_autoformat = true
      end
    end, {
      desc = "Désactive l'auto-format (! pour le buffer courant)",
      bang = true,
    })

    vim.api.nvim_create_user_command("FormatEnable", function()
      vim.b.disable_autoformat = false
      vim.g.disable_autoformat = false
    end, { desc = "Réactive l'auto-format" })
  end,
}

return {
  "mfussenegger/nvim-lint",
  event = { "BufReadPre", "BufNewFile" },
  config = function()
    local lint = require("lint")

    -- Linters par filetype.
    -- Note: les diagnostics LSP (clangd, pyright, ts_ls, etc.) coexistent avec ces linters.
    --       Les linters ci-dessous apportent des vérifications SUPPLÉMENTAIRES.
    lint.linters_by_ft = {
      -- Shell
      bash = { "shellcheck" },
      sh = { "shellcheck" },
      zsh = { "shellcheck" },

      -- C / C++ (en plus de clangd)
      c = { "cppcheck" },
      cpp = { "cppcheck" },

      -- Conteneurs
      dockerfile = { "hadolint" },

      -- Web / data
      json = { "jsonlint" },
      yaml = { "yamllint" },
      markdown = { "markdownlint" },

      -- JavaScript / TypeScript (en plus de ts_ls)
      javascript = { "eslint_d" },
      javascriptreact = { "eslint_d" },
      typescript = { "eslint_d" },
      typescriptreact = { "eslint_d" },
      svelte = { "eslint_d" },
      vue = { "eslint_d" },

      -- Python (en plus de pyright/ruff)
      python = { "mypy" },

      -- Lua (en plus de lua_ls)
      lua = { "selene" },

      -- Vim script
      vim = { "vint" },

      -- Go (en plus de gopls)
      go = { "golangcilint" },

      -- Rust : clippy est déjà déclenché par rust-analyzer

      -- Configurations
      gitcommit = { "commitlint" },
    }

    ------------------------------------------------------------
    -- Personnalisation des arguments des linters
    ------------------------------------------------------------
    -- cppcheck : niveau de vérification raisonnable, ignore les manquants
    lint.linters.cppcheck.args = {
      "--enable=warning,style,performance,portability",
      "--inline-suppr",
      "--suppress=missingIncludeSystem",
      "--quiet",
      "--template={file}:{line}:{column}: {severity}: {message} [{id}]",
    }

    ------------------------------------------------------------
    -- Déclenchement : ouverture, écriture, et sortie du mode insertion
    ------------------------------------------------------------
    local lint_augroup = vim.api.nvim_create_augroup("rapha_nvim_lint", { clear = true })

    -- Sortie d'insertion : vérification immédiate du code
    vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave", "TextChanged" }, {
      group = lint_augroup,
      callback = function()
        -- Skip les buffers non-fichiers (terminal, help, etc.)
        if vim.bo.buftype ~= "" then return end
        -- Skip si aucun linter n'est configuré pour ce filetype
        local ft = vim.bo.filetype
        if not lint.linters_by_ft[ft] then return end

        -- Filtre les linters disponibles pour éviter les erreurs "X is not executable"
        local linters = {}
        for _, name in ipairs(lint.linters_by_ft[ft]) do
          local linter = lint.linters[name]
          local cmd = type(linter) == "table" and linter.cmd or nil
          if cmd and vim.fn.executable(cmd) == 1 then
            table.insert(linters, name)
          end
        end

        if #linters > 0 then
          lint.try_lint(linters)
        end
      end,
    })

    -- Commande manuelle pour relancer les linters
    vim.keymap.set("n", "<leader>cL", function()
      lint.try_lint()
    end, { desc = "Lance les linters manuellement" })

    -- Affiche les linters actifs pour le filetype courant
    vim.api.nvim_create_user_command("LintInfo", function()
      local ft = vim.bo.filetype
      local configured = lint.linters_by_ft[ft] or {}
      print(string.format("Filetype: %s", ft))
      print(string.format("Configurés: %s", table.concat(configured, ", ")))
      local available = {}
      for _, name in ipairs(configured) do
        local linter = lint.linters[name]
        local cmd = type(linter) == "table" and linter.cmd or nil
        if cmd and vim.fn.executable(cmd) == 1 then
          table.insert(available, name)
        end
      end
      print(string.format("Disponibles: %s", #available > 0 and table.concat(available, ", ") or "(aucun)"))
    end, {})
  end,
}

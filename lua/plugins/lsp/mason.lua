-- Vérifie qu'un exécutable est dans le PATH
local function has(exec)
  return vim.fn.executable(exec) == 1
end

-- Liste les LSP à installer, filtrés selon les outils système disponibles.
-- (Mason a besoin du compilateur natif pour certains serveurs : Go pour gopls,
--  Elm pour elmls, etc. On évite ainsi les échecs d'installation.)
local function lsp_servers()
  local servers = {
    "bashls",        -- Bash (node)
    "clangd",        -- C / C++ (binaire)
    "cssls",         -- CSS (node)
    "dockerls",      -- Dockerfile (node)
    "docker_compose_language_service",
    "graphql",       -- GraphQL (node)
    "html",          -- HTML (node)
    "jsonls",        -- JSON (node)
    "lua_ls",        -- Lua (binaire)
    "marksman",      -- Markdown (binaire)
    "pyright",       -- Python (node)
    "ruff",          -- Python lint/format (binaire)
    "sqlls",         -- SQL (node)
    "svelte",        -- Svelte (node)
    "taplo",         -- TOML (binaire)
    "ts_ls",         -- TypeScript / JavaScript (node)
    "yamlls",        -- YAML (node)
  }

  if has("rustc") or has("cargo") then
    table.insert(servers, "rust_analyzer")
  end
  if has("go") then
    table.insert(servers, "gopls")
  end
  if has("elm") then
    table.insert(servers, "elmls")
  end

  return servers
end

local function tools_to_install()
  local tools = {
    -- formatters
    "stylua",
    "prettier",
    "prettierd",
    "shfmt",
    "black",
    "isort",
    "clang-format",
    "sql-formatter",

    -- linters (déclenchés par nvim-lint sur InsertLeave)
    "shellcheck",
    "hadolint",
    "markdownlint",
    "yamllint",
    "jsonlint",
    "eslint_d",
    "cppcheck",     -- C/C++
    "selene",       -- Lua
    "mypy",         -- Python
    "vint",         -- Vim script

    -- debug adapters
    "codelldb",
    "debugpy",
  }

  if has("java") then
    table.insert(tools, "google-java-format")
  end
  if has("go") then
    table.insert(tools, "gofumpt")
    table.insert(tools, "goimports")
    table.insert(tools, "delve")
    table.insert(tools, "golangci-lint")
  end

  return tools
end

return {
  {
    "mason-org/mason.nvim",
    cmd = { "Mason", "MasonInstall", "MasonUpdate", "MasonLog" },
    build = ":MasonUpdate",
    opts = {
      ui = {
        border = "rounded",
        icons = {
          package_installed = "✓",
          package_pending = "➜",
          package_uninstalled = "✗",
        },
      },
    },
  },

  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim" },
    opts = {
      -- mason-lspconfig v2 active automatiquement les serveurs via vim.lsp.enable()
      automatic_enable = {
        -- pylsp est exclu : pyright + ruff fournissent déjà tout (types, lint, format)
        -- et faire tourner les deux ferait apparaître les diagnostics en double.
        -- Pour le désinstaller : :MasonUninstall python-lsp-server
        exclude = { "pylsp" },
      },
      ensure_installed = lsp_servers(),
    },
  },

  {
    "WhoIsSethDaniel/mason-tool-installer.nvim",
    dependencies = { "mason-org/mason.nvim" },
    cmd = { "MasonToolsInstall", "MasonToolsUpdate", "MasonToolsClean" },
    event = "VeryLazy",
    opts = {
      ensure_installed = tools_to_install(),
      auto_update = false,
      run_on_start = true,
      start_delay = 3000,
    },
  },
}

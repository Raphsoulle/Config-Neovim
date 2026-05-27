return {
  "neovim/nvim-lspconfig",
  event = { "BufReadPre", "BufNewFile" },
  dependencies = {
    "hrsh7th/cmp-nvim-lsp",
    { "antosha417/nvim-lsp-file-operations", config = true },
    { "folke/lazydev.nvim", ft = "lua", opts = {} },
  },
  config = function()
    ------------------------------------------------------------
    -- Capabilities globales (cmp + folding via nvim-ufo)
    ------------------------------------------------------------
    local cmp_capabilities = require("cmp_nvim_lsp").default_capabilities()
    local capabilities = vim.tbl_deep_extend(
      "force",
      vim.lsp.protocol.make_client_capabilities(),
      cmp_capabilities,
      {
        textDocument = {
          foldingRange = {
            dynamicRegistration = false,
            lineFoldingOnly = true,
          },
        },
        workspace = {
          didChangeWatchedFiles = { dynamicRegistration = true },
        },
      }
    )

    -- Applique les capabilities à tous les serveurs
    vim.lsp.config("*", { capabilities = capabilities })

    ------------------------------------------------------------
    -- Diagnostics
    ------------------------------------------------------------
    vim.diagnostic.config({
      virtual_text = {
        spacing = 4,
        prefix = "●",
        source = "if_many",
      },
      signs = {
        text = {
          [vim.diagnostic.severity.ERROR] = "",
          [vim.diagnostic.severity.WARN] = "",
          [vim.diagnostic.severity.INFO] = "",
          [vim.diagnostic.severity.HINT] = "󰌵",
        },
      },
      underline = true,
      update_in_insert = false,
      severity_sort = true,
      float = {
        border = "rounded",
        source = "if_many",
        header = "",
        prefix = "",
      },
    })

    -- Soulignements colorés
    vim.cmd([[
      highlight DiagnosticUnderlineError gui=undercurl guisp=#ff5f5f
      highlight DiagnosticUnderlineWarn  gui=undercurl guisp=#ffaa00
      highlight DiagnosticUnderlineInfo  gui=undercurl guisp=#00aaff
      highlight DiagnosticUnderlineHint  gui=undercurl guisp=#00ff99
    ]])

    ------------------------------------------------------------
    -- Hover / signature avec bordure
    ------------------------------------------------------------
    local orig_hover = vim.lsp.buf.hover
    vim.lsp.buf.hover = function()
      return orig_hover({ border = "rounded", max_width = 90, max_height = 25 })
    end

    local orig_sig = vim.lsp.buf.signature_help
    vim.lsp.buf.signature_help = function()
      return orig_sig({ border = "rounded" })
    end

    ------------------------------------------------------------
    -- Configurations spécifiques par serveur
    ------------------------------------------------------------

    -- Lua : déjà configuré par lazydev.nvim pour le contexte Neovim
    vim.lsp.config("lua_ls", {
      settings = {
        Lua = {
          completion = { callSnippet = "Replace" },
          diagnostics = { globals = { "vim" } },
          hint = { enable = true },
          workspace = { checkThirdParty = false },
        },
      },
    })

    -- Python : pyright pour le typage, ruff pour le lint/format
    vim.lsp.config("pyright", {
      settings = {
        python = {
          analysis = {
            autoSearchPaths = true,
            useLibraryCodeForTypes = true,
            diagnosticMode = "openFilesOnly",
            typeCheckingMode = "basic",
          },
        },
      },
    })

    vim.lsp.config("ruff", {
      init_options = {
        settings = {
          args = { "--extend-select", "I" },
        },
      },
      on_attach = function(client, _)
        -- ruff ne fait pas le hover : laisser pyright s'en charger
        client.server_capabilities.hoverProvider = false
      end,
    })

    -- C / C++
    vim.lsp.config("clangd", {
      cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",                       -- active clang-tidy en live
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders=true",
        "--pch-storage=memory",               -- accélère la complétion
        "--all-scopes-completion",
      },
      filetypes = { "c", "cpp", "objc", "objcpp", "cuda", "proto" },
      init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
      },
    })

    -- Rust
    vim.lsp.config("rust_analyzer", {
      settings = {
        ["rust-analyzer"] = {
          check = { command = "clippy" },
          cargo = { allFeatures = true, loadOutDirsFromCheck = true },
          procMacro = { enable = true },
          inlayHints = {
            renderColons = true,
            typeHints = { enable = true, hideClosureInitialization = false },
            parameterHints = { enable = true },
            chainingHints = { enable = true },
            closingBraceHints = { enable = true, minLines = 25 },
          },
          diagnostics = {
            enable = true,
            styleLints = { enable = true },
          },
        },
      },
    })

    -- Go
    vim.lsp.config("gopls", {
      settings = {
        gopls = {
          analyses = {
            unusedparams = true,
            shadow = true,
            unusedwrite = true,
          },
          staticcheck = true,
          gofumpt = true,
          hints = {
            assignVariableTypes = true,
            compositeLiteralFields = true,
            compositeLiteralTypes = true,
            constantValues = true,
            functionTypeParameters = true,
            parameterNames = true,
            rangeVariableTypes = true,
          },
        },
      },
    })

    -- TypeScript / JavaScript
    vim.lsp.config("ts_ls", {
      settings = {
        typescript = {
          inlayHints = {
            includeInlayParameterNameHints = "literals",
            includeInlayParameterNameHintsWhenArgumentMatchesName = false,
            includeInlayFunctionParameterTypeHints = true,
            includeInlayVariableTypeHints = false,
            includeInlayPropertyDeclarationTypeHints = true,
            includeInlayFunctionLikeReturnTypeHints = true,
            includeInlayEnumMemberValueHints = true,
          },
        },
        javascript = {
          inlayHints = {
            includeInlayParameterNameHints = "all",
            includeInlayParameterNameHintsWhenArgumentMatchesName = false,
            includeInlayFunctionParameterTypeHints = true,
            includeInlayVariableTypeHints = true,
            includeInlayPropertyDeclarationTypeHints = true,
            includeInlayFunctionLikeReturnTypeHints = true,
            includeInlayEnumMemberValueHints = true,
          },
        },
      },
    })

    -- JSON avec schemas
    vim.lsp.config("jsonls", {
      settings = {
        json = {
          validate = { enable = true },
        },
      },
    })

    -- YAML avec schemas
    vim.lsp.config("yamlls", {
      settings = {
        yaml = {
          keyOrdering = false,
          validate = true,
          schemaStore = { enable = true, url = "" },
        },
      },
    })

    ------------------------------------------------------------
    -- Keymaps activés au LspAttach
    ------------------------------------------------------------
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("rapha_lsp_attach", { clear = true }),
      callback = function(args)
        local buf = args.buf
        local function nmap(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = buf, desc = "LSP: " .. desc, silent = true })
        end

        nmap("gd", "<cmd>Telescope lsp_definitions<CR>", "Définition")
        nmap("gD", vim.lsp.buf.declaration, "Déclaration")
        nmap("gr", "<cmd>Telescope lsp_references<CR>", "Références")
        nmap("gi", "<cmd>Telescope lsp_implementations<CR>", "Implémentations")
        nmap("gt", "<cmd>Telescope lsp_type_definitions<CR>", "Types")
        nmap("K", vim.lsp.buf.hover, "Doc")
        nmap("gs", vim.lsp.buf.signature_help, "Signature")
        nmap("<leader>ca", vim.lsp.buf.code_action, "Code action")
        vim.keymap.set("v", "<leader>ca", vim.lsp.buf.code_action,
          { buffer = buf, desc = "LSP: Code action", silent = true })
        nmap("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
        nmap("<leader>d", vim.diagnostic.open_float, "Diagnostic ligne")
        nmap("<leader>D", "<cmd>Telescope diagnostics bufnr=0<CR>", "Diagnostics buffer")
        nmap("[d", function() vim.diagnostic.jump({ count = -1, float = true }) end, "Diagnostic précédent")
        nmap("]d", function() vim.diagnostic.jump({ count = 1, float = true }) end, "Diagnostic suivant")
        nmap("<leader>rs", "<cmd>LspRestart<CR>", "Restart LSP")
        nmap("<leader>li", "<cmd>LspInfo<CR>", "LSP info")

        -- Inlay hints
        local client = vim.lsp.get_client_by_id(args.data.client_id)
        if client and client:supports_method("textDocument/inlayHint") then
          pcall(vim.lsp.inlay_hint.enable, true, { bufnr = buf })
          nmap("<leader>uh", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled({ bufnr = buf }), { bufnr = buf })
          end, "Toggle inlay hints")
        end

        -- Highlight des références sous le curseur (si supporté)
        if client and client:supports_method("textDocument/documentHighlight") then
          local hl_group = vim.api.nvim_create_augroup("rapha_lsp_highlight_" .. buf, { clear = true })
          vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
            buffer = buf,
            group = hl_group,
            callback = vim.lsp.buf.document_highlight,
          })
          vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI", "BufLeave" }, {
            buffer = buf,
            group = hl_group,
            callback = vim.lsp.buf.clear_references,
          })
        end
      end,
    })
  end,
}

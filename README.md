# Neovim — Configuration personnelle

Configuration Neovim moderne et complète, conçue pour être confortable au quotidien
sur **tous les langages de programmation**, sans conflit entre plugins.

Basée sur [lazy.nvim](https://github.com/folke/lazy.nvim) pour la gestion paresseuse
des plugins et [mason.nvim](https://github.com/williamboman/mason.nvim) pour
l'installation automatique des serveurs LSP, formatters et linters.

---

## Prérequis

| Outil               | Pourquoi                                            |
|---------------------|-----------------------------------------------------|
| **Neovim ≥ 0.11**   | API `vim.lsp.config`, `vim.hl.on_yank`, etc.        |
| **git**             | clone des plugins et intégration gitsigns/lazygit   |
| **node + npm**      | la majorité des LSP web (ts_ls, jsonls, htmlls, …)  |
| **ripgrep** (`rg`)  | recherche dans le contenu via Telescope             |
| **fd**              | accélère Telescope `find_files`                     |
| **make + gcc**      | compile `telescope-fzf-native` et certains parsers  |
| **une nerd font**   | affichage des icônes (ex. *JetBrainsMono Nerd Font*)|

Optionnels (activés automatiquement s'ils sont dans le `PATH`) :

- `cargo` / `rustc` → installe `rust_analyzer`
- `go` → installe `gopls`, `gofumpt`, `goimports`, `delve`, `golangci-lint`
- `elm` → installe `elmls`
- `java` → installe `google-java-format`

---

## Installation

```bash
git clone <ton-fork> ~/.config/nvim
nvim
```

Au premier lancement :

1. `lazy.nvim` télécharge tous les plugins
2. `mason-tool-installer` installe en arrière-plan les LSP / formatters / linters listés
3. `nvim-treesitter` compile les parsers de la liste `ensure_installed`

Quelques minutes peuvent être nécessaires. On peut suivre l'avancement avec
`:Lazy`, `:Mason`, `:MasonToolsUpdate`.

### Plusieurs configurations en parallèle

Pour tester sans écraser une config existante :

```bash
git clone <ton-fork> ~/.config/nvim-test
NVIM_APPNAME=nvim-test nvim
```

---

## Structure

```
~/.config/nvim
├── init.lua                  point d'entrée
├── lazy-lock.json            versions verrouillées des plugins
├── lua/
│   ├── config/
│   │   └── lazy.lua          bootstrap de lazy.nvim
│   ├── core/
│   │   ├── init.lua          require des fichiers core
│   │   ├── options.lua       options vim (number, tabs, splits, …)
│   │   ├── keymaps.lua       raccourcis clavier globaux
│   │   └── autocmds.lua      auto-commandes (yank highlight, last loc, …)
│   └── plugins/
│       ├── init.lua          dépendances utilitaires (plenary)
│       ├── lsp/
│       │   ├── mason.lua     installation auto des LSP/outils
│       │   └── lspconfig.lua configuration des LSP par langage
│       ├── nvim-cmp.lua      complétion
│       ├── treesitter.lua    coloration + textobjects
│       ├── telescope.lua     fuzzy finder
│       ├── conform.lua       formatters
│       ├── nvim-lint.lua     linters
│       ├── nvim-tree.lua     explorateur de fichiers
│       ├── lualine.lua       statusline
│       ├── bufferline.lua    barre de buffers
│       ├── gitsigns.lua      annotations git
│       ├── flash.lua         navigation rapide
│       ├── ...               (un fichier par plugin)
│       └── mini.lua          modules mini.nvim (textobjects, bufremove)
└── .gitignore
```

---

## Plugins installés

### Cœur de l'expérience

| Plugin                      | Rôle                                            |
|-----------------------------|-------------------------------------------------|
| **lazy.nvim**               | gestionnaire de plugins paresseux               |
| **tokyonight.nvim**         | thème de couleurs (variante `night`)            |
| **nvim-treesitter**         | coloration syntaxique précise + textobjects     |
| **telescope.nvim**          | recherche fuzzy (fichiers, contenu, symboles)   |
| **nvim-tree.lua**           | explorateur de fichiers                         |
| **bufferline.nvim**         | barre d'onglets buffers en haut                 |
| **lualine.nvim**            | statusline globale en bas                       |
| **which-key.nvim**          | aide contextuelle des raccourcis                |
| **noice.nvim** + **notify** | UI moderne pour cmdline / messages / popups     |

### LSP & complétion

| Plugin                              | Rôle                              |
|-------------------------------------|-----------------------------------|
| **nvim-lspconfig**                  | configurations LSP                |
| **mason.nvim** + **mason-lspconfig**| installation auto des LSP         |
| **mason-tool-installer**            | installation auto des outils      |
| **nvim-cmp** + sources              | complétion contextuelle           |
| **LuaSnip** + **friendly-snippets** | snippets                          |
| **lspkind.nvim**                    | icônes dans le menu de complétion |
| **fidget.nvim**                     | progression LSP discrète          |
| **lazydev.nvim**                    | LSP Lua optimisé pour Neovim      |

### Édition & navigation

| Plugin                  | Rôle                                                |
|-------------------------|-----------------------------------------------------|
| **flash.nvim**          | sauts rapides (`s`, `S`)                            |
| **nvim-surround**       | manipulation d'entourages (`ys`, `cs`, `ds`, `S`)   |
| **nvim-autopairs**      | fermeture auto des parenthèses/quotes               |
| **nvim-ts-autotag**     | fermeture/renommage auto des balises HTML/JSX/XML   |
| **mini.ai**             | textobjects intelligents (`af`, `if`, `ac`, …)      |
| **mini.bufremove**      | fermeture de buffer sans casser le layout           |
| **todo-comments.nvim**  | highlight des `TODO`, `FIXME`, `HACK`, etc.         |
| **nvim-ufo**            | folding moderne via LSP/treesitter                  |
| **indent-blankline**    | guides d'indentation                                |
| **rainbow-delimiters**  | parenthèses colorées par profondeur                 |
| **nvim-colorizer.lua**  | prévisualisation des couleurs CSS / hex / hsl       |

### Code quality

| Plugin            | Rôle                                                      |
|-------------------|-----------------------------------------------------------|
| **conform.nvim**  | format on save (stylua, prettier, ruff, shfmt, …)         |
| **nvim-lint**     | linters sur InsertLeave (cppcheck, selene, mypy, …)       |
| **trouble.nvim**  | liste des diagnostics, références, todos                  |
| **gitsigns.nvim** | signes git + hunks dans la marge                          |

### Productivité

| Plugin                | Rôle                                            |
|-----------------------|-------------------------------------------------|
| **toggleterm.nvim**   | terminaux intégrés + lazygit (`<leader>gg`)     |
| **auto-save.nvim**    | sauvegarde automatique discrète                 |

---

## Langages supportés

LSP, formatter et linter configurés (installés automatiquement par mason) :

| Langage          | LSP                  | Formatter             | Linter             |
|------------------|----------------------|-----------------------|--------------------|
| **C / C++**      | clangd (+ clang-tidy)| clang-format          | cppcheck           |
| **Rust**         | rust_analyzer        | rustfmt               | clippy (intégré)   |
| **Go**           | gopls                | gofumpt + goimports   | golangci-lint      |
| **Python**       | pyright + ruff       | ruff_format + isort   | mypy               |
| **TypeScript/JS**| ts_ls                | prettier(d)           | eslint_d           |
| **Lua**          | lua_ls + lazydev     | stylua                | selene             |
| **Bash / Zsh**   | bashls               | shfmt                 | shellcheck         |
| **HTML / CSS**   | html + cssls         | prettier(d)           | —                  |
| **JSON / JSONC** | jsonls               | prettier(d)           | jsonlint           |
| **YAML**         | yamlls (+ schemastore)| prettier(d)          | yamllint           |
| **TOML**         | taplo                | taplo                 | —                  |
| **Markdown**     | marksman             | prettier(d)           | markdownlint       |
| **Dockerfile**   | dockerls             | —                     | hadolint           |
| **SQL**          | sqlls                | sql-formatter         | —                  |
| **Svelte / Vue** | svelte               | prettier(d)           | eslint_d           |
| **GraphQL**      | graphql              | prettier(d)           | —                  |
| **Vim script**   | (vim builtin)        | —                     | vint               |

---

## Raccourcis essentiels

`<leader>` = `Espace`. Tape `<leader>?` à tout moment pour voir tous les
raccourcis du buffer courant (which-key).

### Fichiers & buffers

| Raccourci      | Action                                                 |
|----------------|--------------------------------------------------------|
| `<leader>ff`   | Trouver un fichier (Telescope)                         |
| `<leader>fg`   | Rechercher dans le contenu (live grep)                 |
| `<leader>fb`   | Lister les buffers ouverts                             |
| `<leader>fr`   | Fichiers récents                                       |
| `<leader>fx`   | Chercher le mot sous le curseur                        |
| `<leader>e`    | Toggle nvim-tree sur le fichier courant                |
| `<leader>E`    | Toggle nvim-tree à la racine                           |
| `<leader>w`    | Enregistrer                                            |
| `<leader>q`    | Quitter (confirme si non sauvegardé)                   |
| `<leader>bd`   | Fermer le buffer                                       |
| `<leader>bx`   | Fermer buffer en gardant le split (mini.bufremove)     |
| `<S-l> / <S-h>`| Buffer suivant / précédent                             |

### LSP (actifs quand un LSP attache)

| Raccourci      | Action                                |
|----------------|---------------------------------------|
| `gd`           | Aller à la définition                 |
| `gD`           | Déclaration                           |
| `gr`           | Références                            |
| `gi`           | Implémentations                       |
| `gt`           | Type définition                       |
| `K`            | Doc (hover)                           |
| `gs`           | Signature help                        |
| `<leader>ca`   | Code action                           |
| `<leader>rn`   | Rename symbole                        |
| `<leader>d`    | Diagnostic de la ligne                |
| `[d` / `]d`    | Diagnostic précédent / suivant        |
| `<leader>F`    | Formater le buffer (conform)          |
| `<leader>uh`   | Toggle inlay hints                    |

### Navigation rapide

| Raccourci    | Action                                |
|--------------|---------------------------------------|
| `s` + 2 char | Flash jump n'importe où visible       |
| `S`          | Flash treesitter (n/o) / surround (x) |
| `<C-h/j/k/l>`| Naviguer entre les splits             |
| `<A-j/k>`    | Déplacer la ligne/sélection           |
| `<C-d/u>`    | Demi-page bas/haut (centré)           |
| `n / N`      | Recherche suivante/précédente centrée |

### Git (gitsigns + lazygit)

| Raccourci      | Action                          |
|----------------|---------------------------------|
| `<leader>gg`   | Ouvrir lazygit (terminal float) |
| `<leader>hs`   | Stage hunk                      |
| `<leader>hr`   | Reset hunk                      |
| `<leader>hp`   | Preview hunk                    |
| `<leader>hb`   | Blame ligne                     |
| `]h` / `[h`    | Hunk suivant / précédent        |
| `<leader>gs`   | Telescope git status            |
| `<leader>gc`   | Telescope git commits           |

### Diagnostics & TODOs

| Raccourci    | Action                              |
|--------------|-------------------------------------|
| `<leader>xx` | Toggle Trouble (diagnostics)        |
| `<leader>xt` | Toggle Trouble TODOs                |
| `<leader>ft` | Telescope TODO comments             |
| `]t` / `[t`  | TODO suivant / précédent            |

### Terminal

| Raccourci    | Action                          |
|--------------|---------------------------------|
| `<C-\>`      | Toggle terminal                 |
| `<leader>tt` | Terminal flottant               |
| `<leader>th` | Terminal horizontal             |
| `<leader>tv` | Terminal vertical               |
| `<esc>` ou `jk` | Sortir du terminal (mode normal) |

### Toggles UI

| Raccourci    | Action                          |
|--------------|---------------------------------|
| `<leader>uw` | Toggle wrap                     |
| `<leader>us` | Toggle correction orthographique|
| `<leader>ul` | Toggle numéros relatifs         |
| `<leader>uh` | Toggle inlay hints              |
| `<leader>ua` | Toggle auto-save                |

---

## Commandes utiles

| Commande               | Effet                                               |
|------------------------|-----------------------------------------------------|
| `:Lazy`                | UI de gestion des plugins                           |
| `:Lazy sync`           | Met à jour tous les plugins                         |
| `:Mason`               | UI des LSP / formatters / linters installés         |
| `:MasonToolsUpdate`    | Met à jour les outils mason                         |
| `:LspInfo`             | Infos sur les LSP attachés au buffer                |
| `:LspRestart`          | Redémarre les LSP du buffer                         |
| `:ConformInfo`         | Voir quels formatters s'appliqueraient              |
| `:LintInfo`            | Voir quels linters sont actifs pour le filetype     |
| `:FormatDisable`       | Désactive le format-on-save (`!` pour le buffer)    |
| `:FormatEnable`        | Réactive le format-on-save                          |
| `:TSUpdate`            | Met à jour les parsers Treesitter                   |
| `:checkhealth`         | Diagnostic complet de Neovim                        |

---

## Personnalisation

- **Changer de thème** : `lua/plugins/tokyonight.lua` (variantes `storm`, `moon`,
  `night`, `day`). Ou remplacer le plugin.
- **Ajouter un LSP** : ajouter le nom dans `lsp_servers()` dans
  `lua/plugins/lsp/mason.lua`, et éventuellement une `vim.lsp.config(...)` dans
  `lua/plugins/lsp/lspconfig.lua`.
- **Ajouter un formatter** : ajouter au `formatters_by_ft` dans
  `lua/plugins/conform.lua`, et dans `tools_to_install()` de `mason.lua` pour
  l'installation auto.
- **Ajouter un linter** : ajouter à `linters_by_ft` dans
  `lua/plugins/nvim-lint.lua` et à `tools_to_install()`.
- **Ajouter un plugin** : créer un fichier `lua/plugins/<nom>.lua` qui retourne
  une spec lazy.nvim. Aucun import à modifier — `lazy.nvim` les détecte tous.

---

## Troubleshooting

**Les diagnostics ne s'affichent pas en C** → vérifier `clangd --version`,
ouvrir un fichier `.c` et faire `:LspInfo`. Les diagnostics se rafraîchissent
en sortant du mode insertion (`update_in_insert = false`).

**Un linter ne se déclenche pas** → `:LintInfo` montre quels linters sont
configurés ET disponibles. Si « (aucun) », l'exécutable n'est pas installé →
`:Mason` pour vérifier.

**LSP en double sur Python** → désinstaller pylsp avec
`:MasonUninstall python-lsp-server`. La config exclut déjà pylsp de
l'auto-enable, mais le binaire peut rester installé.

**Icônes cassées (carrés, ?)** → installer une [Nerd Font](https://www.nerdfonts.com/)
et l'utiliser dans le terminal.

**Démarrage lent** → `nvim --startuptime /tmp/start.log` puis
`sort -k2 -nr /tmp/start.log | head -20` pour voir les plugins coûteux.

---

## Crédits

Configuration initialement basée sur [vjousse/neovim-from-scratch](https://github.com/vjousse/neovim-from-scratch),
puis remaniée pour intégrer un workflow LSP/linter complet et résoudre les
conflits de raccourcis entre plugins.

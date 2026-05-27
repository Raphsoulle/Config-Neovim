local opt = vim.opt

-- numéros de ligne
opt.number = true          -- affiche le numéro absolu de la ligne active
opt.relativenumber = false -- numéros relatifs ailleurs (utile pour les motions du genre 10j)

-- tabs & indentation
opt.tabstop = 4        -- 4 espaces pour les tabulations
opt.softtabstop = 4    -- 4 espaces pour <Tab> en insertion
opt.shiftwidth = 4     -- 4 espaces pour les indentations automatiques
opt.expandtab = true   -- change les tabulations en espaces
opt.autoindent = true  -- garde l'indentation à la ligne suivante
opt.smartindent = true -- indentation intelligente sur les blocs

-- recherche
opt.ignorecase = true -- ignore la casse
opt.smartcase = true  -- sauf si la recherche contient des majuscules
opt.hlsearch = true   -- surligne toutes les occurences
opt.incsearch = true  -- recherche incrémentale au fur et à mesure

-- ligne du curseur
opt.cursorline = true -- surligne la ligne active
opt.scrolloff = 8     -- garde 8 lignes au-dessus/dessous du curseur
opt.sidescrolloff = 8 -- idem horizontalement

-- apparence
opt.termguicolors = true      -- requis pour les thèmes modernes 24bit
opt.background = "dark"
opt.signcolumn = "yes"        -- colonne de signes toujours visible (évite les sauts)
opt.cmdheight = 1
opt.pumheight = 10            -- hauteur du menu de complétion
opt.showmode = false          -- pas besoin de "-- INSERT --" (lualine s'en charge)
opt.laststatus = 3            -- statusline globale (une seule barre en bas)
opt.winminwidth = 5
opt.fillchars = { eob = " " } -- pas de ~ pour les lignes vides en fin de buffer

-- édition
opt.backspace = "indent,eol,start"
opt.clipboard = "unnamedplus" -- presse-papier système
opt.mouse = "a"               -- souris activée dans tous les modes
opt.virtualedit = "block"     -- curseur libre en visual block

-- splits
opt.splitright = true    -- splits verticaux à droite
opt.splitbelow = true    -- splits horizontaux en bas
opt.splitkeep = "screen" -- garde la position d'écran lors d'un split

-- fichiers
opt.swapfile = false    -- pas de swap
opt.backup = false      -- pas de backup
opt.writebackup = false -- pas de backup pendant l'écriture
opt.undofile = true     -- historique d'undo persistant
opt.undolevels = 10000
opt.confirm = true      -- demande confirmation avant de fermer un buffer modifié

-- performances
opt.updatetime = 250   -- réactivité (CursorHold, swapfile)
opt.timeoutlen = 400   -- délai pour les séquences de touches
opt.lazyredraw = false -- noice.nvim préfère false

-- complétion
opt.completeopt = "menu,menuone,noselect"
opt.wildmode = "longest:full,full"
opt.wildignore:append({ "*.o", "*.obj", "*.pyc", "*.class", "*.git", "node_modules" })

-- mots / texte
opt.iskeyword:append("-") -- les mots avec - sont traités comme un seul
opt.wrap = false          -- pas de retour à la ligne automatique
opt.linebreak = true      -- si wrap est activé, casse aux mots
opt.breakindent = true    -- préserve l'indentation lors du wrap

-- affichage des caractères spéciaux
opt.list = true
opt.listchars = {
  nbsp = "␣",
  trail = "•",
  precedes = "«",
  extends = "»",
  tab = "» ",
}

-- folds (utilisés par nvim-ufo)
opt.foldcolumn = "1"
opt.foldlevel = 99
opt.foldlevelstart = 99
opt.foldenable = true

-- session
opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal,localoptions"

-- diff
opt.diffopt:append("linematch:60")

-- shortmess (réduit les messages verbeux)
opt.shortmess:append("WcC")

-- spell (désactivé par défaut, activable par filetype)
opt.spelllang = { "en", "fr" }

-- jumplist garde l'historique entre sessions
opt.jumpoptions = "view"

-- désactive les plugins vim built-in inutiles (gain de démarrage)
local disabled_built_ins = {
  "gzip", "tar", "tarPlugin", "zip", "zipPlugin",
  "getscript", "getscriptPlugin", "vimball", "vimballPlugin",
  "2html_plugin", "logipat", "rrhelper",
  "netrw", "netrwPlugin", "netrwSettings", "netrwFileHandlers",
}
for _, plugin in ipairs(disabled_built_ins) do
  vim.g["loaded_" .. plugin] = 1
end

-- fournisseurs non utilisés (gain de démarrage)
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_python_provider = 0

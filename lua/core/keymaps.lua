-- Touche leader sur espace (doit être défini avant lazy.nvim)
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

local map = vim.keymap.set

------------------------------------------------------------
-- Édition de base
------------------------------------------------------------

-- sortie du mode insertion
map("i", ";;", "<ESC>", { desc = "Sortir du mode insertion" })
map("i", "jk", "<ESC>", { desc = "Sortir du mode insertion (jk)" })

-- enregistrer / quitter rapidement
map("n", "<leader>w", "<cmd>write<CR>", { desc = "Enregistrer" })
map("n", "<leader>q", "<cmd>confirm quit<CR>", { desc = "Quitter (confirme si non sauvegardé)" })
map("n", "<leader>Q", "<cmd>qa!<CR>", { desc = "Quitter sans sauvegarder" })

-- effacer le surlignage de recherche
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "Effacer surlignage de recherche" })
map("n", "<leader>nh", "<cmd>nohlsearch<CR>", { desc = "Effacer surlignage de recherche" })

-- centre l'écran lors des sauts demi-page
map("n", "<C-d>", "<C-d>zz", { desc = "Demi-page bas (centré)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Demi-page haut (centré)" })

-- centre l'écran lors de la recherche suivante/précédente
map("n", "n", "nzzzv", { desc = "Recherche suivante centrée" })
map("n", "N", "Nzzzv", { desc = "Recherche précédente centrée" })

-- garde le texte yank en collant en visuel (pas écrasé par la sélection)
map("x", "p", [["_dP]], { desc = "Coller sans écraser le registre" })

-- copie/colle depuis le clipboard système explicite
-- (note: `clipboard = "unnamedplus"` rend déjà tout yank/paste vers le clipboard,
--  ces raccourcis restent utiles pour forcer + en cas de toggle clipboard)
map({ "n", "v" }, "<leader>y", [["+y]], { desc = "Yank vers clipboard système" })
map("n", "<leader>Y", [["+Y]], { desc = "Yank ligne vers clipboard système" })

------------------------------------------------------------
-- Indentation (garde la sélection après >/<)
------------------------------------------------------------
map("v", "<", "<gv", { desc = "Désindente et garde la sélection" })
map("v", ">", ">gv", { desc = "Indente et garde la sélection" })

------------------------------------------------------------
-- Déplacement de lignes (Alt+j/k, convention de la plupart des IDE)
------------------------------------------------------------
map("n", "<A-j>", "<cmd>m .+1<CR>==", { desc = "Descend la ligne" })
map("n", "<A-k>", "<cmd>m .-2<CR>==", { desc = "Monte la ligne" })
map("i", "<A-j>", "<Esc><cmd>m .+1<CR>==gi", { desc = "Descend la ligne (insert)" })
map("i", "<A-k>", "<Esc><cmd>m .-2<CR>==gi", { desc = "Monte la ligne (insert)" })
map("v", "<A-j>", ":m '>+1<CR>gv=gv", { desc = "Descend la sélection" })
map("v", "<A-k>", ":m '<-2<CR>gv=gv", { desc = "Monte la sélection" })

------------------------------------------------------------
-- Navigation entre fenêtres (Ctrl + hjkl)
------------------------------------------------------------
map("n", "<C-h>", "<C-w>h", { desc = "Fenêtre de gauche" })
map("n", "<C-j>", "<C-w>j", { desc = "Fenêtre du bas" })
map("n", "<C-k>", "<C-w>k", { desc = "Fenêtre du haut" })
map("n", "<C-l>", "<C-w>l", { desc = "Fenêtre de droite" })

-- redimensionnement (Ctrl + flèches)
map("n", "<C-Up>", "<cmd>resize +2<CR>", { desc = "Augmente la hauteur" })
map("n", "<C-Down>", "<cmd>resize -2<CR>", { desc = "Diminue la hauteur" })
map("n", "<C-Left>", "<cmd>vertical resize -2<CR>", { desc = "Diminue la largeur" })
map("n", "<C-Right>", "<cmd>vertical resize +2<CR>", { desc = "Augmente la largeur" })

-- splits
map("n", "<leader>sv", "<C-w>v", { desc = "Split vertical" })
map("n", "<leader>sh", "<C-w>s", { desc = "Split horizontal" })
map("n", "<leader>se", "<C-w>=", { desc = "Splits de taille égale" })
map("n", "<leader>sx", "<cmd>close<CR>", { desc = "Ferme le split courant" })

------------------------------------------------------------
-- Buffers
------------------------------------------------------------
map("n", "<S-l>", "<cmd>bnext<CR>", { desc = "Buffer suivant" })
map("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "Buffer précédent" })
map("n", "<leader>bd", "<cmd>bdelete<CR>", { desc = "Ferme le buffer" })
map("n", "<leader>bD", "<cmd>bdelete!<CR>", { desc = "Force ferme le buffer" })
map("n", "<leader>bn", "<cmd>enew<CR>", { desc = "Nouveau buffer" })
map("n", "<leader>bb", "<cmd>e #<CR>", { desc = "Basculer vers buffer alternatif" })

------------------------------------------------------------
-- Onglets (tabpages)
------------------------------------------------------------
map("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Nouvel onglet" })
map("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Fermer onglet" })
map("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Onglet suivant" })
map("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Onglet précédent" })

------------------------------------------------------------
-- Divers
------------------------------------------------------------
-- toggle wrap
map("n", "<leader>uw", "<cmd>set wrap!<CR>", { desc = "Toggle wrap" })
-- toggle spell
map("n", "<leader>us", "<cmd>set spell!<CR>", { desc = "Toggle spell" })
-- toggle relative number
map("n", "<leader>ul", "<cmd>set relativenumber!<CR>", { desc = "Toggle numéros relatifs" })

-- réouvre le dernier fichier fermé via le buffer
map("n", "<leader>bo", "<cmd>only<CR>", { desc = "Garde seulement la fenêtre courante" })

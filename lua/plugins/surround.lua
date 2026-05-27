return {
  "kylechui/nvim-surround",
  version = "*",
  event = "VeryLazy",
  -- v4 : on appelle setup() sans le champ `keymaps` (déprécié)
  -- Les mappings par défaut sont :
  --   ys{motion}{char}   ajoute un entourage autour d'un mouvement
  --   yss{char}          ajoute un entourage à la ligne courante
  --   ds{char}           supprime l'entourage
  --   cs{old}{new}       remplace l'entourage
  --   S{char}            (visual mode) entoure la sélection
  --   gS{char}           (visual line mode) entoure sur de nouvelles lignes
  opts = {},
}

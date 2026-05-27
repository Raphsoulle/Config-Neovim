return {
  "NvChad/nvim-colorizer.lua",
  event = { "BufReadPost", "BufNewFile" },
  cmd = { "ColorizerToggle", "ColorizerAttachToBuffer", "ColorizerDetachFromBuffer" },
  opts = {
    filetypes = { "*", "!lazy" },
    user_default_options = {
      RGB = true,
      RRGGBB = true,
      names = false,
      RRGGBBAA = true,
      AARRGGBB = true,
      rgb_fn = true,
      hsl_fn = true,
      css = false,
      css_fn = false,
      mode = "background",
      tailwind = true,
      sass = { enable = false },
      virtualtext = "■",
      always_update = false,
    },
  },
}

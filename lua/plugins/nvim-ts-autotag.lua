return {
  "windwp/nvim-ts-autotag",
  event = { "BufReadPre", "BufNewFile" },
  ft = {
    "html", "javascript", "javascriptreact", "typescript", "typescriptreact",
    "svelte", "vue", "tsx", "jsx", "xml", "markdown", "astro",
  },
  dependencies = { "nvim-treesitter/nvim-treesitter" },
  opts = {
    opts = {
      enable_close = true,
      enable_rename = true,
      enable_close_on_slash = false,
    },
  },
}

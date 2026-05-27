return {
  "kevinhwang91/nvim-ufo",
  event = { "BufReadPost", "BufNewFile" },
  dependencies = {
    "kevinhwang91/promise-async",
  },
  keys = {
    { "zR", function() require("ufo").openAllFolds() end,         desc = "Ouvrir tous les folds" },
    { "zM", function() require("ufo").closeAllFolds() end,        desc = "Fermer tous les folds" },
    { "zr", function() require("ufo").openFoldsExceptKinds() end, desc = "Ouvrir folds (sauf...)" },
    { "zm", function() require("ufo").closeFoldsWith() end,       desc = "Fermer un niveau" },
    {
      "zK",
      function()
        local winid = require("ufo").peekFoldedLinesUnderCursor()
        if not winid then vim.lsp.buf.hover() end
      end,
      desc = "Preview fold",
    },
  },
  opts = {
    provider_selector = function(_, filetype, _)
      local ftMap = {
        vim = "indent",
        python = { "indent" },
        git = "",
      }
      return ftMap[filetype] or { "lsp", "indent" }
    end,
    fold_virt_text_handler = function(virtText, lnum, endLnum, width, truncate)
      local newVirtText = {}
      local suffix = ("  %d lignes "):format(endLnum - lnum)
      local sufWidth = vim.fn.strdisplaywidth(suffix)
      local targetWidth = width - sufWidth
      local curWidth = 0
      for _, chunk in ipairs(virtText) do
        local chunkText = chunk[1]
        local chunkWidth = vim.fn.strdisplaywidth(chunkText)
        if targetWidth > curWidth + chunkWidth then
          table.insert(newVirtText, chunk)
        else
          chunkText = truncate(chunkText, targetWidth - curWidth)
          local hlGroup = chunk[2]
          table.insert(newVirtText, { chunkText, hlGroup })
          chunkWidth = vim.fn.strdisplaywidth(chunkText)
          if curWidth + chunkWidth < targetWidth then
            suffix = suffix .. (" "):rep(targetWidth - curWidth - chunkWidth)
          end
          break
        end
        curWidth = curWidth + chunkWidth
      end
      table.insert(newVirtText, { suffix, "MoreMsg" })
      return newVirtText
    end,
  },
}

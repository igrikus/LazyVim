local colors = require("tokyonight.colors").setup()

-- nvim-scrollbar v2 config (v1 options were renamed, see the plugin's docs/migration.md).
return {
  "petertriho/nvim-scrollbar",
  opts = {
    marks = {
      Search = { highlight = { fg = colors.orange } },
      Error = { highlight = { fg = colors.error } },
      Warn = { highlight = { fg = colors.warning } },
      Info = { highlight = { fg = colors.info } },
      Hint = { highlight = { fg = colors.hint } },
      Misc = { highlight = { fg = colors.purple } },
    },
    exclude = {
      filetypes = { ["neo-tree"] = true },
    },
    providers = {
      gitsigns = true,
      search = true,
    },
    scrollbar = {
      hide_if_all_visible = true,
      thumb = {
        highlight = { bg = colors.bg_highlight },
      },
    },
  },
}

return {
  "ellisonleao/gruvbox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("gruvbox").setup({
      -- gruvbox paints SignColumn/FoldColumn with bg1, which makes the gutter
      -- stand out from the editor background. Flatten them onto Normal.
      overrides = {
        SignColumn = { bg = "none" },
        FoldColumn = { fg = "grey", bg = "none" },
      },
    })
    vim.cmd.colorscheme("gruvbox")
  end,
}

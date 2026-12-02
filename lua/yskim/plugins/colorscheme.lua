return {
  "ellisonleao/gruvbox.nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("gruvbox").setup()
    vim.cmd.colorscheme("gruvbox")

    -- gruvbox paints SignColumn/FoldColumn with bg1, which makes the gutter
    -- stand out from the editor background. Flatten them onto Normal.
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
    vim.api.nvim_set_hl(0, "FoldColumn", { fg = "grey", bg = "none" })
  end,
}

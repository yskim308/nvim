return {
  "nvim-lualine/lualine.nvim",
  config = function()
    require("lualine").setup({
      options = {
        theme = "auto",
      },
      sections = {
        lualine_x = { "lsp_status", "encoding", "fileformat", "filetype" },
      },
    })
  end,
}

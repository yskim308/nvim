-- Server definitions plus per-server overrides, deep-merged with nvim-lspconfig's
-- shipped lsp/<server>.lua. Enabled servers start lazily on FileType.
local servers = {
  html = {
    filetypes = { "html", "typescriptreact", "javascriptreact", "svelte" },
  },
  ts_ls = {},
  cssls = {},
  tailwindcss = {},
  pyright = {},
  clangd = {
    cmd = { "clangd" },
  },
  rust_analyzer = {},
  lua_ls = {},
  marksman = {},
  dockerls = {},
  gopls = {},
}

return {
  "neovim/nvim-lspconfig",
  lazy = false,
  dependencies = {
    "saghen/blink.cmp",
  },
  config = function()
    vim.lsp.config("*", {
      capabilities = require("blink.cmp").get_lsp_capabilities(),
    })

    for server, config in pairs(servers) do
      vim.lsp.config(server, config)
    end
    vim.lsp.enable(vim.tbl_keys(servers))

    -- Buffer-local keymaps, applied on every attach. Servers that ship their own
    -- on_attach (rust_analyzer, pyright, ts_ls, clangd, ...) replace a wildcard
    -- on_attach rather than merging it, so these cannot live there.
    vim.api.nvim_create_autocmd("LspAttach", {
      group = vim.api.nvim_create_augroup("YskimLspKeymaps", {}),
      callback = function(args)
        local function map(mode, lhs, rhs, desc)
          vim.keymap.set(mode, lhs, rhs, { buffer = args.buf, silent = true, desc = desc })
        end

        map({ "n", "x" }, "<leader>ca", vim.lsp.buf.code_action, "Code actions")
        map("n", "<leader>d", vim.diagnostic.open_float, "Show line diagnostics")
        map("n", "K", vim.lsp.buf.hover, "Show documentation for what is under cursor")
        map("n", "<leader>rs", "<cmd>lsp restart<CR>", "Restart LSP")
      end,
    })
  end,
}

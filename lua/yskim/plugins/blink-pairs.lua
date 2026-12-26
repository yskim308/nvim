return {
  "saghen/blink.pairs",
  version = "*",
  dependencies = "saghen/blink.lib",
  -- Download prebuilt binaries from GitHub releases (requires a versioned release).
  build = function()
    require("blink.pairs").download():pwait(60000)
  end,
  --- @module 'blink.pairs'
  --- @type blink.pairs.Config
  opts = {
    mappings = {
      enabled = true,
      cmdline = true,
    },
    highlights = {
      enabled = true, -- set to false to disable rainbow/unmatched pair highlights
      cmdline = true,
    },
  },
}

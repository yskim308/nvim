return {
  "ThePrimeagen/harpoon",
  branch = "harpoon2",
  dependencies = {
    "nvim-lua/plenary.nvim",
  },
  keys = function()
    local keys = {
      {
        "<leader>a",
        function()
          require("harpoon"):list():add()
        end,
        desc = "Harpoon add file",
      },
      {
        "<leader>h",
        function()
          local harpoon = require("harpoon")
          harpoon.ui:toggle_quick_menu(harpoon:list())
        end,
        desc = "Harpoon quick menu",
      },
      {
        "<C-S-P>",
        function()
          require("harpoon"):list():prev()
        end,
        desc = "Harpoon prev file",
      },
      {
        "<C-S-N>",
        function()
          require("harpoon"):list():next()
        end,
        desc = "Harpoon next file",
      },
    }

    for i = 1, 9 do
      table.insert(keys, {
        string.format("<leader>%d", i),
        function()
          require("harpoon"):list():select(i)
        end,
        desc = string.format("Harpoon file %d", i),
      })
    end

    return keys
  end,
  config = function()
    require("harpoon"):setup()
  end,
}

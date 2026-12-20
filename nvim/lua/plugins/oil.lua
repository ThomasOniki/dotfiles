---@type LazyPluginSpec[]
local spec = {}

table.insert(spec, {
  "stevearc/oil.nvim",
  dependencies = {
    "nvim-mini/mini.icons",
  },
  opts = {
    skip_confirm_for_simple_edits = true,
    columns = { "permissions", "size", "mtime", "icon" },
    view_options = { show_hidden = true },
    keymaps = {
      ["<leader>e"] = { "actions.close", mode = "n" },
    },
  },
  keys = {
    {
      "<leader>e",
      function()
        require("oil").open()
      end,
      desc = "Open oil",
    },
  },
})

table.insert(spec, { "malewicz1337/oil-git.nvim", dependencies = { "stevearc/oil.nvim" } })

table.insert(spec, {
  "JezerM/oil-lsp-diagnostics.nvim",
  dependencies = { "stevearc/oil.nvim" },
  opts = {},
})

return spec

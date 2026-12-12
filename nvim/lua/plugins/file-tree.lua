---@type LazyPluginSpec[]
local spec = {}

table.insert(spec, {
  "stevearc/oil.nvim",
  dependencies = {
    "nvim-mini/mini.icons",
  },
  opts = {},
  keys = {
    { "<leader>e", "<cmd>Oil .<cr>", desc = "Open oil" },
  },
})

return spec

---@type LazyPluginSpec[]
local spec = {}

table.insert(spec, {
  "stevearc/oil.nvim",
  dependencies = {
    "nvim-mini/mini.icons",
  },
  opts = { skip_confirm_for_simple_edits = true },
  keys = {
    { "<leader>e", "<cmd>Oil .<cr>", desc = "Open oil" },
  },
})

return spec

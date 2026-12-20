local function configure_lsps()
  vim.lsp.config("lua_ls", {
    settings = {
      Lua = {
        diagnostics = {
          globals = { "vim" },
        },
        workspace = {
          library = vim.api.nvim_get_runtime_file("", true),
          checkThirdParty = false,
        },
        telemetry = {
          enable = false,
        },
      },
    },
    root_markers = { ".git", "stylua.toml", ".luarc.json" },
  })

  vim.lsp.config("clangd", {
    cmd = { os.getenv("CLANGD") or "clangd", "--function-arg-placeholders=0" },
    root_markers = { ".clangd", "compile_commands.json", ".git" },
  })
  vim.lsp.enable("clangd")
  vim.lsp.enable("neocmake")
end

---@type LazyPluginSpec[]
local spec = {}

table.insert(spec, {
  "rachartier/tiny-code-action.nvim",
  dependencies = {
    "ibhagwan/fzf-lua",
  },
  opts = {
    picker = "fzf-lua",
  },
  event = "LspAttach",
})

table.insert(spec, {
  "neovim/nvim-lspconfig",
  config = configure_lsps,
  event = "VeryLazy",
  keys = {
    { "<leader>ld", vim.lsp.buf.definition, desc = "Go to definition" },
    { "<leader>lk", vim.lsp.buf.hover, desc = "Show hover info" },
    { "<leader>lr", vim.lsp.buf.rename, desc = "Rename symbol" },
    {
      "<leader>lc",
      function()
        require("tiny-code-action").code_action()
      end,
      desc = "LSP code action",
    },
    {
      "<leader>lh",
      function()
        vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
      end,
      desc = "Toggle LSP inlay hints",
    },
    {
      "<leader>lR",
      "<cmd>lsp restart<cr>",
      desc = "Restart LSP",
    },
  },
  dependencies = {
    "rachartier/tiny-code-action.nvim",
  },
})

return spec

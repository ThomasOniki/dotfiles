---@type LazyPluginSpec[]
local spec = {}

table.insert(spec, {
  "azratul/live-share.nvim",
  config = function(_, opts)
    local f = io.popen("tailscale ip -4", "r")
    if f == nil then
      vim.log.error("Failed to spawn tailscale!")
      return
    end
    local ip = f:read("l")
    f:close()

    require("live-share.provider").register("lan", {
      command = function(_, port, service_url)
        return string.format([[printf 'tcp://%s:%d\n' > %s; tail -f /dev/null]], ip, port, service_url)
      end,
      pattern = "tcp://[%w._-]+:%d+",
    })

    require("live-share").setup({
      username = "",
      ip_local = "0.0.0.0",
      service = "lan",
    })
  end,
  event = "VeryLazy",
})

return spec

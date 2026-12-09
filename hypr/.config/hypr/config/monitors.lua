---@diagnostic disable: undefined-global

local utils = require("utils")
local Host = utils.Host

local configs = {
  [Host.LOQ_LAPTOP] = function()
    hl.monitor({
      output   = "",
      mode     = "2560x1440@165",
      position = "auto",
      scale    = 1,
    })

    -- Bind special workspaces 11 and 12 to laptop monitor
    hl.workspace_rule({workspace = "11", monitor = "eDP-1", default=true})
    hl.workspace_rule({workspace = "12", monitor = "eDP-1", default=true})
  end,
}

local setup = configs[utils.get_hostname()]
if setup then
  setup()
else
  -- Safe fallback for an unconfigured machine
  hl.monitor({ name = "", resolution = "preferred", position = "auto", scale = 1 })
end

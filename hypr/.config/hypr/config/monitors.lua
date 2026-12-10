---@diagnostic disable: undefined-global

local utils = require("utils")
local Host = utils.Host

local configs = {
  [Host.LOQ_LAPTOP] = function()
    hl.monitor({
      output   = "eDP-1",
      mode     = "2560x1440@165",
      position = "0x0",
      scale    = 1,
    })

    hl.monitor({
      output   = "DP-1",
      mode     = "3840x2160@120",
      position = "auto-right",
      scale    = 1
    })

    -- Bind special workspaces 1 through to 10 to main monitor (where possible)
    for i = 1, 10 do
      hl.workspace_rule({workspace = i, monitor = "DP-1", default=true})
    end

    -- Special left stays on laptop
    hl.workspace_rule({workspace = 11, monitor = "eDP-1", default=true})

    -- Special right stays on main
    hl.workspace_rule({workspace = 11, monitor = "eDP-1", default=true})
  end,
}

local setup = configs[utils.get_hostname()]
if setup then
  setup()
else
  -- Safe fallback for an unconfigured machine
  hl.monitor({ name = "", resolution = "preferred", position = "auto", scale = 1 })
end

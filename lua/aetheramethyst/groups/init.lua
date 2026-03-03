local M = {}
local mapper = require("aetheramethyst.lib.mapper")

function M.get_highlights(colors, config)
  local highlights = {}

  local function load_module(name)
    local module = require("aetheramethyst.groups." .. name)
    local groups = mapper.apply(module, colors, config)
    for group, settings in pairs(groups) do
      highlights[group] = settings
    end
  end

  -- LOAD ORDER MATTERS
  load_module("editor")
  load_module("syntax")
  load_module("treesitter")

  -- Integrations...
  for integration, enabled in pairs(config.options.integrations) do
    if enabled then
      local ok, module = pcall(require, "aetheramethyst.groups.integrations." .. integration)
      if ok then
        local groups = mapper.apply(module, colors, config)
        for group, settings in pairs(groups) do
          highlights[group] = settings
        end
      end
    end
  end

  return highlights
end

return M

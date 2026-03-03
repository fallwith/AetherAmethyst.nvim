local M = {}

local config = require("aetheramethyst.config")
local palette = require("aetheramethyst.palette")
local group_loader = require("aetheramethyst.groups")

-- Helper to set terminal colors
local function set_terminal_colors(c)
  vim.g.terminal_color_0 = c.bg_active
  vim.g.terminal_color_1 = c.error
  vim.g.terminal_color_2 = c.add        -- Green/Teal
  vim.g.terminal_color_3 = c.warning    -- Gold
  vim.g.terminal_color_4 = c.keyword    -- Blue/Violet
  vim.g.terminal_color_5 = c.func       -- Pink/Magenta
  vim.g.terminal_color_6 = c.operator   -- Cyan
  vim.g.terminal_color_7 = c.fg
  vim.g.terminal_color_8 = c.fg_dark
  vim.g.terminal_color_9 = c.error
  vim.g.terminal_color_10 = c.add
  vim.g.terminal_color_11 = c.warning
  vim.g.terminal_color_12 = c.keyword
  vim.g.terminal_color_13 = c.func
  vim.g.terminal_color_14 = c.operator
  vim.g.terminal_color_15 = c.constant
end

function M.setup(user_opts)
  config.setup(user_opts)
end

function M.load(variant)
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  vim.g.colors_name = "aetheramethyst-" .. variant
  vim.o.termguicolors = true

  local colors = palette.colors[variant]
  local highlights = group_loader.get_highlights(colors, config)

  -- APPLY TERMINAL COLORS
  if config.options.terminal_colors then
    set_terminal_colors(colors)
  end

  for group, settings in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, settings)
  end
end

return M

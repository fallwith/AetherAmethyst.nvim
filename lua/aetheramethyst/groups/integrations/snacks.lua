return function(c, opts)
  return {
    -- Dashboard (Original)
    SnacksDashboardHeader     = { fg = c.func },
    SnacksDashboardCenter     = { fg = c.type },
    SnacksDashboardFooter     = { fg = c.fg_dark },
    SnacksDashboardDesc       = { fg = c.keyword },
    SnacksDashboardKey        = { fg = c.operator },
    SnacksDashboardIcon       = { fg = c.func },

    -- Terminal & Winbar (Critical for your new setup)
    SnacksTerminal            = { bg = c.bg },
    SnacksTerminalBorder      = { fg = c.border },

    -- Highlights for the Terminal 1 | Terminal 2 titles
    SnacksDashboardHeader     = { fg = c.func, bold = true }, -- Used in terminal winbar
    SnacksDashboardDesc       = { fg = c.fg_dark },       -- Used for the pipe | separator

    -- Notifier
    SnacksNotifierInfo        = { fg = c.info },
    SnacksNotifierWarn        = { fg = c.warning },
    SnacksNotifierError       = { fg = c.error },
    SnacksNotifierBorderInfo  = { fg = c.info },
    SnacksNotifierBorderWarn  = { fg = c.warning },
    SnacksNotifierBorderError = { fg = c.error },
  }
end

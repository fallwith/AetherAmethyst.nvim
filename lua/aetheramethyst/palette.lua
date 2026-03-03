local M = {}

M.colors = {
  -- VARIANT 1: ECLIPSE (The Void)
  eclipse = {
    bg = "#13111B",
    fg = "#EDE8F5",
    fg_dark = "#7E7291",

    bg_highlight = "#1E1B29",
    bg_active = "#2F2942", -- Lightened for visibility (was #282436)
    bg_sidebar = "#13111B",
    bg_float = "#1B1824",
    border = "#453A59",
    selection = "#3D3455", -- Lightened for visibility

    -- THE AMETHYST SPECTRUM
    keyword = "#9580FF", -- Logic: Blue-Violet
    func = "#FF70B8",    -- Action: Neon Pink
    type = "#D2A8FF",    -- Structure: Soft Lavender
    string = "#FF9CE6",  -- Content: Rose
    number = "#C26BFF",  -- Math: Vivid Violet

    operator = "#80FFEA",
    constant = "#E4B0FF",

    -- DIAGNOSTICS & GIT
    error = "#FF70B8",   -- Shifted to Pink/Magenta (No Earth Tones)
    warning = "#E0AF68", -- Gold
    info = "#D2A8FF",    -- Lavender
    hint = "#9580FF",    -- Blue-Violet

    add = "#D2A8FF",
    change = "#9580FF",
    delete = "#FF70B8",
  },

  -- VARIANT 2: BLISS
  bliss = {
    bg = "#FDF7FF",
    fg = "#3E3245",
    fg_dark = "#9E94A8",

    bg_highlight = "#F4EBFA",
    bg_active = "#EADCF5",
    bg_sidebar = "#FAF5FD",
    bg_float = "#FFFFFF",
    border = "#DCC2F0",
    selection = "#DCC2F0",

    keyword = "#624CAB",
    func = "#D1006B",
    type = "#8839CE",
    string = "#C22085",
    number = "#7B1FA2",
    operator = "#008B8B",
    constant = "#9C27B0",

    error = "#D1006B",
    warning = "#F5A623",
    info = "#8839CE",
    hint = "#624CAB",

    add = "#00897B",
    change = "#008B8B",
    delete = "#C62828",
  },
}

return M

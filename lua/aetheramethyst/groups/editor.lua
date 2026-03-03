return function(c, opts, style)
  return {
    Normal = { fg = c.fg, bg = opts.transparent and "NONE" or c.bg },
    NormalFloat = { fg = c.fg, bg = opts.transparent and "NONE" or c.bg_float },
    FloatBorder = { fg = c.border, bg = opts.transparent and "NONE" or c.bg_float },

    -- Cursor & Selection
    Cursor = { fg = c.bg, bg = c.func },
    CursorLine = { bg = c.bg_active },
    CursorLineNr = { fg = c.func, bold = true },
    LineNr = { fg = c.fg_dark },

    -- Windowing
    VertSplit = { fg = c.border },
    WinSeparator = { fg = c.border },
    StatusLine = { fg = c.fg, bg = c.bg_highlight },
    StatusLineNC = { fg = c.fg_dark, bg = c.bg },

    -- Menus (Pmenu)
    Pmenu = { bg = c.bg_float, fg = c.fg },
    PmenuSel = { bg = c.selection, fg = c.func, bold = true },
    PmenuSbar = { bg = c.bg_float },
    PmenuThumb = { bg = c.fg_dark },

    -- Folders
    Directory = { fg = c.type },

    -- Search
    Search = { fg = c.bg, bg = c.func },
    CurSearch = { fg = c.bg, bg = c.operator },
    IncSearch = { fg = c.bg, bg = c.operator },

    -- Visual
    Visual = { bg = c.selection },

    -- GLOBAL DIFF/SIGN DEFAULTS
    DiffAdd = { fg = c.add, bg = "NONE" },
    DiffChange = { fg = c.change, bg = "NONE" },
    DiffDelete = { fg = c.delete, bg = "NONE" },
    DiffText = { fg = c.change, bg = "NONE", underline = true },

    -- Compatibility
    Title = { fg = c.func, bold = true },
    Question = { fg = c.type },

    -- MODERN NEOVIM UI (0.10+)
    LspInlayHint = { fg = c.fg_dark, bg = c.bg_active, italic = true },
    LspCodeLens = { fg = c.fg_dark, italic = true },

    -- Diagnostics
    DiagnosticError = { fg = c.error },
    DiagnosticWarn = { fg = c.warning },
    DiagnosticInfo = { fg = c.info },
    DiagnosticHint = { fg = c.hint },
    DiagnosticUnderlineError = { sp = c.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.warning, undercurl = true },
  }
end

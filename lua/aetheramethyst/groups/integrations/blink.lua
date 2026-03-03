return function(c, opts)
  return {
    -- The main completion menu
    BlinkCmpMenu = { bg = c.bg_float, fg = c.fg },
    BlinkCmpMenuBorder = { fg = c.border, bg = c.bg_float },

    -- The selection in the menu
    BlinkCmpSelection = { bg = c.selection, fg = c.func, bold = true },

    -- Match highlights (what you've typed so far)
    BlinkCmpLabelMatch = { fg = c.func, bold = true },

    -- Label parts
    BlinkCmpLabel = { fg = c.fg },
    BlinkCmpLabelDeprecated = { fg = c.fg_dark, strikethrough = true },
    BlinkCmpLabelDetail = { fg = c.fg_dark, italic = true },
    BlinkCmpLabelDescription = { fg = c.fg_dark, italic = true },

    -- Source/Ghost Text
    BlinkCmpSource = { fg = c.type, italic = true },
    BlinkCmpGhostText = { fg = c.fg_dark, italic = true },

    -- Kind Icons (The "Aether Spectrum" Mapping)
    BlinkCmpKindText = { fg = c.fg_dark },
    BlinkCmpKindMethod = { fg = c.func },
    BlinkCmpKindFunction = { fg = c.func },
    BlinkCmpKindConstructor = { fg = c.type },
    BlinkCmpKindField = { fg = c.type },
    BlinkCmpKindVariable = { fg = c.fg },
    BlinkCmpKindClass = { fg = c.type },
    BlinkCmpKindInterface = { fg = c.type },
    BlinkCmpKindModule = { fg = c.type },
    BlinkCmpKindProperty = { fg = c.type },
    BlinkCmpKindUnit = { fg = c.number },
    BlinkCmpKindValue = { fg = c.string },
    BlinkCmpKindEnum = { fg = c.type },
    BlinkCmpKindKeyword = { fg = c.keyword },
    BlinkCmpKindSnippet = { fg = c.func },
    BlinkCmpKindColor = { fg = c.func },
    BlinkCmpKindFile = { fg = c.fg },
    BlinkCmpKindReference = { fg = c.type },
    BlinkCmpKindFolder = { fg = c.keyword },
    BlinkCmpKindEnumMember = { fg = c.constant },
    BlinkCmpKindConstant = { fg = c.constant },
    BlinkCmpKindStruct = { fg = c.type },
    BlinkCmpKindTypeParameter = { fg = c.type },
  }
end

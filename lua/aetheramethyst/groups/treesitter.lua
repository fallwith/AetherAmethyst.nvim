local M = {}

return function(c, opts, style)
  local groups                     = {
    -- =================================================================
    -- 1. IDENTIFIERS & VARIABLES (Default: White)
    -- =================================================================
    ["@variable"]                         = { fg = c.fg },
    ["@variable.builtin"]                 = { fg = c.keyword, italic = true },
    ["@variable.parameter"]               = { fg = c.fg, italic = true },
    ["@variable.member"]                  = { fg = c.type }, -- Fields/Properties -> Lavender

    ["@constant"]                         = { fg = c.constant },
    ["@constant.builtin"]                 = { fg = c.keyword },
    ["@constant.macro"]                   = { fg = c.number },

    ["@module"]                           = { fg = c.type }, -- Namespace -> Lavender
    ["@label"]                            = { fg = c.keyword },

    -- =================================================================
    -- 2. LITERALS
    -- =================================================================
    ["@string"]                           = { fg = c.string },
    ["@string.documentation"]             = { fg = c.fg_dark, italic = true },
    ["@string.regexp"]                    = { fg = c.operator },
    ["@string.escape"]                    = { fg = c.func },

    ["@character"]                        = { fg = c.string },
    ["@character.special"]                = { fg = c.func },

    ["@boolean"]                          = { fg = c.number, bold = true },
    ["@number"]                           = { fg = c.number },
    ["@number.float"]                     = { fg = c.number },

    -- =================================================================
    -- 3. TYPES (Structure = Lavender)
    -- =================================================================
    ["@type"]                             = { fg = c.type },
    ["@type.builtin"]                     = { fg = c.func },    -- int, void -> Pink
    ["@type.definition"]                  = { fg = c.type },
    ["@type.qualifier"]                   = { fg = c.keyword }, -- const

    ["@attribute"]                        = { fg = c.keyword },
    ["@property"]                         = { fg = c.type },
    ["@constructor"]                      = { fg = c.type },

    -- =================================================================
    -- 4. FUNCTIONS (Action = Pink)
    -- =================================================================
    ["@function"]                         = style({ fg = c.func }, opts.styles.functions),
    ["@function.builtin"]                 = { fg = c.func, bold = true },
    ["@function.macro"]                   = { fg = c.func },

    -- CALL SITES (The critical fix for 'check_integrity')
    ["@function.call"]                    = { fg = c.func },
    ["@method"]                           = { fg = c.func },
    ["@method.call"]                      = { fg = c.func },
    ["@function.method"]                  = { fg = c.func },
    ["@function.method.call"]             = { fg = c.func },

    -- =================================================================
    -- 5. KEYWORDS (Logic = Blue-Violet)
    -- =================================================================
    ["@keyword"]                          = style({ fg = c.keyword }, opts.styles.keywords),
    ["@keyword.coroutine"]                = { fg = c.func },
    ["@keyword.function"]                 = { fg = c.keyword },
    ["@keyword.operator"]                 = { fg = c.operator }, -- new, delete
    ["@keyword.import"]                   = { fg = c.keyword },
    ["@keyword.type"]                     = { fg = c.keyword },
    ["@keyword.modifier"]                 = { fg = c.keyword },
    ["@keyword.return"]                   = { fg = c.keyword },
    ["@keyword.debug"]                    = { fg = c.warning },
    ["@keyword.exception"]                = { fg = c.error },
    ["@keyword.conditional"]              = { fg = c.keyword },
    ["@keyword.repeat"]                   = { fg = c.keyword },
    ["@keyword.directive"]                = { fg = c.keyword },

    ["@operator"]                         = { fg = c.operator }, -- Cyan

    -- =================================================================
    -- 6. PUNCTUATION
    -- =================================================================
    ["@punctuation.delimiter"]            = { fg = c.operator },
    ["@punctuation.bracket"]              = { fg = c.operator },
    ["@punctuation.special"]              = { fg = c.operator },

    -- =================================================================
    -- 7. MARKUP
    -- =================================================================
    ["@comment"]                          = style({ fg = c.fg_dark }, opts.styles.comments),
    ["@comment.error"]                    = { fg = c.error },
    ["@comment.warning"]                  = { fg = c.warning },
    ["@comment.todo"]                     = { fg = c.bg, bg = c.func, bold = true },
    ["@markup.strong"]                    = { fg = c.func, bold = true },
    ["@markup.italic"]                    = { fg = c.keyword, italic = true },
    ["@markup.heading"]                   = { fg = c.func, bold = true },
    ["@markup.link"]                      = { fg = c.type },
    ["@markup.link.url"]                  = { fg = c.info, underline = true },
    ["@markup.quote"]                     = { fg = c.type, italic = true },

    -- =================================================================
    -- 8. LSP SEMANTIC TOKEN OVERRIDES (Hardcoded)
    -- =================================================================
    ["@lsp.type.class"]                   = { fg = c.type },
    ["@lsp.type.struct"]                  = { fg = c.type },
    ["@lsp.type.enum"]                    = { fg = c.type },
    ["@lsp.type.interface"]               = { fg = c.type },
    ["@lsp.type.type"]                    = { fg = c.type },
    ["@lsp.type.namespace"]               = { fg = c.type },

    ["@lsp.type.function"]                = { fg = c.func },
    ["@lsp.type.method"]                  = { fg = c.func },

    ["@lsp.type.parameter"]               = { fg = c.fg, italic = true },
    ["@lsp.type.property"]                = { fg = c.type },
    ["@lsp.type.variable"]                = { fg = c.fg }, -- Keep white
    ["@lsp.mod.readonly"]                 = { italic = true },

    -- C++ Specific LSP
    ["@lsp.typemod.method.declaration"]   = { fg = c.func, bold = true },
    ["@lsp.typemod.function.declaration"] = { fg = c.func, bold = true },
  }

  -- =================================================================
  -- 9. LEGACY COMPATIBILITY (For older nvim-treesitter versions)
  -- =================================================================
  -- If your Treesitter uses old names, these ensure colors still apply
  groups["@parameter"]             = groups["@variable.parameter"]
  groups["@field"]                 = groups["@variable.member"]
  groups["@property"]              = groups["@variable.member"]
  groups["@namespace"]             = groups["@module"]
  groups["@float"]                 = groups["@number.float"]
  groups["@string.special.symbol"] = groups["@character.special"]

  groups["@text"]                  = { fg = c.fg }
  groups["@text.strong"]           = groups["@markup.strong"]
  groups["@text.emphasis"]         = groups["@markup.italic"]
  groups["@text.title"]            = groups["@markup.heading"]
  groups["@text.literal"]          = { fg = c.string }
  groups["@text.uri"]              = groups["@markup.link.url"]

  -- Method/Call Aliases
  groups["@method"]                = groups["@function.method"]
  groups["@method.call"]           = groups["@function.method.call"]

  return groups
end

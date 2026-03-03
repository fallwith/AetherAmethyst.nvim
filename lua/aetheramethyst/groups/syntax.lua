return function(c, opts, style)
  return {
    -- 1. CORE VIM SYNTAX
    Comment = style({ fg = c.fg_dark }, opts.styles.comments),
    Constant = { fg = c.constant },
    String = { fg = c.string },
    Character = { fg = c.string },
    Number = { fg = c.number },
    Boolean = { fg = c.number, bold = true },
    Float = { fg = c.number },

    -- Identifiers (Data = White)
    Identifier = style({ fg = c.fg }, opts.styles.variables),

    -- Functions (Action = Pink)
    Function = style({ fg = c.func }, opts.styles.functions),

    -- Keywords (Logic = Blue-Violet)
    Statement = style({ fg = c.keyword }, opts.styles.keywords),
    Conditional = style({ fg = c.keyword }, opts.styles.keywords),
    Repeat = style({ fg = c.keyword }, opts.styles.keywords),
    Label = { fg = c.keyword },
    Operator = { fg = c.operator },
    Keyword = style({ fg = c.keyword }, opts.styles.keywords),
    Exception = { fg = c.error },

    -- Preprocessor
    PreProc = { fg = c.keyword },
    Include = { fg = c.keyword },
    Define = { fg = c.keyword },
    Macro = { fg = c.func },

    -- Types (Structure = Lavender)
    Type = { fg = c.type },
    StorageClass = { fg = c.keyword },
    Structure = { fg = c.keyword },
    Typedef = { fg = c.keyword },

    Special = { fg = c.operator },
    Todo = { fg = c.bg, bg = c.func, bold = true },
    Error = { fg = c.error, bold = true },
    Underlined = { underline = true },

    -- 2. C / C++ REGEX SYNTAX (The Backup Engine)
    cType = { fg = c.type },
    cStructure = { fg = c.keyword }, -- class, struct
    cStorageClass = { fg = c.keyword },
    cInclude = { fg = c.keyword },
    cPreProc = { fg = c.keyword },
    cDefine = { fg = c.keyword },

    cppType = { fg = c.type },         -- Classes -> Lavender
    cppStructure = { fg = c.keyword }, -- class -> Keyword
    cppModifier = { fg = c.keyword },  -- public, private
    cppAccess = { fg = c.keyword },
    cppOperator = { fg = c.operator },
    cppStatement = { fg = c.keyword },
    cppFunction = { fg = c.func },
    cppFuncName = { fg = c.func },
    cppMethod = { fg = c.func },

    -- 3. MARKDOWN
    markdownHeadingDelimiter = { fg = c.operator },
    markdownH1 = { fg = c.func, bold = true },
    markdownH2 = { fg = c.keyword, bold = true },
    markdownH3 = { fg = c.type, bold = true },
    markdownH4 = { fg = c.number, bold = true },
    markdownH5 = { fg = c.string, bold = true },
    markdownH6 = { fg = c.fg_dark, bold = true },
    markdownLinkText = { fg = c.type, underline = true },
    markdownUrl = { fg = c.fg_dark },
    markdownCode = { fg = c.string, bg = c.bg_highlight },
    markdownCodeBlock = { fg = c.fg, bg = c.bg_highlight },
    markdownCodeDelimiter = { fg = c.operator },

    -- 4. HTML
    htmlTag = { fg = c.operator },
    htmlEndTag = { fg = c.operator },
    htmlTagName = { fg = c.keyword },
    htmlArg = { fg = c.type, italic = true },
    htmlLink = { fg = c.type, underline = true },
    htmlString = { fg = c.string },
  }
end

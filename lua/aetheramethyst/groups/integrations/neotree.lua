return function(c, opts)
  return {
    NeoTreeNormal = { bg = opts.transparent and "NONE" or c.bg_sidebar },
    NeoTreeNormalNC = { bg = opts.transparent and "NONE" or c.bg_sidebar },

    -- Root (Project Name) -> Pink (Function/Action)
    NeoTreeRootName = { fg = c.func, bold = true, italic = true },

    -- Directories -> Blue/Violet (Keyword/Logic)
    NeoTreeDirectoryIcon = { fg = c.keyword },
    NeoTreeDirectoryName = { fg = c.keyword },

    -- Files -> White
    NeoTreeFileName = { fg = c.fg },
    NeoTreeFileIcon = { fg = c.type }, -- Default icon color

    -- Git Status
    NeoTreeGitAdded = { fg = c.add },
    NeoTreeGitModified = { fg = c.change },
    NeoTreeGitDeleted = { fg = c.delete },
    NeoTreeIndentMarker = { fg = c.bg_active },
  }
end

local M = {}

M.defaults = {
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = { italic = true },
    keywords = { italic = true },
    functions = { bold = true },
    variables = {},
    sidebars = "dark",
    floats = "dark",
  },
  -- Integrations default to TRUE
  integrations = {
    cmp = true,
    gitsigns = true,
    neotree = true,
    telescope = true,
    mason = true,
    whichkey = true,
    dashboard = true,
    native_lsp = true,
    render_markdown = true,
    blink = true,
    bufferline = true,
    snacks = true,
  },
}

M.options = vim.deepcopy(M.defaults)

function M.setup(options)
  M.options = vim.tbl_deep_extend("force", M.defaults, options or {})
end

return M

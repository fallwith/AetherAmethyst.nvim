return function(c, opts)
	return {
		TelescopeNormal = { bg = opts.transparent and "NONE" or c.bg_float },
		TelescopeBorder = { fg = c.border, bg = opts.transparent and "NONE" or c.bg_float },
		TelescopePromptNormal = { bg = c.bg_active },
		TelescopePromptBorder = { fg = c.func, bg = c.bg_active },
		TelescopeTitle = { fg = c.bg, bg = c.func, bold = true },
		TelescopeSelection = { bg = c.selection, bold = true },
	}
end

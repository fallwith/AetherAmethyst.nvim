-- lua/aetheramethyst/groups/integrations/render_markdown.lua
return function(c, opts)
	local headers = {
		c.func, -- H1: Pink
		c.keyword, -- H2: Blue-Violet
		c.type, -- H3: Lavender
		c.number, -- H4: Vivid Violet
		c.string, -- H5: Rose
		c.fg_dark, -- H6: Muted Purple
	}

	local groups = {
		RenderMarkdownSuccess = { fg = c.add }, -- Lavender
		RenderMarkdownInfo = { fg = c.info }, -- Lavender
		RenderMarkdownHint = { fg = c.hint }, -- Blue-Violet
		RenderMarkdownWarn = { fg = c.warning }, -- Gold
		RenderMarkdownError = { fg = c.error }, -- Pink-Red

		-- Elements
		RenderMarkdownCode = { bg = c.bg_highlight },
		RenderMarkdownCodeInline = { fg = c.string, bg = c.bg_highlight },
		RenderMarkdownBullet = { fg = c.operator }, -- Cyan is okay for small dots
		RenderMarkdownQuote = { fg = c.type, italic = true },
	}

	for i, color in ipairs(headers) do
		groups["RenderMarkdownH" .. i] = { fg = color, bold = true, bg = c.bg }
		groups["RenderMarkdownH" .. i .. "Bg"] = { bg = c.bg, fg = color }
	end

	return groups
end

return function(c, opts)
	return {
		DashboardHeader = { fg = c.func },
		DashboardCenter = { fg = c.type },
		DashboardFooter = { fg = c.fg_dark },
		DashboardShortCut = { fg = c.keyword },
	}
end

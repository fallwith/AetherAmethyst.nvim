local M = {}

function M.apply(group_func, colors, config)
	local opts = config.options
	local function style(base, style_opts)
		return vim.tbl_extend("force", base, style_opts or {})
	end

	return group_func(colors, opts, style)
end

return M

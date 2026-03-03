return function(c, opts)
  local bar_bg = c.bg                -- The "Void" (Editor Background)
  local inactive_bg = c.bg_highlight -- The "Depth" (Inactive Tabs)

  return {
    -- 1. THE BAR BACKGROUND
    fill = {
      fg = c.fg_dark,
      bg = bar_bg,
    },

    -- 2. INACTIVE BUFFERS (The "Background" items)
    background = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    buffer_visible = {
      fg = c.fg,
      bg = bar_bg, -- Visible in other windows = lighter than inactive
    },

    -- 3. ACTIVE BUFFER (The Focus)
    buffer_selected = {
      fg = c.func, -- Pink/Magenta Text
      bg = bar_bg, -- Merges with Fill for "Floating" effect
      bold = true,
      italic = true,
    },

    -- 4. TABPAGES (Native Vim Tabs)
    tab = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    tab_selected = {
      fg = c.func,
      bg = bar_bg,
    },
    tab_close = {
      fg = c.error,
      bg = inactive_bg,
    },

    -- 5. SEPARATORS (The Critical "Black Line" Fix)
    -- Logic: fg = The "Cut" color (Void), bg = The Tab color
    separator = {
      fg = bar_bg,
      bg = inactive_bg,
    },
    separator_visible = {
      fg = bar_bg,
      bg = bar_bg,
    },
    separator_selected = {
      fg = bar_bg,
      bg = bar_bg,
    },

    -- TAB SEPARATORS
    tab_separator = {
      fg = bar_bg,
      bg = inactive_bg,
    },
    tab_separator_selected = {
      fg = bar_bg,
      bg = bar_bg,
      sp = c.func,
      underline = true,
    },

    -- 6. CLOSE BUTTONS
    close_button = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    close_button_visible = {
      fg = c.fg,
      bg = bar_bg,
    },
    close_button_selected = {
      fg = c.error,
      bg = bar_bg,
    },

    -- 7. DIAGNOSTICS (HINT)
    hint = {
      fg = c.hint,
      bg = inactive_bg,
      sp = c.hint,
    },
    hint_visible = {
      fg = c.hint,
      bg = bar_bg,
    },
    hint_selected = {
      fg = c.hint,
      bg = bar_bg,
      sp = c.hint,
      bold = true,
      italic = true,
    },
    hint_diagnostic = {
      fg = c.hint,
      bg = inactive_bg,
      sp = c.hint,
    },
    hint_diagnostic_visible = {
      fg = c.hint,
      bg = bar_bg,
    },
    hint_diagnostic_selected = {
      fg = c.hint,
      bg = bar_bg,
      sp = c.hint,
      bold = true,
      italic = true,
    },

    -- 8. DIAGNOSTICS (INFO)
    info = {
      fg = c.info,
      bg = inactive_bg,
      sp = c.info,
    },
    info_visible = {
      fg = c.info,
      bg = bar_bg,
    },
    info_selected = {
      fg = c.info,
      bg = bar_bg,
      sp = c.info,
      bold = true,
      italic = true,
    },
    info_diagnostic = {
      fg = c.info,
      bg = inactive_bg,
      sp = c.info,
    },
    info_diagnostic_visible = {
      fg = c.info,
      bg = bar_bg,
    },
    info_diagnostic_selected = {
      fg = c.info,
      bg = bar_bg,
      sp = c.info,
      bold = true,
      italic = true,
    },

    -- 9. DIAGNOSTICS (WARNING)
    warning = {
      fg = c.warning,
      bg = inactive_bg,
      sp = c.warning,
    },
    warning_visible = {
      fg = c.warning,
      bg = bar_bg,
    },
    warning_selected = {
      fg = c.warning,
      bg = bar_bg,
      sp = c.warning,
      bold = true,
      italic = true,
    },
    warning_diagnostic = {
      fg = c.warning,
      bg = inactive_bg,
      sp = c.warning,
    },
    warning_diagnostic_visible = {
      fg = c.warning,
      bg = bar_bg,
    },
    warning_diagnostic_selected = {
      fg = c.warning,
      bg = bar_bg,
      sp = c.warning,
      bold = true,
      italic = true,
    },

    -- 10. DIAGNOSTICS (ERROR)
    error = {
      fg = c.error,
      bg = inactive_bg,
      sp = c.error,
    },
    error_visible = {
      fg = c.error,
      bg = bar_bg,
    },
    error_selected = {
      fg = c.error,
      bg = bar_bg,
      sp = c.error,
      bold = true,
      italic = true,
    },
    error_diagnostic = {
      fg = c.error,
      bg = inactive_bg,
      sp = c.error,
    },
    error_diagnostic_visible = {
      fg = c.error,
      bg = bar_bg,
    },
    error_diagnostic_selected = {
      fg = c.error,
      bg = bar_bg,
      sp = c.error,
      bold = true,
      italic = true,
    },

    -- 11. GENERAL DIAGNOSTIC FALLBACK
    diagnostic = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    diagnostic_visible = {
      fg = c.fg,
      bg = bar_bg,
    },
    diagnostic_selected = {
      fg = c.func,
      bg = bar_bg,
      bold = true,
      italic = true,
    },

    -- 12. MODIFIED STATUS (The "Unsaved" Dot)
    modified = {
      fg = c.change,
      bg = inactive_bg,
    },
    modified_visible = {
      fg = c.change,
      bg = bar_bg,
    },
    modified_selected = {
      fg = c.change,
      bg = bar_bg,
    },

    -- 13. DUPLICATE FILE NAMES
    duplicate = {
      fg = c.fg_dark,
      bg = inactive_bg,
      italic = true,
    },
    duplicate_visible = {
      fg = c.fg_dark,
      bg = bar_bg,
      italic = true,
    },
    duplicate_selected = {
      fg = c.fg_dark,
      bg = bar_bg,
      italic = true,
    },

    -- 14. INDICATORS (The vertical bar)
    indicator_visible = {
      fg = bar_bg, -- Hidden for visible
      bg = bar_bg,
    },
    indicator_selected = {
      fg = c.func, -- Pink Bar for active
      bg = bar_bg,
    },

    -- 15. PICK MODE (Jump Mode)
    pick = {
      fg = c.func,
      bg = inactive_bg,
      bold = true,
      italic = true,
    },
    pick_visible = {
      fg = c.func,
      bg = bar_bg,
      bold = true,
      italic = true,
    },
    pick_selected = {
      fg = c.func,
      bg = bar_bg,
      bold = true,
      italic = true,
    },

    -- 16. OFFSETS & TRUNCATION
    offset_separator = {
      fg = bar_bg,
      bg = bar_bg,
    },
    trunc_marker = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    numbers = {
      fg = c.fg_dark,
      bg = inactive_bg,
    },
    numbers_visible = {
      fg = c.fg,
      bg = bar_bg,
    },
    numbers_selected = {
      fg = c.func,
      bg = bar_bg,
      bold = true,
      italic = true,
    },
  }
end

hl.config({
	general = {
		layout = "scrolling",
		border_size = 2,
		gaps_in = 4,
		gaps_out = { top = 6, left = 8, right = 8, bottom = 8 },
	},

	group = {
		auto_group = true,
		groupbar = {
			enabled = false,
		},
	},

	scrolling = {
		fullscreen_on_one_column = false,
		column_width = 1.0,
		focus_fit_method = 0,
	},
})

hl.window_rule({
	match = { class = ".*" },
	group = "set always",
})

hl.config({
	general = {
		col = {
			active_border = "#83a598",
			inactive_border = "#504945",
		},
	},

	decoration = {
		inactive_opacity = 0.8,
		dim_inactive = true,
		dim_strength = 0.2,
		rounding = 15,
		-- screen_shader = -- set to a vcr shader later
		blur = { -- make this work later
			enabled = true,
			size = 8,
			passes = 10,
			ignore_opacity = true,
			variant = "ripple",
		},
	},

	group = {
		col = {
			border_active = "#83a598",
			border_inactive = "#504945",
		},
	},
})

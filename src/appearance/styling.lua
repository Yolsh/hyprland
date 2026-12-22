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
	},

	group = {
		col = {
			border_active = "#83a598",
			border_inactive = "#504945",
		},
	},
})

hl.env("XCURSOR_SIZE", "20")

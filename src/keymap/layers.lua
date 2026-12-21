return {
	setup = function(opts)
		hl.bind(opts.leader .. " + " .. opts.localleader, hl.dsp.submap(opts.name))

		hl.define_submap(opts.name, function()
			for _, mapping in ipairs(opts.keymap) do
				hl.bind(mapping[1], function()
					hl.dispatch(mapping.dispatch)
					hl.dispatch(hl.dsp.submap("reset"))
				end)
			end

			hl.bind("Escape", hl.dsp.submap("reset"))
		end)
	end,
}

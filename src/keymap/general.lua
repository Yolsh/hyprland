local keymap = {
	{ "Q", dispatch = hl.dsp.exec_cmd(Terminal) },
	{ "D", dispatch = hl.dsp.window.close() },

	{ "H", dispatch = hl.dsp.layout("focus l") },
	{ "J", dispatch = hl.dsp.group.next() },
	{ "K", dispatch = hl.dsp.group.prev() },
	{ "L", dispatch = hl.dsp.layout("focus r") },

	{
		"M",
		dispatch = function()
			hl.notification.create({
				text = "Black And White Focus Mode",
				timeout = 8000,
			})
		end,
	},
}

for i = 1, 9 do
	table.insert(keymap, { tostring(i), dispatch = hl.dsp.group.active({ index = i }) })
end

return {
	setup = function(opts)
		for _, mapping in ipairs(keymap) do
			hl.bind(opts.leader .. " + " .. mapping[1], mapping.dispatch)
		end
	end,
}

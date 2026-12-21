local function move(dir, offset)
	local active_index
	local windows = hl.get_windows()
	for i, w in ipairs(windows) do
		if w.active then
			active_index = i
			break
		end
	end

	if windows[active_index + offset] then
		hl.dispatch(hl.dsp.window.move({ into_or_create_group = dir }))
	else
		hl.dispatch(hl.dsp.window.move({ direction = dir, group_aware = true }))
		if not hl.get_active_window().group then
			hl.dispatch(hl.dsp.group.toggle())
		end
	end
end

return {
	{
		"H",
		dispatch = function()
			move("l", -1)
		end,
	},

	{
		"L",
		dispatch = function()
			move("r", 1)
		end,
	},
}

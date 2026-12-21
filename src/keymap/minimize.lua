local function mv_min(index)
	if hl.get_workspace("special:minimized-" .. index) then
		hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = "tag:minimized-" .. index }))
		hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized-" .. index }))
	else
		hl.dispatch(hl.dsp.window.tag({ tag = "minimized-" .. index, window = hl.get_active_window() }))
		hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized-" .. index, follow = false }))
	end
end

local keymap = {}

for i = 1, 4 do
	table.insert(keymap, {
		tostring(i),
		dispatch = function()
			mv_min(i)
		end,
	})
end

return keymap

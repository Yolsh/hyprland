local beziers = {
	{ name = "HeavyOvershoot", points = { 0.53, 0.51, 0.4, 1.22 } },
	{ name = "LightOvershoot", points = { 0.53, 0.51, 0.4, 1.22 } },

	{ name = "SmoothIn", points = { 0.25, 1, 0.5, 1 } },

	{ name = "HeavySpring", mass = 1.3, stiffness = 480, dampening = 37 },
	{ name = "MediumSpring", stiffness = 480, dampening = 36 },
	{ name = "LooseSpring", dampening = 31, stiffness = 480 },
}

for _, bezier in ipairs(beziers) do
	if bezier.points then
		hl.curve(bezier.name, {
			type = "bezier",
			points = { { bezier.points[1], bezier.points[2] }, { bezier.points[3], bezier.points[4] } },
		})
	elseif bezier.stiffness then
		hl.curve(bezier.name, {
			type = "spring",
			mass = bezier.mass or 1,
			stiffness = bezier.stiffness,
			dampening = bezier.dampening,
		})
	end
end

local animations = {
	{ leaf = "windows", speed = 2, spring = "HeavySpring", style = "slide right" },
	{ leaf = "windowsOut", speed = 2, bezier = "HeavyOvershoot", style = "popin 30%" },

	{ leaf = "fade", speed = 2, bezier = "SmoothIn" },
}

for _, anim in ipairs(animations) do
	if anim.bezier then
		hl.animation({
			leaf = anim.leaf,
			enabled = true,
			speed = anim.speed,
			bezier = anim.bezier or "",
			style = anim.style or "",
		})
	elseif anim.spring then
		hl.animation({
			leaf = anim.leaf,
			enabled = true,
			speed = anim.speed,
			spring = anim.spring or "",
			style = anim.style or "",
		})
	end
end

local function printTable(tbl, indent)
	local ret = ""
	indent = indent or 0

	for key, value in pairs(tbl) do
		local spacing = string.rep("  ", indent)

		if type(value) == "table" then
			ret = ret .. spacing .. tostring(key) .. " = {" .. "\n"
			ret = ret .. printTable(value, indent + 1)
			ret = ret .. spacing .. "}" .. "\n"
		else
			ret = ret .. spacing .. tostring(key) .. " = " .. tostring(value) .. "\n"
		end
	end
	return ret
end

function DebugPrint(str)
	if type(str) == "table" then
		str = printTable(str)
	elseif type(str) ~= "string" then
		str = tostring(str)
	end

	hl.notification.create({
		text = str,
		timeout = 8000,
	})
end

DebugPrint("HELLO")

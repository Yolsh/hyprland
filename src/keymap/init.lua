local leader = "SUPER"

require("keymap.general").setup({
	leader = leader,
})

require("keymap.layers").setup({
	leader = leader,
	localleader = "G",
	name = "group",
	keymap = require("keymap.group"),
})

require("keymap.layers").setup({
	leader = leader,
	localleader = "Minus",
	name = "minimize",
	keymap = require("keymap.minimize"),
})

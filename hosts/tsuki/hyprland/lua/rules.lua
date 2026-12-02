--- window rules
hl.window_rule({
	name = "Battle.net",
	match = {
		title = "Battle.net",
	},
	float = true,
})
--- layer rules
hl.layer_rule({
	name = "noctalia-no-anim",
	match = {
		namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
	},
	no_anim = true,
})
hl.layer_rule({
	name = "noctalia-blur",
	match = {
		namespace = "^noctalia-bar-default$",
	},
	ignore_alpha = 0,
	blur = true,
	blur_popups = true,
})

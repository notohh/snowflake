--- middle
hl.monitor({
	output = "DP-1",
	mode = "2560x1440@164.958",
	position = "1080x1080",
	scale = 1,
})
--- top
hl.monitor({
	output = "DP-2",
	mode = "1920x1080@144.001",
	position = "1400x0",
	scale = 1,
})
--- left
hl.monitor({
	output = "DP-3",
	mode = "1920x1080@60",
	position = "0x560",
	scale = 1,
	transform = 1,
})
--- right
hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "3640x560",
	scale = 1,
	transform = 3,
})

local bar = "noctalia"
local awww = "awww-daemon"
local streamdeck = "streamcontroller -b"
local hyprpolkit = "systemctl --user start hyprpolkitagent"

hl.on("hyprland.start", function()
	hl.exec_cmd(bar)
	hl.exec_cmd(awww)
	hl.exec_cmd(streamdeck)
	hl.exec_cmd(hyprpolkit)
end)

hl.env("HYPRCURSOR_THEME", "Bibata-Modern-Classic-Hyprcursor")
hl.env("HYPRCURSOR_SIZE", 24)

hl.config({
	general = {
		gaps_in = 5,
		gaps_out = 20,
		border_size = 2,
		col = {
			active_border = { colors = { "rgba(c84b56ff)", "rgba(48b0bdff)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = false,
		allow_tearing = true,
		layout = "scrolling",
	},
	input = {
		kb_layout = "us",
		follow_mouse = 1,
		sensitivity = -0.5,
	},
	decoration = {
		rounding = 10,
		rounding_power = 2,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = true,
			range = 60,
			render_power = 4,
			offset = { 0, 5 },
			color = "rgba(00000099)",
		},
		blur = {
			enabled = true,
			size = 6,
			passes = 3,
			vibrancy = 0.1696,
			xray = true,
		},
	},
	animations = {
		enabled = true,
	},
	scrolling = {
		fullscreen_on_one_column = true,
		follow_focus = 0,
		direction = "right",
	},
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = false,
		mouse_move_enables_dpms = true,
	},
	layers = {
		allow_new_top_layers_over_existing_fullscreen = true,
	},
})

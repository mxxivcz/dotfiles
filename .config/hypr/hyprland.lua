------------------
---- MONITORS ----
------------------

hl.monitor({ output = "", mode = "preferred", position = "auto", scale = "auto" })
hl.monitor({ output = "DP-1", disabled = true })
hl.monitor({ output = "DP-2", disabled = true })
hl.monitor({ output = "DP-3", disabled = true })

hl.monitor({ output = "desc:BOE NE135A1M-NY1", mode = "2880x1920", position = "auto", scale = "2" })
hl.monitor({ output = "desc:Lenovo Group Limited P27h-20", mode = "2560x1440", position = "auto", scale = "1" })
hl.monitor({
	output = "desc:Crestron Electronics Inc. AirMedia",
	mode = "1440x960",
	position = "auto",
	scale = "1",
	mirror = "eDP-1",
})
hl.monitor({
	output = "desc:Crestron Electronics Inc. Crestron",
	mode = "1440x960",
	position = "auto",
	scale = "1",
	mirror = "eDP-1",
})
hl.monitor({ output = "desc:HP Inc. HP Z32", mode = "3840x2160", position = "auto", scale = "1" })
hl.monitor({ output = "desc:ZPR Paper Monitor", mode = "preferred", position = "auto", scale = "1" })

--------------------
---- WORKSPACES ----
--------------------

for i = 1, 5 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "eDP-1" })
end
for i = 6, 9 do
	hl.workspace_rule({ workspace = tostring(i), monitor = "desc:HP Inc. HP Z32" })
end
hl.workspace_rule({ workspace = "0", monitor = "desc:ZPR Paper Monitor" })

hl.workspace_rule({ workspace = "6", layout = "master" })
hl.workspace_rule({ workspace = "7", layout = "master" })
-- hl.workspace_rule({ workspace = "8", layout = "master" })
-- hl.workspace_rule({ workspace = "6", layout = "scrolling" })
-- hl.workspace_rule({ workspace = "7", layout = "monocle" })

-- "Smart gaps" / "No gaps when only"
hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
hl.workspace_rule({ workspace = "f[1]", gaps_out = 0, gaps_in = 0 })
hl.window_rule({
	name = "smart-gaps-border",
	match = { float = false, workspace = "w[tv1]" },
	border_size = 0,
})

-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
	hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
	-- hl.exec_cmd("hyprpm reload -n")
	hl.exec_cmd("hypridle")
	hl.exec_cmd("dunst")
	hl.exec_cmd("waybar --config ~/.config/waybar/config-hyprland.jsonc")
	hl.exec_cmd(
		"swaybg --mode fit --image '~/Pictures/framework-wallpaper-pack/Framework Laptop 13 Pro Wallpapers/FW 13 Pro Wallpaper 6 - updated.png'"
	)
end)

-- Runs on every config (re)load, like `exec =` did
-- hl.exec_cmd("~/.local/bin/xdph.sh")

-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")

-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
	debug = {
		disable_logs = false,
	},
	general = {
		gaps_in = 5,
		gaps_out = 0,
		border_size = 4,
		col = {
			active_border = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 },
			inactive_border = "rgba(595959aa)",
		},
		resize_on_border = true,
		allow_tearing = false,
		-- layout = "master",
	},
	decoration = {
		rounding = 0,
		active_opacity = 1.0,
		inactive_opacity = 1.0,
		shadow = {
			enabled = true,
			range = 4,
			render_power = 3,
			color = 0xee1a1a1a,
		},
		blur = {
			enabled = true,
			size = 3,
			passes = 1,
			vibrancy = 0.1696,
		},
	},
	dwindle = {
		preserve_split = true,
		force_split = 2,
	},
	group = {
		group_on_movetoworkspace = true,
		groupbar = {
			render_titles = false,
			indicator_height = 0,
			indicator_gap = 4,
			height = 4,
			gaps_in = 4,
			gaps_out = 0,
			col = {
				active = "rgba(33ccffcc)",
				inactive = "rgba(303030cc)",
			},
			gradients = true,
			gradient_rounding = 2,
			gradient_round_only_edges = false,
			blur = true,
		},
	},
	animations = {
		enabled = false,
	},
	misc = {
		force_default_wallpaper = 1,
		disable_hyprland_logo = true,
		focus_on_activate = false,
	},
	scrolling = {
		column_width = 0.96,
		focus_fit_method = 0, -- center
	},
	master = {
		orientation = "center",
		slave_count_for_center_master = 0,
		mfact = 0.4,
	},
	binds = {
		allow_workspace_cycles = true,
		movefocus_cycles_groupfirst = true,
	},
})

---------------
---- INPUT ----
---------------

hl.config({
	input = {
		kb_layout = "us",
		kb_variant = "intl",
		kb_model = "",
		kb_options = "",
		kb_rules = "",

		follow_mouse = 1,
		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.

		touchpad = {
			natural_scroll = false,
		},
	},
})

hl.device({
	name = "ahokore-v2-keyboard",
	kb_layout = "us",
	kb_variant = "intl",
})

hl.gesture({
	fingers = 3,
	direction = "horizontal",
	action = "workspace",
})

---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Lid switch
hl.bind("switch:off:Lid Switch", hl.dsp.exec_cmd("~/.local/bin/clamshell-mode.sh open"), { locked = true })
hl.bind("switch:on:Lid Switch", hl.dsp.exec_cmd("~/.local/bin/clamshell-mode.sh close"), { locked = true })

hl.bind("super + backspace", hl.dsp.window.close())
hl.bind("super + alt + e", hl.dsp.exit())
hl.bind("super + s", hl.dsp.window.float({ action = "toggle" }))
hl.bind("super + f", hl.dsp.exec_cmd("rofi -show combi"))

hl.bind("super + b", hl.dsp.exec_cmd("~/.local/bin/bzmenu --launcher rofi"))
hl.bind("super + q", hl.dsp.exec_cmd("~/.local/bin/rofi-network-manager"))
hl.bind("super + c", hl.dsp.exec_cmd("playerctl --all-players play-pause"))
hl.bind("super + v", hl.dsp.exec_cmd([[grim -g "$(slurp)" - | magick convert -shave 2x2 - - | swappy -f -]]))
hl.bind(
	"super + alt + v",
	hl.dsp.exec_cmd([[grim -g "$(slurp)" - | magick convert -shave 2x2 -trim - - | swappy -f -]])
)

hl.bind("super + semicolon", hl.dsp.focus({ workspace = "previous" }))
hl.bind("super + w", hl.dsp.group.toggle())

hl.bind("super + h", hl.dsp.focus({ direction = "left" }))
hl.bind("super + j", hl.dsp.focus({ direction = "down" }))
hl.bind("super + l", hl.dsp.focus({ direction = "right" }))
hl.bind("super + k", hl.dsp.focus({ direction = "up" }))

-- Move window (or group)
hl.bind("super + shift + h", hl.dsp.window.move({ direction = "left", group_aware = true }))
hl.bind("super + shift + j", hl.dsp.window.move({ direction = "down", group_aware = true }))
hl.bind("super + shift + k", hl.dsp.window.move({ direction = "up", group_aware = true }))
hl.bind("super + shift + l", hl.dsp.window.move({ direction = "right", group_aware = true }))

hl.bind("super + shift + o", hl.dsp.window.move({ out_of_group = true }))

-- Reorder window inside group
hl.bind("super + alt + h", hl.dsp.group.move_window({ forward = false }))
hl.bind("super + alt + j", hl.dsp.group.move_window({ forward = true }))
hl.bind("super + alt + k", hl.dsp.group.move_window({ forward = false }))
hl.bind("super + alt + l", hl.dsp.group.move_window({ forward = true }))

local wsKeys = {
	{ "1", "y" },
	{ "2", "u" },
	{ "3", "i" },
	{ "4", "o" },
	{ "5", "p" },
	{ "6", "n" },
	{ "7", "m" },
	{ "8", "comma" },
	{ "9", "period" },
	{ "0", "slash" },
}
for i, keys in ipairs(wsKeys) do
	for _, key in ipairs(keys) do
		hl.bind("super + " .. key, hl.dsp.focus({ workspace = i }))
		hl.bind("super + shift + " .. key, hl.dsp.window.move({ workspace = i }))
	end
end

-- Scratchpads
hl.bind("super + space", hl.dsp.workspace.toggle_special("scratchpad"))

-- Media / brightness keys
hl.bind(
	"XF86AudioRaiseVolume",
	hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioLowerVolume",
	hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind(
	"XF86AudioMicMute",
	hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
	{ locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl s 10%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl s 10%-"), { locked = true, repeating = true })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

hl.bind("super + alt + f", hl.dsp.window.fullscreen())

hl.bind("super + mouse:272", hl.dsp.window.drag(), { mouse = true })

----------------------
---- WINDOW RULES ----
----------------------

hl.window_rule({
	name = "Papers",
	match = { class = "org.gnome.Papers" },
	fullscreen_state = "0 0",
})

hl.window_rule({
	name = "orgmode-work",
	match = { class = "orgmode-work" },
	float = true,
	center = true,
	size = "1199 897",
	border_size = 5,
	workspace = "special:scratchpad",
})

hl.window_rule({
	name = "zoom-toolbar",
	match = { class = "zoom", title = "as_toolbar" },
	border_size = 0,
})

hl.window_rule({
	name = "pebble-qemu",
	match = { class = "qemu-pebble" },
	float = true,
	pin = true,
	size = "200 228",
	move = "1200 100",
	-- center      = true,
	-- size        = "1199 897",
	-- border_size = 5,
})

-- JetBrains IDEs
hl.window_rule({
	name = "jetbrains-splash",
	match = { class = "jetbrains-.*", title = "splash", float = true },
	center = true,
	no_focus = true,
})

hl.window_rule({
	name = "jetbrains-win-popups",
	match = { class = "jetbrains-.*", title = "win.*", float = true },
	no_focus = true,
})

hl.window_rule({
	name = "jetbrains-floats",
	match = { class = "jetbrains-.*", float = true },
	no_blur = true,
	no_initial_focus = true,
	opacity = "1 override 1 override 1",
})

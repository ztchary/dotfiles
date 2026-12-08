local f = io.popen("uname -n")
local conf = require(f:read("*l"))
f:close()

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("GTK_THEME", "Adwaita-dark")
hl.env("QT_STYLE_OVERRIDE", "Adwaita-Dark")
hl.env("HYPRSHOT_DIR", "pics/screenshots")

hl.on("hyprland.start", function ()
	hl.exec_cmd("hyprpaper")
	hl.exec_cmd("mako")
	hl.exec_cmd("foot -s")
	conf.start()
end)

hl.config({
	general = {
		border_size = 0,
		gaps_in = 10,
		gaps_out = 20,
		allow_tearing = true
	},

	decoration = {
		shadow = { enabled = false },
		blur = { enabled = false }
	},

	animations = { enabled = false },

--	input = {
--		scroll_method = "on_button_down",
--		scroll_button = 274
--	},

	misc = {
		disable_splash_rendering = true,
		disable_hyprland_logo = true,
		background_color = 0,
		middle_click_paste = false
	},

	cursor = { hide_on_key_press = conf.hidecursor },

	binds = { scroll_event_delay = 0 }
})

hl.window_rule({
	match = { class = "immy" },
	float = true
})

hl.bind("SUPER + CTRL + ALT + ESCAPE", hl.dsp.exec_cmd("shutdown now"))
hl.bind("SUPER + T", hl.dsp.exec_cmd("foot tmux"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + SHIFT + Q", hl.dsp.window.kill())
hl.bind("SUPER + F", hl.dsp.window.fullscreen({ action = "toggle" }))
hl.bind("SUPER + O", hl.dsp.window.float({ action = "toggle" }))
hl.bind("SUPER + R", hl.dsp.exec_cmd("pkill wofi || wofi"))
hl.bind("SUPER + B", hl.dsp.exec_cmd("firefox"))
hl.bind("SUPER + S", hl.dsp.exec_cmd("iwctl station wlan0 scan"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("~/.config/hypr/picker.sh"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region"))
hl.bind("SUPER + SHIFT + B", hl.dsp.exec_cmd("pkill waybar || waybar"))

local WS_FOCUS = "SUPER + "
local WS_WMOVE = "SUPER + SHIFT + "

hl.bind(WS_FOCUS .. "H", hl.dsp.focus({ direction = "left"  }))
hl.bind(WS_FOCUS .. "L", hl.dsp.focus({ direction = "right" }))
hl.bind(WS_FOCUS .. "K", hl.dsp.focus({ direction = "up"    }))
hl.bind(WS_FOCUS .. "J", hl.dsp.focus({ direction = "down"  }))
hl.bind(WS_FOCUS .. "TAB", hl.dsp.focus({ monitor = "+1" }))
hl.bind(WS_WMOVE .. "H", hl.dsp.window.move({ direction = "left"  }))
hl.bind(WS_WMOVE .. "L", hl.dsp.window.move({ direction = "right" }))
hl.bind(WS_WMOVE .. "K", hl.dsp.window.move({ direction = "up"    }))
hl.bind(WS_WMOVE .. "J", hl.dsp.window.move({ direction = "down"  }))
hl.bind(WS_WMOVE .. "TAB", hl.dsp.window.move({ monitor = "+1" }))

for i = 1, 9 do
	hl.bind(WS_FOCUS .. i, hl.dsp.focus({ workspace = "r~" .. i }))
	hl.bind(WS_WMOVE .. i, hl.dsp.window.move({ workspace = "r~" .. i }))
end

for i = 1, #conf.monitors do
	local ws = (i - 1) * 9
	for j = 1, 9 do
		hl.workspace_rule({ workspace = ws + j, monitor = conf.monitors[i] })
	end
end

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })


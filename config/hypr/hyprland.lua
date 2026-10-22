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

	input = {
		scroll_method = "on_button_down",
		scroll_button = 274
	},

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
hl.bind("SUPER + CTRL + ALT + SHIFT + ESCAPE", hl.dsp.exec_cmd("systemctl reboot --firmware-setup"))
hl.bind("SUPER + ESCAPE", hl.dsp.exit())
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

hl.bind("SUPER + h", hl.dsp.focus({ direction = "left"  }))
hl.bind("SUPER + l", hl.dsp.focus({ direction = "right" }))
hl.bind("SUPER + k", hl.dsp.focus({ direction = "up"    }))
hl.bind("SUPER + j", hl.dsp.focus({ direction = "down"  }))
hl.bind("SUPER + TAB", hl.dsp.focus({ workspace = "previous" }))
hl.bind("SUPER + SHIFT + h", hl.dsp.window.move({ direction = "left"  }))
hl.bind("SUPER + SHIFT + l", hl.dsp.window.move({ direction = "right" }))
hl.bind("SUPER + SHIFT + k", hl.dsp.window.move({ direction = "up"    }))
hl.bind("SUPER + SHIFT + j", hl.dsp.window.move({ direction = "down"  }))
hl.bind("SUPER + SHIFT + TAB", hl.dsp.window.move({ workspace = "previous" }))

for i = 1, 10 do
	hl.bind("SUPER + "..(i%10), hl.dsp.focus({ workspace = i }))
	hl.bind("SUPER + SHIFT + "..(i%10), hl.dsp.window.move({ workspace = i }))
	hl.workspace_rule({ workspace = i, monitor = i <= 5 and conf.monitor or conf.monitor2 })
end

hl.bind("SUPER + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })


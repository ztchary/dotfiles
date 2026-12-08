hl.bind("SUPER + A", hl.dsp.exec_cmd("wpctl set-default $(wpctl list audio sinks | awk '{ids[i++]=$1; if($0 ~ /\\*/) c=i-1} END {print ids[(c+1)%i]}')"))
hl.bind("SUPER + SHIFT + ALT + S", hl.dsp.exec_cmd("hyprshot -m region -- immy"))
hl.bind("SUPER + M", hl.dsp.exec_cmd("~/dev/marker/marker.sh"))
hl.bind("SUPER + mouse_up", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("SUPER + mouse_down", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("SUPER + SHIFT + mouse_up", hl.dsp.exec_cmd("pactl set-source-volume alsa_input.pci-0000_0e_00.6.analog-stereo +1%"))
hl.bind("SUPER + SHIFT + mouse_down", hl.dsp.exec_cmd("pactl set-source-volume alsa_input.pci-0000_0e_00.6.analog-stereo -1%"))
hl.bind("SUPER + EQUAL", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+"))
hl.bind("SUPER + MINUS", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"))
hl.bind("SUPER + BACKSPACE", hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"))
hl.bind("CTRL + SHIFT + Pause", hl.dsp.exec_cmd("obsctl record toggle"))
hl.bind("SHIFT + Pause", hl.dsp.exec_cmd("playerctl -p spotify play-pause"))
hl.bind("CTRL + Pause", hl.dsp.exec_cmd("bt-toggle"))
hl.bind("Pause", hl.dsp.exec_cmd("playerctl -p firefox play-pause"))
hl.bind("XF86PowerOff", hl.dsp.exec_cmd("foot"))

hl.window_rule({
	match = { class = "discord" },
	workspace = "10 silent"
})

hl.window_rule({
	match = { class = "Spotify" },
	workspace = "11 silent"
})

hl.window_rule({
	match = { class = "steam" },
	workspace = "12 silent"
})

hl.window_rule({
	match = { class = "opendeck" },
	workspace = "18 silent"
})

hl.on("window.open", function(w)
	if w.class ~= "zenity" then return end
	hl.dispatch(hl.dsp.window.close({ window = w }))
end)

hl.monitor({
	output = "DP-1",
	mode = "2560x1440@240",
	position = "0x0",
	scale = "1"
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "preferred",
	position = "2560x0",
	scale = "1",
	transform = 3
})

return {
	monitors = { "DP-1", "HDMI-A-1" },
	hidecursor = false,
	start = function()
		hl.exec_cmd("discord")
		hl.exec_cmd("spotify-launcher")
		hl.exec_cmd("steam")
		hl.exec_cmd("opendeck")
	end
}


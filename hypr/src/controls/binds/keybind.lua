local mainMod = "SUPER"

--rofi
hl.bind(mainMod .. " + D", hl.dsp.exec_cmd("pkill -x rofi || ~/.config/rofi/launchers/type-7/launcher.sh"))

--PowerOptions
hl.bind(mainMod .. " + escape", hl.dsp.exec_cmd("pkill -x rofi || ~/.config/rofi/powermenu/type-5/powermenu.sh"), { locked = true })

--Applets
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd("pkill -x rofi || ~/.config/rofi/applets/bin/apps.sh"))

--Tabs
hl.bind(mainMod .. " + Q", hl.dsp.window.close())

--Waybar
--bind = , R, exec, ~/.config/waybar/launch.sh
hl.bind(mainMod .. " + R", hl.dsp.exec_cmd("~/.config/waybar/scipts/launch.sh"))

--Fullscreen
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"}), {description = "Toggle Fullscreen"})

--FloatingWindow
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.window.float({action = "toggle"}), {description = "Floating window layout"})

--SplitOrientation
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"), {descrription = "Split orientation from vertical setup to horizontal and opp"})
hl.bind(mainMod .. " + K", hl.dsp.layout("swapsplit"), {description = "Change orientation of two window with each other"})

--Locksys
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock"))
hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

--Wallpaper
hl.bind(
	mainMod .. " + W",
	hl.dsp.exec_cmd("~/.config/quickshell/hyprquickpaper/toggle.sh ~/.config/quickshell/hyprquickpaper/shell.qml"),
	{ description = "Open HyprQuickPaper Wallpaper Picker" }
)
hl.bind(
	mainMod .. " + SHIFT + W",
	hl.dsp.exec_cmd("~/.config/quickshell/hyprquickpaper/toggle.sh ~/.config/quickshell/hyprquickpaper/settings.qml"),
	{ description = "Open HyprQuickPaper Layout Settings" }
)

--Terminal
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd("kitty"))

--Screenshot
hl.bind(mainMod.. " + S", hl.dsp.exec_cmd("hyprshot -m region --clipboard-only --freeze"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd("hyprshot -m region --freeze --raw | satty --filename -"))

--Clipboard
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd("pkill -x rofi || cliphist list | rofi -dmenu -theme ~/.config/rofi/clipboard.rasi | cliphist decode | wl-copy"))

--Focus
hl.bind(mainMod .. " + left", hl.dsp.focus({direction = "left"}), {description = "Move focus towards left"})
hl.bind(mainMod .. " + right", hl.dsp.focus({direction = "right"}), {description = "Move focus towards right"})
hl.bind(mainMod .. " + up", hl.dsp.focus({direction = "up"}), {description = "Move focus towards up"})
hl.bind(mainMod .. " + down", hl.dsp.focus({direction = "down"}), {description = "Move focus towards down"})

--Resize
hl.bind(mainMod .. " + SHIFT + right", hl.dsp.window.resize({x = 100, y = 0, relative = true}), {description = "resize 100px right"})
hl.bind(mainMod .. " + SHIFT + left", hl.dsp.window.resize({x = -100, y = 0, relative = true}), {description = "resize 100px left"})
hl.bind(mainMod .. " + SHIFT + up", hl.dsp.window.resize({x = 0, y = 100, relative = true}), {description = "resize 100px up"})
hl.bind(mainMod .. " + SHIFT + down", hl.dsp.window.resize({x = 0, y = -100, relative = true}), {description = "resize 100px down"})
--ThroughMouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

--Workspace
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ workspace = i })) --move workspace 1 - 0
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i })) --move app through workspace 1 - 0
end


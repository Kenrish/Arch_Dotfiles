hl.config({
    debug = {
        vfr = true
    }
})

local function apply_ac_profile()
    hl.config({
        animations = {enabled = true},
        decoration = {
            inactive_opacity = 0.9,
            blur = {enabled = false},
            shadow = {enabled = true},
        },
    })

    hl.animations({ leaf = "windows", enabled = "true", speed = 3, bezier = "overshot", style = "slide"})
    hl.animations({ leaf = "windowsOut", enabled = "true", speed = 10, bezier = "easeOutExpo"})
    hl.animations({ leaf = "windowsIn", enabled = "true", speed = 7, bezier = "easeOutBack"})
    hl.animations({ leaf = "windowsMove", enabled = "true", speed = 6, bezier = "easeInOutBack", style = "slide"})
    hl.animations({ leaf = "border", enabled = "true", speed = 5, bezier = "default"})
    hl.animations({ leaf = "fade", enabled = "true", speed = 5, bezier = "easeOutBack"})
    hl.animations({ leaf = "fadeDim", enabled = "true", speed = 5, bezier = "easeOutBack"})
    hl.animations({ leaf = "workspaces", enabled = "true", speed = 10, bezier = "easeOutBack"})
end

local function apply_battery_profile()
    hl.config({
        animations = {enabled = false},
        decoration = {
            inactive_opacity = 1.0,
            blur = {enabled = false},
            shadow = {enabled = false},
        },
    })

    hl.animations({ leaf = "windows", enabled = "false"})
    hl.animations({ leaf = "windowsOut", enabled = "false"})
    hl.animations({ leaf = "windowsIn", enabled = "false"})
    hl.animations({ leaf = "windowsMove", enabled = "false"})
    hl.animations({ leaf = "border", enabled = "false"})
    hl.animations({ leaf = "fade", enabled = "false"})
    hl.animations({ leaf = "fadeDim", enabled = "false"})
    hl.animations({ leaf = "workspaces", enabled = "false"})
end

local AC_PATH = "/sys/class/power_supply/AC0/online"
local function is_on_ac()
	local f = io.open(AC_PATH, "r")
	if not f then return true end
	local val = f:read("*l")
	f:close()
	return val == "1"
end

local last_state = nil
hl.timer(function()
	local on_ac = is_on_ac()
	if on_ac ~= last_state then
		last_state = on_ac
		if on_ac then
			apply_ac_profile()
			hl.print("[power] AC connected — animations enabled")
		else
			apply_battery_profile()
			hl.print("[power] On battery — animations disabled")
		end
	end
end, { timeout = 5000, type = "repeat" })

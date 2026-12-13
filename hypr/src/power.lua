hl.config({
    debug = {
        vfr = true
    }
})

local function apply_ac_profile()
    hl.config({
        animations = { enabled = true },
        decoration = {
            inactive_opacity = 0.9,
            blur = { enabled = false },
            shadow = { enabled = true },
        },
    })
end

local function apply_battery_profile()
    hl.config({
        animations = { enabled = false },
        decoration = {
            inactive_opacity = 1.0,
            blur = { enabled = false },
            shadow = { enabled = false },
        },
    })
end

local function find_ac_path()
    local p = io.popen("grep -lx Mains /sys/class/power_supply/*/type 2>/dev/null")
    if not p then return nil end
    local type_file = p:read("*l")
    p:close()
    if not type_file then return nil end
    return (type_file:gsub("type$", "online"))
end

local AC_PATH = find_ac_path()

local function is_on_ac()
    if not AC_PATH then return true end  -- no charger found, e.g. a desktop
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
            print("[power] AC connected, animations enabled")
        else
            apply_battery_profile()
            print("[power] On battery, animations disabled")
        end
    end
end, { timeout = 5000, type = "repeat" })

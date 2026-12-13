hl.config({
    input = {
        kb_layout   = "us",
        kb_variant  = "",
        kb_model    = "",
        kb_options  = "caps:super",
        kb_rules    = "",

        follow_mouse= 1,

        sensitivity = 0, -- -1, 0, 1 means no change

        touchpad    = {
            natural_scroll = true,
        },
    },
})

--3Finger gestures
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace"
})

hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = "scroll_move",
    scale = 0.9,
})

--2 Finger gestures
hl.gesture({
    fingers = 4,
    direction = "pinchin",
    action = function()
        hl.dispatch(hl.dsp.window.fullscreen({action = "set"}))
    end
})

hl.gesture({
    fingers = 4,
    direction = "pinchout",
    action = function()
        hl.dispatch(hl.dsp.window.fullscreen({action = "unset"}))
    end
})

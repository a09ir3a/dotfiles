local colors = require("colors")

local font = {
    family = "JetBrainsMono Nerd Font",
    style = "semibold",
    size = 12,
}

sbar.bar({
    height = 34,
    margin = 6,
    y_offset = 10,
    padding_left = 20,
    padding_right = 20,

    color = colors.bar.bg,
    border_color = colors.bar.border,
    border_width = 1,
    corner_radius = 8,
    blur_radius = 10,

    -- topmost = "window",
    -- render sketchybar on top of window
})

sbar.default({
    updates = "when_shown",
    icon = {
        font = font,
        color = colors.white,
    },
    label = {
        font = font,
        color = colors.white,
    },
    background = {
        height = 26,
        corner_radius = 9,
        border_width = 2,
    },
    popup = {
        background = {
            border_width = 2,
            corner_radius = 9,
            border_color = colors.popup.border,
            color = colors.popup.bg,
            shadow = { drawing = true },
        },
        blur_radius = 20,
    },
    padding_left = 5,
    padding_right = 5,
})

require("events")
require("items")

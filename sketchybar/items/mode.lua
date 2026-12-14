local colors = require("colors")

local mode = sbar.add("item", {
    position = "right",
    y_offset = -1,
    label = {
        color = colors.black,
        string = "M",
        font = {
            style = "bold",
        },
        padding_left = 8,
        padding_right = 8,
    },
    background = {
        color = colors.white,
        height = 18,
        corner_radius = 4,
    },
})

mode:subscribe("aerospace_mode_change", function(env)
    local new_mode = (env.MODE or "?"):sub(1, 1):upper()
    mode:set({
        label = { string = new_mode },
    })
end)

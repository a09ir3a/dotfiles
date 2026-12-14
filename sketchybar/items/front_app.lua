local front_app = sbar.add("item", {
    icon = {
        drawing = false,
    },
})

front_app:subscribe("front_app_switched", function(env)
    front_app:set({
        label = {
            string = ":  " .. env.INFO,
            padding_right = 2,
        },
    })
end)

local cal = sbar.add("item", {
    label = {
        width = 45,
        align = "right",
    },
    position = "right",
    update_freq = 1,
})

local function update()
    local date = os.date("%a %d %b")
    local time = os.date("%H:%M")
    cal:set({ icon = date, label = time })
end

cal:subscribe({ "routine", "forced", "system_woke" }, update)
update()

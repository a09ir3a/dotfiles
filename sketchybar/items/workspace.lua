local MAX_WORKSPACES = 10

local state = { focused = nil, last = nil }
local spaces = {}

local function display(sid)
    return sid == "10" and "0" or sid
end

local function create_workspaces()
    for i = 1, MAX_WORKSPACES do
        local sid = tostring(i)
        spaces[sid] = sbar.add("item", "space." .. sid, {
            drawing = false,
            label = {
                string = display(sid),
                color = 0x80ffffff,
            },
            padding_right = 20,
        })
    end
end

local function render(occupied)
    for sid, item in pairs(spaces) do
        local is_focused = (sid == state.focused)
        local is_last = (sid == state.last) and not is_focused

        local suffix = is_focused and "*" or (is_last and "-" or " ")

        item:set({
            drawing = is_focused or occupied[sid] == true,
            label = {
                string = display(sid) .. suffix,
                color = is_focused and 0xffffffff or 0x80ffffff,
                font = {
                    style = is_focused and "extrabold" or "semibold",
                },
            },
        })
    end
end

local function refresh()
    sbar.exec("aerospace list-workspaces --monitor all --empty no", function(out)
        local occupied = {}
        for sid in tostring(out):gmatch("%S+") do
            occupied[sid] = true
        end
        render(occupied)
    end)
end

local function sync_focused()
    sbar.exec("aerospace list-workspaces --focused", function(focused)
        state.focused = (tostring(focused):gsub("%s+", ""))
        refresh()
    end)
end

create_workspaces()
sync_focused()

local watcher = sbar.add("item", {
    drawing = false,
    updates = true,
    update_freq = 2,
})

watcher:subscribe("aerospace_workspace_change", function(env)
    local new = env.FOCUSED_WORKSPACE
    local prev = env.PREV_WORKSPACE

    if prev and prev ~= "" and prev ~= new then
        state.last = prev
    end
    state.focused = new
    refresh()
end)

watcher:subscribe({ "routine", "front_app_switched", "space_windows_change" }, function()
    refresh()
end)

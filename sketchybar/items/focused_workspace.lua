local indicator = sbar.add("item", {
    position = "right",
    y_offset = -1,
    label = {
        font = {
            style = "bold",
        },
        padding_left = 8,
        padding_right = 8,
    },
})

local function sync_focused_workspace(focused)
    focused = (focused or ""):gsub("%s+", "")

    sbar.exec(
        "aerospace list-workspaces --monitor all --visible --format '%{monitor-id}|%{workspace}'",
        function(output)
            local entries = {}
            for line in output:gmatch("[^\r\n]+") do
                local monitor_id, workspace = line:match("^(%d+)|(.+)$")
                if monitor_id and workspace then
                    workspace = workspace:gsub("%s+", "")
                    table.insert(entries, {
                        monitor_id = tonumber(monitor_id),
                        workspace = workspace,
                    })
                end
            end

            -- Sort left-to-right by monitor-id (aerospace already assigns
            -- monitor-id in left-to-right physical order)
            table.sort(entries, function(a, b)
                return a.monitor_id < b.monitor_id
            end)

            local parts = {}
            for _, e in ipairs(entries) do
                if e.workspace == focused then
                    table.insert(parts, "*" .. e.workspace)
                else
                    table.insert(parts, e.workspace)
                end
            end

            local result = table.concat(parts, " | ")
            indicator:set({ label = { string = result } })
        end
    )
end

sbar.exec("aerospace list-workspaces --focused", function(output)
    sync_focused_workspace(output)
end)

indicator:subscribe("aerospace_workspace_change", function(env)
    local focused = env.FOCUSED_WORKSPACE
    sync_focused_workspace(focused)
end)

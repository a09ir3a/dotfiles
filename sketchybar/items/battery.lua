local battery = sbar.add("item", {
  position = "right",
  update_freq = 60,
})

local function battery_update()
  sbar.exec("pmset -g batt", function(batt_info)
    local charge = tonumber(batt_info:match("(%d+)%%"))
    local charging = batt_info:find("AC Power") ~= nil

    local label
    if not charge then
      label = "[ ?% ]"
    elseif charging then
      label = "[ +" .. charge .. "% ]"
    elseif charge <= 15 then
      label = "[ !" .. charge .. "% ]"
    else
      label = "[ " .. charge .. "% ]"
    end

    battery:set({
      label = {
        string = label,
	padding_left = 7,
        padding_right = 10,
      },
    })
  end)
end

battery:subscribe({ "routine", "power_source_change", "system_woke" }, battery_update)
battery_update()

EVENTS = {}

EVENTS.add = function(timer,run)
    table.insert(events,{timer=(timer or 0),run=run})
end

EVENTS.process = function()
    for _,event in pairs(events) do
        if event.timer > 0 then
            event.timer = event.timer-1
        elseif type(event.run) == "function" then
            event.run()
            table.remove_obj(events,event)
        end
    end
end


clamp = function(val,min,max)
    if val>max then 
        return max
    elseif val<min then
        return min
    else
        return val
    end
end
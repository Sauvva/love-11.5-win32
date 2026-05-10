add_event = function(timer,run)
    table.insert(events,{timer=(timer or 0),run=run})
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
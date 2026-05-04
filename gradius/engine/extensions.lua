function table.remove_obj(t,obj)
    if type(t) == "table" then
        for k,v in pairs (t) do
            if v==obj then
                table.remove(t,k)
            end
        end
    end
end

function clock(value,max_value)
    if value<max_value then
        return value
    else
        return value-max_value
    end
end

function out_of_bounds(x,y)
    if x<0 or y<0 or x>256 or y>240 then
        return true
    else
        return false
    end
end
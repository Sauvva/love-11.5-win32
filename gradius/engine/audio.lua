function play_sound(sfx,vol)
    local clone = sfx:clone()
    if vol then
        
    end
    clone:setLooping(false)
    clone:play()
    clone:setLooping(false)
end
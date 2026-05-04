sfx = {}
function get_sound(name)
    local source = love.audio.newSource("assets/sounds/"..name, "static")
    return source
end
sfx.shot = get_sound("laser1.ogg")
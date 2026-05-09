sprites = {}
sounds = {}

function get_image(name)
    return love.graphics.newImage("assets/"..name..".png")
end

function get_sound(name)
    local source = love.audio.newSource("assets/sfx_"..name..".mp3", "static")
    return source
end

sprites.cursor = get_image("ui_1")
sprites.x = get_image("ui_2")
sprites.circle = get_image("ui_3")


sounds.loss = get_sound("loss")
sounds.place = get_sound("place")
sounds.win = get_sound("win")
sounds.start = get_sound("start")
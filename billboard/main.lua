require("loadfiles")
require("billboard")

function love.load()
    global = {}
    global.data = {}
    love.window.setTitle("billboard")
    game_start()
end

function love.update(dt)
    game_update()
end

-- Draw a coloured rectangle.
function love.draw()
    game_draw()
end
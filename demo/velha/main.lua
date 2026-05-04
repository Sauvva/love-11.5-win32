require("game")
require("assets")

function love.load()
    window_title = "velha"
    frames = 0
    print("load")
    game_start()
end

function love.update(dt)
    frames=frames+1
    local fps = love.timer.getFPS( )
    game_update()
    love.window.setTitle(window_title..", fps "..fps..", total "..frames)
end
-- Draw a coloured rectangle.
function love.draw()
    game_draw()
end
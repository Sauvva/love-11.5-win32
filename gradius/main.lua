require("engine")
require("assets")
require("prefabs")
require("levels")

function love.load()
    frames = 0
    window_title = "game"
    debugmode = false
    events = {}
    canvas1 = love.graphics.newCanvas()
    local width, height, flags = love.window.getMode( )
    width = 256
    height = 240
    scale = 3
    love.window.setMode( scale*width, scale*height, flags )
    level0()
end

function love.keypressed(key,scancode,isrepeat)
    if key == "f1" then
        debugmode = not debugmode
    end
end

function love.update(dt)
    frames=frames+1
    local fps = love.timer.getFPS( )
    --move terrain
    TERRAIN.update()
    --check for events
    EVENTS.process()
    love.window.setTitle(window_title.." ("..fps.." fps)") --("..frames.." framecount)")
    if root.children then
        for _,child in pairs(root.children) do
            child:update(dt)
        end
    end
end

function love.draw()
    if root then
        table.sort(root.children,depth_compare)
        love.graphics.setCanvas(canvas1)
        love.graphics.clear()
        if root.children then
            for _,child in pairs(root.children) do
                if child.draw then
                    child:draw()
                end
            end
        end
        love.graphics.setCanvas()
        love.graphics.draw(canvas1,0,0,0,scale,scale)
    end
end



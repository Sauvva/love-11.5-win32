require("engine")
require("assets")
require("prefabs")
require("levels")
frames = 0
window_title = "game"
debugmode = false
events = {}

function love.load()
    canvas1 = love.graphics.newCanvas()
    local width, height, flags = love.window.getMode( )
    width = 256
    height = 240
    scale = 3
    love.window.setMode( scale*width, scale*height, flags )
    level0()
end

function recursive_update(scene,dt)
    if scene == nil then
        return    
    end
    if scene.update then
        scene:update(dt)
    end
    if scene.children then
        for _,child in pairs(scene.children) do
            recursive_update(child,dt)
        end
    end
end


function recursive_draw(scene)
    if scene == nil then
        return
    end
    if scene.draw then
        scene:draw()
    end
    
    if scene.children then
        for _,child in pairs(scene.children) do
            recursive_draw(child)
        end
    end
end

function love.keypressed(key,scancode,isrepeat)
    if key == "f1" then
        debugmode = not debugmode
    end
end

function love.update(dt)
    frames=frames+1
    --print("frames "..frames)
    if root.children then
        recursive_update(root,dt)
    end
    local fps = love.timer.getFPS( )
    love.window.setTitle(window_title.." ("..fps.." fps)") --("..frames.." framecount)")
    for _,event in pairs(events) do
        if event.timer > 0 then
            event.timer = event.timer-1
        elseif type(event.run) == "function" then
            event.run()
            table.remove_obj(events,event)
        end
    end
end
-- Draw a coloured rectangle.
function love.draw()
    if root then
        table.sort(root.children,depth_compare)
        love.graphics.setCanvas(canvas1)
            love.graphics.clear()
            if root.children then
                recursive_draw(root)
            end
            love.graphics.setCanvas()
        love.graphics.draw(canvas1,0,0,0,scale,scale)
    end
end



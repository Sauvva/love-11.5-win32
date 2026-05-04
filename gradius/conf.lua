function love.conf(t)
    t.identity = "fraudius"
    t.appendidentity = true
    t.window.title = "fraudius"         -- The window title (string)
    t.window.minwidth = 256--480
    t.window.minheight = 240--270
    t.window.width = 800
    t.window.height = 600
    t.modules.joystick = false
    t.modules.physics = false
    t.window.resizable = false
    t.window.msaa = 0  
    t.window.highdpi = false
end
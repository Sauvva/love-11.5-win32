function love.conf(t)
    t.window.title = "Billboard"         -- The window title (string)
    t.window.minwidth = 200
    t.window.minheight = 120
    t.window.width = 800
    t.window.height = 600
    t.modules.joystick = false
    t.modules.physics = false
    t.appendidentity = true
    t.window.resizable = true
end
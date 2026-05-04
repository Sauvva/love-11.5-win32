ui = {}
ui.powerups = function()
    self = {}
    self.texts = {"SPEED ","MISSILE","DOUBLE","LASER","OPTION","SHIELD"}

    self.depth = -10
    self.update =  function(self,dt)

    end
    self.draw = function(self,dt)
        local x,y = 10,230
        local w,h,gap = 40,13,3
        local draw_speed = game.data.speed < MAX_SPEED
        local draw_missile = game.data.missile == 0
        local draw_double = game.data.double == 0 
        local draw_laser = game.data.laser == 0 
        local draw_option = game.data.option < MAX_OPTION
        local draw_shield = game.data.shield == 0 
        local r,sx,sy,ox,oy,kx,ky = 0,1/2,1/2,0,0,0,0
        for i = 0,5 do
            x = 0 + i*(w+gap)
            love.graphics.setColor(1,1,1,1)
            local text = self.texts[i+1]
            local color = {1,1,1,1}
            if i+1 == game.data.points then
                color = {0,0,0,1}
                love.graphics.rectangle("fill",x,y-4,w,h)
            else
                love.graphics.rectangle("line",x,y-4,w,h)
            end
            if (draw_speed and i== 0) or (draw_missile and  i== 1) or (draw_double and i==2) or (draw_laser and i==3) or (draw_option and i ==4) or (draw_shield and  i==5) then
                love.graphics.print({color,text},font,x+2,y-2, r, sx, sy, ox, oy, kx, ky )
            end
        end
    end
    return self
end
new_powerup = function()
    local self = {}
    self.name = "powerup"
    self.transform = new_transform(0,0,8,8)
    self.speed = 2
    self.framecount = 0
    self.tags = {"powerup"}
    add_collider(self,-8,-8,16,16)

    self.update = function(self,dt)
        self.transform.x=self.transform.x-self.speed
    end
    self.draw = function(self,dt)
        self.frames = {quads.power_up_1,quads.power_up_2,quads.power_up_3}
        self.framecount=self.framecount+1
        self.animation_frame = 1
        if self.framecount>=10 then
            self.framecount = self.framecount - 10
            self.animation_frame = (self.animation_frame +1) or 1
        end
        if self.frames[self.animation_frame]==nil then
            self.animation_frame = 1
        end
        self.sheet = sprite_sheets.player_sprites
        self.quad = self.frames[self.animation_frame]
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        love.graphics.ellipse( "fill", x, y, 2, 2)
        draw_colliders(self)
    end
    self.die = function(self)
        move_to(self,200,10)
        despawn(self)
    end
    print ("created powerup")
    return self
end
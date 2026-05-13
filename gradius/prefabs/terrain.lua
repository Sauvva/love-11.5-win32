TERRAIN = {}
TERRAIN.vars = {}
TERRAIN.vars.xoffset=0
TERRAIN.vars.yoffset=0
TERRAIN.vars.hspeed = -1
TERRAIN.vars.vspeed = 0

TERRAIN.update = function()
    TERRAIN.vars.xoffset=TERRAIN.vars.xoffset+TERRAIN.vars.hspeed
    TERRAIN.vars.yoffset=TERRAIN.vars.yoffset+TERRAIN.vars.vspeed
end
TERRAIN.draw = function(self,dt)
    if self.transform.x>256 or self.transform.x < -200 then
        return
    end
    local x,y,r,sx,sy,ox,oy,kx,ky = self.offset.x+TERRAIN.vars.xoffset,self.offset.y+TERRAIN.vars.yoffset,0,1,1,self.transform.ox,self.transform.oy,0,0
    love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
    --love.graphics.ellipse( "fill", self.transform.x, self.transform.y, 4, 4)
    draw_colliders(self)
end
new_terrain = function(delay,terrain_func,x,y)
    local terrain = terrain_func()
    terrain.offset= {x=0,y=0}
    terrain.offset.x=x
    terrain.offset.y=y
    return terrain
end

TERRAIN.bottom1 = function()
    local self = {}
    self.tags = {"terrain"}
    add_collider(self,0,16,160,16)
    add_transform(self,0,0,0,0)
    self.sheet = sprite_sheets.mountains
    self.quad = quads.terrain_bottom_1
    self.update = function()
        move_to(self,TERRAIN.vars.xoffset+self.offset.x,TERRAIN.vars.yoffset+self.offset.y)
        print(self.transform.x)
    end
    self.draw = TERRAIN.draw
    return self
end
TERRAIN.bottom2 = function()
    local self = TERRAIN.bottom1()
    self.quad = quads.terrain_bottom_2
    return self
end
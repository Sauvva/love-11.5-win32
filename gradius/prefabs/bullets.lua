FACTORY = {}
BULLETS = {}
function reset_factory()
    FACTORY.bullet = {active={},inactive={}}
    FACTORY.bullet_diagonal = {active={},inactive={}}
    FACTORY.laser = {}
end
function BULLETS.player_bullet()
    local my_factory = FACTORY.bullet
    if #my_factory.inactive > 0 then
        self = table.remove(my_factory.inactive)
    end
    self = {}
    table.insert(my_factory.active,self)
    self.speed = 4
    self.delay = 0
    self.transform = new_transform(0,0,8,8)
    add_collider(self,-8,-4,16,8)

    self.update = function(self,dt)
        if self.delay > 0 then
            delay = delay - 1
            return
        end
        self.sheet = sprite_sheets.player_sprites
        self.quad = quads.player_bullet
        move_by(self,self.speed,0)
        if out_of_bounds( self.transform.x,self.transform.y) then
            self.die(self)
        end
        for _,enemy in pairs(check_collisions(self,{"enemy"})) do
            enemy.die(enemy)
            self.die(self)
        end

    end

    self.draw = function(self,dt)
        if self.delay > 0 then
            return
        end
        local sprite = self.sheet
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        --love.graphics.ellipse( "fill", self.transform.x, self.transform.y, 4, 4)
        draw_colliders(self)
    end

    self.die = function(self)
        table.insert(my_factory.inactive,self)
        table.remove_obj(my_factory.active,self)
        despawn(self)
    end

    return self
end

function BULLETS.double_bullet()
    local my_factory = FACTORY.bullet_diagonal
    if #my_factory.inactive > 0 then
        self = table.remove(my_factory.inactive)
    end
    self = {}
    table.insert(my_factory.active,self)
    self.speed = 4
    self.v_speed = -3
    self.delay = 0
    self.transform = new_transform(0,0,8,8)
    add_collider(self,-8,-4,16,8)

    self.update = function(self,dt)
        if self.delay > 0 then
            delay = delay - 1
            return
        end
        self.sheet = sprite_sheets.player_sprites
        self.quad = quads.player_bullet
        move_by(self,self.speed,self.v_speed)
        if out_of_bounds( self.transform.x,self.transform.y) then
            self.die(self)
        end
        for _,enemy in pairs(check_collisions(self,{"enemy"})) do
            enemy.die(enemy)
            self.die(self)
        end

    end

    self.draw = function(self,dt)
        if self.delay > 0 then
            return
        end
        local sprite = self.sheet
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        --love.graphics.ellipse( "fill", self.transform.x, self.transform.y, 4, 4)
        draw_colliders(self)
    end

    self.die = function(self)
        table.insert(my_factory.inactive,self)
        table.remove_obj(my_factory.active,self)
        despawn(self)
    end

    return self
end
OPTION = {}
OPTION.timestamps = 5
OPTION.factory = {active={},inactive={}}
OPTION.bullet_factory = {active={},inactive={}}
OPTION.bullet_diagonal_factory = {active={},inactive={}}

OPTION.create = function()
    self = {}
    self.speed = 0
    self.delay = 0
    self.transform = new_transform(0,0,8,8)
    self.timestamps = {}
    self.frames = 0
    self.sheet = sprite_sheets.option
    self.quad = quads.option1
    self.timers = {bullet = 0}
    self.bullet = new_factory(BULLETS.bullet,3)
    self.double_bullet = new_factory(BULLETS.double_bullet,3)
    add_collider(self,-8,-8,16,16)

    self.update = function(self,dt)
        if self.delay > 0 then
            delay = delay - 1
            return
        end
        --folow player
        local lastpos = self.timestamps[#self.timestamps]
        if  lastpos==nil or lastpos.x~=self.follow.transform.x or lastpos.y ~= self.follow.transform.y then
            table.insert(self.timestamps,{x=self.follow.transform.x,y=self.follow.transform.y})
        end

        if #self.timestamps > OPTION.timestamps then
            local pos = table.remove(self.timestamps,1)
            move_to(self,pos.x,pos.y)
        end
        --animation
        self.frames=self.frames+1
        if self.frames>3 then
            self.frames=0
            if self.quad == quads.option2 then
                self.quad = quads.option1
            else
                self.quad = quads.option2
            end
        end
        --firing
        for key,timer in pairs(self.timers) do
            self.timers[key] = self.timers[key]-1
        end
        local shot_button = Input.button("east",1)
        if shot_button == false then
            self.released_fire = true
        end
        if (self.released_fire or game.data.autofire) and shot_button and self.timers.bullet<1 then
            self.timers.bullet = game.data.firerate
            local spawned = factory_pop(self.bullet)
            if spawned then
                spawn(self.parent,spawned)
                move_to(spawned,self.transform.x,self.transform.y)
            end
            if game.data.double==1 then
                local spawned = factory_pop(self.double_bullet)
                spawn(self.parent,spawned)
                move_to(spawned,self.transform.x,self.transform.y)
            end
            --play_sound(sfx.shot)
            self.released_fire = false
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

    return self
end
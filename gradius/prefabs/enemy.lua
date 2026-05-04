enemy = {}
function new_enemy(delay)
    local self = {}
    self.delay = delay or 0
    self.name = "enemy"
    self.transform = new_transform(0,0,8,8)
    self.die = function(self)
    self.state = "advance"
    end
    self.draw = function(self,dt)
        if self.delay > 0 then
            return
        end
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        --love.graphics.ellipse( "fill", self.transform.x, self.transform.y, 4, 4)
        draw_colliders(self)
    end

    --print("spawn enemy")
    return self
end

enemy.fan = function(delay)
    local self = new_enemy(delay)
    self.name = "fan"
    self.hspeed = -2
    self.vspeed = 0
    add_collider(self,-8,-8,16,16)
    self.tags = {"enemy"}
    self.transform = new_transform(0,0,8,8)
    self.change_direction_time = 15
    self.change_direction_timer = self.change_direction_time/2
    self.depth = 10
    self.sheet = sprite_sheets.small_enemies
    self.quad = quads.fan_1
    self.animation_time = 0
    self.state_duration = 180
    self.state = "advance"
    self.update = function(self,dt)
        --update
        if self.delay > 0 then
            self.delay=self.delay-1
            return
        end
        --movement
        move_by(self,self.hspeed,self.vspeed)
        --animation
        local animation_len = 10
        local animation_frames = 3
        local animation_frame = 1 + math.floor(self.animation_time / (animation_len/animation_frames))
        self.quad = quads["fan_"..animation_frame]
        self.animation_time = clock(self.animation_time+1,animation_len)
        --state change
        self.state_duration = self.state_duration - 1
        if self.state_duration == 0 then
            if self.state == "advance" then self:change("manouver")
            elseif self.state == "manouver" then self:change("flee")
            end
        end
        debug.draw_state(self)
    end

    self.change = function(self,state)
        self.state = state
        if self.state == "advance" then
            self.state_duration = 180
            self.hspeed = -2
            self.vspeed = 0
        elseif self.state == "manouver" then
            self.state_duration = 40
            self.hspeed = 2
            if self.transform.y <= 120 then
                self.vspeed = 1.4
            else
                self.vspeed = -1.4
            end
        elseif self.state == "flee" then
            self.state_duration = 180
            self.hspeed = -2
            self.vspeed = 0
        end
    end

    self.die = function(self)
        if self.ondeath then
            self.ondeath()
        end
        despawn(self)
    end
    return self
end
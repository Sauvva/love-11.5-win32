game = {}
MAX_BULLETS = 3
MAX_SPEED = 5
MAX_OPTION = 4

function init_game()
    self = game
    self.data = {}
    self.data.points = 5
    self.data.speed = 1
    self.data.missile = 0
    self.data.double = 0
    self.data.laser = 0
    self.data.option = 0
    self.data.shield = 0
    self.data.score = 0
    self.data.firerate = 4
    self.data.autofire = false
    last_option = nil
    reset_factory()
end
PLAYER = {}

PLAYER.explosion = function(delay)
    local self = {}
    self.transform = new_transform(0,0,16,8)
    self.sheet = sprite_sheets.player_death
    self.quad = quads.player_death1
    self.animation_time = 0
    self.duration = 30
    self.update = function(self,dt)
        --animation
        local animation_len = 30
        local animation_frames = 4
        local animation_frame = 1 + math.floor(self.animation_time / (animation_len/animation_frames))
        self.quad = quads["player_death"..animation_frame] or quads.ship_death1
        self.animation_time = clock(self.animation_time+1,animation_len)
        self.duration = self.duration-1
        if self.duration <=0  then
            despawn(self)
            print("despawn")
        end
    end
    self.draw = function(self,dt)
        if self.quad == nil then return end
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        --love.graphics.ellipse( "fill", x, y, 2, 2)
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        draw_colliders(self)
    end
    return self
end

PLAYER.spawn = function(delay)
    local self = {}
    self.delay = delay
    self.name = "player"
    self.transform = new_transform(0,0,16,8)
    add_collider(self,-8,-4,16,8)
    self.sheet = sprite_sheets.vic_viper
    self.quad = quads.ship_neutral
    self.tags = {"player"}
    self.depth = 0
    self.timers = {bullet = 0}

    self.update = function(self,dt)
        if self.delay >0 then
            self.delay=self.delay-1
            return
        end
        
        for key,timer in pairs(self.timers) do
            self.timers[key] = clamp(self.timers[key]-1,0,self.timers[key])
        end

        local axis = Input.axis(1)
        local shot_button = Input.button("east",1)
        local power_button = Input.button("south",1)

        if shot_button == false then
            self.released_fire = true
        end
        local speed = math.floor(1+game.data.speed*0.5)
        --print(speed)
        move_by(self,axis.x*speed,axis.y*speed)
        if axis.y<0 then
            self.quad = quads.ship_up
        elseif axis.y>0 then
            self.quad = quads.ship_down
        else
            self.quad = quads.ship_neutral
        end
        
        bound_box(self,{x=12,y=16,x2=12,y2=20})
        
        if (self.released_fire or game.data.autofire) and shot_button and self.timers.bullet<1 then
            self.timers.bullet = game.data.firerate
            local shots_fired = false
            local spawned = factory_pop(FACTORY.bullet)
            if spawned then
                spawn(root,spawned)
                move_to(spawned,self.transform.x,self.transform.y)
                shots_fired = true
            end
            if game.data.double==1 then
                local spawned = factory_pop(FACTORY.double_bullet)
                if spawned then
                    spawn(root,spawned)
                    move_to(spawned,self.transform.x,self.transform.y)
                    shots_fired = true
                end
            end
            if shots_fired == true then
                play_sound(sfx.shot)
            end
            self.released_fire = false
        end

        if power_button then
            self.buy_powerup(self)
        end

        for _,powerup in pairs(check_collisions(self,"powerup")) do
            powerup.die(powerup)
            if game.data.points <6 then
                game.data.points = game.data.points+1
            else
                game.data.points=1
            end
            --print(game.data.points)
        end
        for _,damage_source in pairs(check_collisions(self,{"enemy","bullet","terrain"})) do
            game.data.points = 0
            if damage_source.die then
                damage_source.die(damage_source)
            end
            self.die(self)
            --print(game.data.points)
        end
    end

    self.draw = function(self,dt)
        if self.delay>0 then
            return
        end
        --love.graphics.draw(self.sheet,self.quad,self.transform)
        local x,y,r,sx,sy,ox,oy,kx,ky = self.transform.x,self.transform.y,0,1,1,self.transform.ox,self.transform.oy,0,0
        love.graphics.draw(self.sheet,self.quad,x,y,r,sx,sy,ox,oy,kx,ky)
        love.graphics.ellipse( "fill", x, y, 2, 2)
        draw_colliders(self)
    end

    self.die = function(self)
        EVENTS.add(100,level0)
        local spawned = PLAYER.explosion()
        TERRAIN.vars.hspeed = 0
        TERRAIN.vars.vspeed = 0
        if spawned then
            spawn(root,spawned)
            move_to(spawned,self.transform.x,self.transform.y)
        end
        despawn(self)
    end

    self.buy_powerup = function(self)
        if game.data.points == 1 and game.data.speed < MAX_SPEED then
            game.data.speed = game.data.speed+1
            game.data.points=0
        elseif game.data.points == 2 and game.data.missile==0 then
            game.data.missile = 1
            game.data.points = 0
        elseif game.data.points == 3 and game.data.double==0 then
            game.data.double = 1
            game.data.laser = 0
            game.data.points = 0
        elseif game.data.points == 4 and game.data.laser==0 then
            game.data.laser = 1
            game.data.double = 0
            game.data.points = 0
        elseif game.data.points == 5 and game.data.option<MAX_OPTION then
            game.data.option = game.data.option + 1
            --game.data.points = 0
            local spawned = OPTION.create()
            spawn(root,spawned)
            if last_option ~= nil then
                spawned.follow = last_option
            else
                spawned.follow = player
            end
            last_option = spawned
            move_to(spawned,self.transform.x,self.transform.y)
        elseif game.data.points == 6 and game.data.shield == 0 then
            game.data.shield = 40
            game.data.points = 0
        end
    end
    print("spawn player")
    return self
end
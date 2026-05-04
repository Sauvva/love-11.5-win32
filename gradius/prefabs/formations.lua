function new_formation1(delay,enemytype,x,y)
    local self = {}
    self.delay = delay
    self.name = "formation"
    self.children = {}
    self.drop = {}
    self.pos = {x=x,y=y}
    self.status = "waiting"
    self.child_count = 0
    --add_sprite(self,"assets/images/meteor")
    --add_collider(self,0,0,16,16)

    self.children_died = function(died)
        self.child_count = self.child_count-1
        if self.child_count == 0 then
            local spawned = spawn(self.parent,new_powerup())
            local pos = died.transform
            if spawned then
                move_to(spawned,pos.x,pos.y)
            end
        end
    end

    self.spawn_children = function()
        for i = 1,5 do
            local spawned = spawn(self.parent,enemytype(i*20))
            if spawned then
                move_to(spawned,self.pos.x+(0),self.pos.y)
                spawned.ondeath = function() self.children_died(spawned) end
            end
        end
        self.child_count = 5
    end
    
    self.update = function(self,dt)
        if self.delay > 0 then
            self.delay=self.delay-1
            return
        end
        if self.status == "waiting" then
            self.spawn_children()
            self.status = "deployed"
        end
    end

    self.draw = function(self,dt)
        if self.delay>0 then
            return
        end
    end

    --print("spawn formation1")
    return self
end
function next_level(delay,level_loader)
    self = {}
    self.delay = delay
    self.level_loader = level_loader
    function self.update(self,dt)
        if self.delay > 0 then
            self.delay=self.delay-1
            return
        end
        self.level_loader()
        despawn(self)
    end
    spawn(root,self)
end

level0 = function()
    root = {}
    root.children = {}
    print("level 0")
    local player = new_player(1)
    move_to(player,10,150)
    spawn(root,player)
    spawn(root,ui.powerups())
    next_level(1,level1)
    init_game()
end
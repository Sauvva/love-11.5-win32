FACTORY = {}

new_factory = function(fun,size)
    local self = {active={},inactive={},size = size}
    for i=1,self.size do
        spawned = fun()
        spawned.factory = self
        table.insert(self.inactive,spawned)
    end
    --print("factory spawned "..#self.inactive.." bullets")
    return self
end

factory_pop = function(factory)
    if factory.inactive and factory.active then
        if #factory.inactive>0 then
            local spawned = table.remove(factory.inactive)
            spawned.factory = factory
            table.insert(factory.active,spawned)
            return spawned
        else
            return nil
        end
    else
        print("invalid factory")
    end
end

function reset_factory()
    for _,fac in pairs(FACTORY) do
        for _,bullet in pairs(fac.active) do
            if bullet.die then
                bullet.die()
            end
        end
    end
end

FACTORY.bullet = new_factory(BULLETS.bullet,3)
FACTORY.double_bullet = new_factory(BULLETS.double_bullet,3)
FACTORY.option1_bullet = new_factory(BULLETS.bullet,3)
FACTORY.option1_double_bullet = new_factory(BULLETS.double_bullet,3)
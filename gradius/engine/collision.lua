Collision = {}

Collision.check = function(root)
    
end

function add_collider(self,ox,oy,w,h)
    if self.transform==nil then
        self.transform = new_transform(0,0,0,0)
    end
    if self.colliders == nil  then
        self.colliders = {}
        table.insert(self.colliders,new_collider(ox,oy,w,h))
    end  
end

function new_collider(ox,oy,w,h)
    local collider = {ox=ox,oy=oy,w=w,h=h}
    return collider
end

function draw_colliders(self)
    if debugmode == false then
        return
    end
    love.graphics.setColor(1,0,0,1)
    for _,col in pairs(self.colliders) do
        local x = self.transform.x or 0
        local y = self.transform.y or 0
        local ox = col.ox
        local oy = col.oy
        local w = col.w
        local h = col.h
        love.graphics.rectangle( "line", x+ox, y+oy, w, h)
    end
    love.graphics.setColor(1,1,1,1)
end

function has_tag(inst,tag)
    if inst and inst.tags then
        if type(tag) == "table" then
            for _,t in pairs(tag) do
                for _,ti in pairs(inst.tags) do
                    if t == ti then
                        return true
                    end
                end
            end
            return false
        else
            for _,ti in pairs(inst.tags) do
                if tag == ti then
                    return true
                end
            end
        end
    end
end

function collision_objects(a,b)
    if a.colliders and a.transform then
        if b.colliders and b.transform then
            for _,ca in pairs(a.colliders) do
                for _,cb in pairs(b.colliders) do
                    local ta = a.transform
                    local tb = b.transform
                    if collision_boxes(ca.ox + ta.x, ca.oy + ta.y, ca.w, ca.h, cb.ox+tb.x, cb.oy+tb.y, cb.w, cb.h) then
                        return true
                    end
                end
            end
        end
    end
    return false
end

function collision_boxes(x1,y1,w1,h1,x2,y2,w2,h2)
    if x1+w1 < x2 then return false end
    if x2+w2 < x1 then return false end
    if y1+h1 < y2 then return false end
    if y2+h2 < y1 then return false end
    return true
end

function check_collisions(self,tags)
    local hit = {}
    local output = ""
    local scene = root
    if scene then
        if tags then
            for _,other in pairs(scene.children) do
                if other and has_tag(other,tags) then
                    if collision_objects(self,other) then
                        table.insert(hit,other)
                    end
                end
            end
        end
    end
    return hit
end
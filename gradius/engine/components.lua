
function move_to(self,x,y)
    if self and self.transform then
        self.transform.x = x
        self.transform.y = y
    end 
end

function move_by(self,x,y)
    if self and self.transform then
        self.transform.x = self.transform.x + x
        self.transform.y = self.transform.y + y
    end 
end

function new_transform(x,y,ox,oy)
    return {x=x,y=y,ox=ox or 0,oy=oy or 0}
end

function add_transform(self,ox,oy,x,y)
    self.transform = new_transform(x,y,ox,y)
end

function spawn(parent,child)
    if child==nil then
        print("spawn:child is nil")
        return
    end
    if parent==nil or (type(parent)~="table") then
        print("spawn:parent is nil")
        return
    end
    if parent.children == nil then
        parent.children = {}
    end
    table.insert(parent.children,child)
    child.parent = parent
    return child
end

function despawn(child)
    if child and child.parent then
        table.remove_obj(child.parent.children,child)
    end
end

function bound_box(self,offset)
    if self.transform == nil then self.transform = new_transform(0,0,8,8) end
    local w,h = love.graphics.getDimensions( )
    w,h = w/scale,h/scale
    local pos  = self.transform
    local min = {x = offset.x,y=offset.y}
    local max = {x = w-offset.x2,y = h-offset.y2}
    self.transform.x = math.max(min.x,math.min(max.x,pos.x))
    self.transform.y = math.max(min.y,math.min(max.y,pos.y))
end

function add_sound(self,name,filename)
    self.sounds = self.sounds or {}
    self.sounds[name] = filename
end
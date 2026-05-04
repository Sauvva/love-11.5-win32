Graphics = {}

Graphics.draw = function(root)
    
end

function load_image(path)
    local info = love.filesystem.getInfo( path )
	if info then
		return love.graphics.newImage( path )
	end
    return nil
end

function add_sprite(self,path,ox,oy) -- ox and oy are offsets
    self.sprite = {}
    local image = load_image(path)
    if image then
        self.sprite.image = image
    end
    self.sprite.rot=0
    self.sprite.sx=1
    self.sprite.sy=1
    self.sprite.ox=ox
    self.sprite.oy=oy
    self.sprite.kx=0
    self.sprite.ky=0
end

function add_sprite_quad(self,ox,oy) -- ox and oy are offsets
    self.sprite = {}
    self.sprite.ox=ox
    self.sprite.oy=oy
    self.sprite.rot=0
    self.sprite.sx=1
    self.sprite.sy=1
    self.sprite.kx=0
    self.sprite.ky=0
end

function depth_compare(a, b)
    return (a.depth or 0) < (b.depth or 0)
end
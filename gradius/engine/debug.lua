debug = {}

debug.draw_state = function(self)
    if debugmode then
        love.graphics.print(self.state,self.transform.x,self.transform.y,0,0,0,0,0,0,0)
    end
end
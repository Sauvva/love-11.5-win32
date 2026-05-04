Input = {}
Input.map = {}
Input.map[1] = {}
Input.map[1].up='w'
Input.map[1].down='s'
Input.map[1].left ='a'
Input.map[1].right='d'
Input.map[1].south='h'
Input.map[1].east='j'
Input.map[1].r1='k'
Input.map[1].west='u'
Input.map[1].north='i'
Input.map[1].l1='o'
Input.map[1].select='f'
Input.map[1].start='g'


local function normalize(axis)
    if axis.x==0 and axis.y==0 then
        return axis
    else
        local len = axis.x*axis.x+axis.y*axis.y
        return {x=axis.x/len,y=axis.y/len}
    end
end

Input.axis = function(port_number,normalized)
    local inputs = {}
    local axis = {x=0,y=0}
    local directions = {"left","right","up","down"}
    for _,direction in pairs(directions) do
        if love.keyboard.isDown(Input.map[port_number][direction]) then
            inputs[direction]=1
        else
            inputs[direction]=0
        end
    end
    axis.x=inputs.right-inputs.left
    axis.y=inputs.down-inputs.up
    if normalized then
        return normalize(axis)
    else
        return axis
    end
end

Input.button = function(button_name,port_number)
    return love.keyboard.isDown(Input.map[port_number][button_name])
end
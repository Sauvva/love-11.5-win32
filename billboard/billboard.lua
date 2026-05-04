require("names")

function draw_line(x,y,coloredtext)
    local x,y,r,sx,sy,ox,oy,kx,ky = x,y,0,data.scale,data.scale,0,0,0,0
    love.graphics.print(coloredtext,font, x, y, r, sx, sy, ox, oy, kx, ky )
end

function draw_values()
    love.graphics.setColor(0.2,0.6,0.2,1)
    love.graphics.rectangle("fill",0,0,data.width,600)
    love.graphics.setColor(1,1,1,1)
    for _,value in pairs(entry) do
        draw_line(value.x,value.y,{value.color,value.text})
    end
end

function get_width(text)
    return font:getWidth( text )*data.scale
end

function add_entry(x,y,color,text)
    local new_entry = {}
    new_entry.x=x
    new_entry.y=y
    new_entry.text=text
    new_entry.color=color
    new_entry.width = get_width(text)
    table.insert(entry,new_entry)
end
--calculate the ending of the last entry
function ending()
    if #entry > 0 then
        return entry[#entry].x + entry[#entry].width
    else
        return 0
    end
end
function game_start()
    data = {}
    data.scale = 3
    data.speed = 5
    entry = {}
    space = " "

    add_names()
    
    data.length = ending()
end
function game_update()
    data.width, data.height = love.graphics.getDimensions( )
    if entry then
        for _,value in pairs(entry) do
            value.x = value.x-data.speed
            if value.x < -value.width then
                value.x = value.x+data.length
            end
        end
    end
end

function game_draw()
    draw_values()
end
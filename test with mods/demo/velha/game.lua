data = {}
data.i = 2
data.j = 2
data.wait = 0
data.turns = 0
data.turn = "x"
data.status = "use WASD and SPACE to play"
data.winner = ""
data.values = {}

function game_start()
    --s = {{"","",""},{"","",""},{"","",""}}
    data.values = {{"","",""},{"","",""},{"","",""}}
    data.turn = "x"
    data.i,data.j = 2,2
    data.wait = 60
    data.turns = 0
    data.status = ""
    data.winner = ""
    data.status = "use WASD and SPACE to play"
    play_sound(sounds.start)
end

function wincon()
    local winner = ""
    local s = data.values
    for i = 1,3 do
        if s[1][i] == s[2][i] and s[2][i] == s[3][i] and s[2][i] ~= "" then
            winner = s[2][i]
        end
        if s[i][1] == s[i][2] and s[i][2] == s[i][3] and s[i][2] ~= "" then
            winner = s[i][2]
        end
        if s[1][1] == s[2][2] and s[2][2] == s[3][3] and s[2][2] ~= "" then
            winner = s[2][2]
        end
        if s[1][3] == s[2][2] and s[2][2] == s[3][1] and s[2][2] ~= "" then
            winner = s[2][2]
        end
    end
    data.winner = winner
    if winner ~= "" then
        print(winner)
    end
end

function draw_text(x,y,text)
    --               parametros   ({{cor do texto},texto},posicao x,y,rotacao,escala x,y,offset x,y,inclinacao x,y)
    love.graphics.print( {{1, 1, 1, 1},text}, x, y, 0, 1, 1, 8, 8, 0, 0 )
end

function draw_rectangle(x,y,wid,hei)
    love.graphics.rectangle("line", x-wid/2,y-hei/2, wid,hei)
end

function draw_sprite(x,y,sprite,offset_x,offset_y)
    if sprite then
        love.graphics.draw( sprite, x, y, 0, 1, 1, offset_x, offset_y, 0, 0 )
    end
end

function draw_values()
    local h,v = 100,100
    local hs,vs = 50,50
    local image = {}
    local values = data.values
    image[""]=nil
    image["x"]=sprites.x
    image["o"]=sprites.circle
    for j = 1,3 do
        for i =1,3 do
            if values and values[i] and values[j][i] then
                --draw_text(h+hs*i,v+vs*j,values[j][i])
                draw_sprite(h+hs*i,v+vs*j,image[values[j][i]],16,16)
            end
        end
    end
end

function draw_cursor()
    local h,v = 100,100
    local hs,vs = 50,50
    local i,j = data.i or 1 ,data.j or 1
    draw_sprite(h+hs*i,v+vs*j,sprites.cursor,16,16)
end

function draw_boxes()
    local h,v = 100,100
    local hs,vs = 50,50
    local wid,hei = 50,50
    for j = 1,3 do
        for i =1,3 do
            draw_rectangle(h+hs*i,v+vs*j,wid,hei)
        end
    end
end
function play_sound(sfx)
    local clone = sfx:clone()
    clone:setLooping(false)
    clone:play()
    clone:setLooping(false)
end
function draw_status()
    draw_text(400,200,data.status)
end

function place_mark()
    if data.turns == 9 or data.winner ~= "" then
        game_start()
        return
    end
    local values,j,i = data.values,data.j,data.i

    if values[j][i] == "" then
        values[j][i] = data.turn
        if data.turn == "x" then
            data.turn = "o"
        elseif data.turn == "o" then
            data.turn = "x"
        end
        data.turns=data.turns+1
    else
        return
    end
    
    wincon()
    if data.winner ~= "" then
        data.status = data.winner.." wins"
        data.wait = 60
        play_sound(sounds.win)
    elseif data.turns == 9 then
        data.status = "draw"
        play_sound(sounds.loss)
        data.wait = 60
    else
        play_sound(sounds.place)
    end
end
function game_update()
    if data.wait > 0 then
        data.wait = data.wait-1
        return
    end

    local right = love.keyboard.isDown( "d" ) and 1 or 0
    local down = love.keyboard.isDown( "s" ) and 1 or 0
    local up = love.keyboard.isDown( "w" ) and 1 or 0
    local left = love.keyboard.isDown( "a" ) and 1 or 0
    local space = love.keyboard.isDown( "space" ) and 1 or 0

    local h = right - left
    local v = down - up
    if h ~=0 or v~=o then
        data.wait = 5
    end
    data.i = math.max(1,math.min(data.i+h,3))
    data.j = math.max(1,math.min(data.j+v,3))
    if space == 1 then
        place_mark()
    end
end

function game_draw()
    draw_values()
    draw_boxes()
    draw_cursor()
    draw_status()
end

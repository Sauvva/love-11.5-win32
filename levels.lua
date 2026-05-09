level1 = function()
    print("level 1")
    local x=320
    while x<5000 do
        spawn(root,new_terrain(320,TERRAIN.bottom1,x,192))
        x=x+160
        spawn(root,new_terrain(320,TERRAIN.bottom2,x,192))
        x=x+160
    end

    spawn(root,new_formation1(100,enemy.fan,480,30))

    spawn(root,new_formation1(300,enemy.fan,480,200))

    spawn(root,new_formation1(500,enemy.fan,480,30))

    spawn(root,new_formation1(700,enemy.fan,480,200))

    spawn(root,new_formation1(900,enemy.fan,480,30))
    spawn(root,new_formation1(900,enemy.fan,480,200))

    spawn(root,new_formation1(1100,enemy.fan,480,30))
    spawn(root,new_formation1(1100,enemy.fan,480,200))

    spawn(root,new_formation1(1300,enemy.fan,480,30))

    spawn(root,new_formation1(1500,enemy.fan,480,200))
end

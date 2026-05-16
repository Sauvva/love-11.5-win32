level1 = function()
    print("level 1")
    TERRAIN.vars.xoffset=0
    TERRAIN.vars.yoffset=0
    TERRAIN.vars.hspeed = -1
    local x=320
    while x<10000 do
        spawn(root,new_terrain(0,TERRAIN.top2,x,0))
        spawn(root,new_terrain(0,TERRAIN.bottom2,x,192))
        x=x+160
    end
    x=0
    while x <10000     do
        spawn(root,new_formation1(100+x,enemy.fan,480,30))

        spawn(root,new_formation1(300+x,enemy.fan,480,200))

        spawn(root,new_formation1(500+x,enemy.fan,480,30))

        spawn(root,new_formation1(700+x,enemy.fan,480,200))

        spawn(root,new_formation1(900+x,enemy.fan,480,30))
        spawn(root,new_formation1(900+x,enemy.fan,480,200))

        spawn(root,new_formation1(1100+x,enemy.fan,480,30))
        spawn(root,new_formation1(1100+x,enemy.fan,480,200))

        spawn(root,new_formation1(1300+x,enemy.fan,480,30))

        spawn(root,new_formation1(1500+x,enemy.fan,480,200))
        x=x+2000
    end
end

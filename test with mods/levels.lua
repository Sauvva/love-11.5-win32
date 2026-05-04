level1 = function()
    spawn(root,new_formation1(100,enemy.fan,480,70))
    spawn(root,new_formation1(300,enemy.fan,480,200))
    spawn(root,new_formation1(500,enemy.fan,480,70))
    spawn(root,new_formation1(700,enemy.fan,480,200))

    spawn(root,new_formation1(900,enemy.fan,480,70))
    spawn(root,new_formation1(900,enemy.fan,480,200))

    spawn(root,new_formation1(1100,enemy.fan,480,70))
    spawn(root,new_formation1(1100,enemy.fan,480,200))

    spawn(root,new_formation1(1300,enemy.fan,480,70))
    spawn(root,new_formation1(1500,enemy.fan,480,200))
    next_level(1800,level0)
end

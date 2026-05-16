love.graphics.setDefaultFilter( "nearest", "nearest", 8 )

sprite_sheets = {}
sprite_sheets.vic_viper = love.graphics.newImage("assets/images/vic_viper.png")
sprite_sheets.player_death = love.graphics.newImage("assets/images/player_death.png")
sprite_sheets.option = love.graphics.newImage("assets/images/option.png")
sprite_sheets.bullets = love.graphics.newImage("assets/images/bullets.png")
sprite_sheets.shield = love.graphics.newImage("assets/images/shield.png")
sprite_sheets.powerup = love.graphics.newImage("assets/images/powerup.png")
sprite_sheets.bomb = love.graphics.newImage("assets/images/bomb.png")
sprite_sheets.mountains = love.graphics.newImage("assets/images/mountains.png")
sprite_sheets.dee01 = love.graphics.newImage("assets/images/dee-01.png")
sprite_sheets.fan = love.graphics.newImage("assets/images/fan.png")
sprite_sheets.ducker = love.graphics.newImage("assets/images/ducker.png")
sprite_sheets.explosion_small = love.graphics.newImage("assets/images/explosion_small.png")

quads = {}
quads.ship_neutral = love.graphics.newQuad( 0, 0, 32, 16, sprite_sheets.vic_viper)
quads.ship_down = love.graphics.newQuad( 32, 0, 32, 16, sprite_sheets.vic_viper)
quads.ship_up = love.graphics.newQuad( 64, 0, 32, 16, sprite_sheets.vic_viper)

quads.player_death1 = love.graphics.newQuad(  0, 0, 32, 16, sprite_sheets.player_death)
quads.player_death2 = love.graphics.newQuad( 32, 0, 32, 16, sprite_sheets.player_death)
quads.player_death3 = love.graphics.newQuad( 64, 0, 32, 16, sprite_sheets.player_death)
quads.player_death4 = love.graphics.newQuad( 96, 0, 32, 16, sprite_sheets.player_death)

quads.option1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.option)
quads.option2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.option)

quads.player_bullet = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.bullets)
quads.player_bullet_double = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.bullets)
quads.player_missile_1 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.bullets)
quads.player_missile_2 = love.graphics.newQuad( 48, 0, 16, 16, sprite_sheets.bullets)
quads.player_laser = love.graphics.newQuad( 64, 0, 16, 16, sprite_sheets.bullets)

quads.power_up_1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.powerup)
quads.power_up_2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.powerup)
quads.power_up_3 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.powerup)

quads.fan_1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.fan)
quads.fan_2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.fan)
quads.fan_3 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.fan)

quads.dee01_1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.dee01)
quads.dee01_2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.dee01)
quads.dee01_3 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.dee01)

quads.explosion_s1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.explosion_small)
quads.explosion_s2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.explosion_small)
quads.explosion_s3 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.explosion_small)

quads.terrain_bottom_1= love.graphics.newQuad( 0, 0, 160, 32, sprite_sheets.mountains)
quads.terrain_bottom_2= love.graphics.newQuad( 0, 32, 160, 32, sprite_sheets.mountains)
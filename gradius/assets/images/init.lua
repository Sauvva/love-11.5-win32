love.graphics.setDefaultFilter( "nearest", "nearest", 8 )

sprite_sheets = {}
sprite_sheets.player_sprites = love.graphics.newImage("assets/images/player_sprites.png")
sprite_sheets.small_enemies = love.graphics.newImage("assets/images/small_enemies.png")
sprite_sheets.mountains = love.graphics.newImage("assets/images/mountains.png")


quads = {}
quads.ship_neutral = love.graphics.newQuad( 0, 0, 32, 16, sprite_sheets.player_sprites)
quads.ship_down = love.graphics.newQuad( 32, 0, 32, 16, sprite_sheets.player_sprites)
quads.ship_up = love.graphics.newQuad( 64, 0, 32, 16, sprite_sheets.player_sprites)
quads.option1 = love.graphics.newQuad( 0, 48, 16, 16, sprite_sheets.player_sprites)
quads.option2 = love.graphics.newQuad( 16, 48, 16, 16, sprite_sheets.player_sprites)
quads.player_bullet = love.graphics.newQuad( 32, 32, 16, 16, sprite_sheets.player_sprites)
quads.player_bullet_double = love.graphics.newQuad( 48, 32, 16, 16, sprite_sheets.player_sprites)
quads.power_up_1 = love.graphics.newQuad( 0, 16, 16, 16, sprite_sheets.player_sprites)
quads.power_up_2 = love.graphics.newQuad( 16, 16, 16, 16, sprite_sheets.player_sprites)
quads.power_up_3 = love.graphics.newQuad( 32, 16, 16, 16, sprite_sheets.player_sprites)

quads.fan_1 = love.graphics.newQuad( 0, 0, 16, 16, sprite_sheets.small_enemies)
quads.fan_2 = love.graphics.newQuad( 16, 0, 16, 16, sprite_sheets.small_enemies)
quads.fan_3 = love.graphics.newQuad( 32, 0, 16, 16, sprite_sheets.small_enemies)
quads.terrain_bottom_1= love.graphics.newQuad( 0, 0, 160, 32, sprite_sheets.mountains)
quads.terrain_bottom_2= love.graphics.newQuad( 0, 32, 160, 32, sprite_sheets.mountains)
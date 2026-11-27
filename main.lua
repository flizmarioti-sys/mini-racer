--player variables

player = {x = 98, y = 72, w = 10, h = 10, acc = 0, x_move = 0, y_move = 0, left = false, right = false, up = false ,down = false}

particles = {1,1,1,1,1,1,1,1,1,1,1,1,1,1,1}
checkpoint = {}
checkpoints_reached = 0
delay = 0
timer = 100

button = {
    left = {x = 500, y = 150, w = 40, h = 40},
    right = {x = 600, y = 150, w = 40, h = 40},
    up = {x = 550, y = 100, w = 40, h = 40} ,
    down ={x = 550, y = 200, w = 40, h = 40} 
}

map_one = {
    {0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0},
    {0,1,1,1,2,1,0,0,1,1,1,2,1,1,0,0,0,0,0,0,0,0,0},
    {0,1,0,0,0,1,1,2,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0},
    {0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0},
    {0,2,0,0,0,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0},
    {0,1,0,0,0,0,0,0,0,0,0,0,0,1,0,0,0,0,0,0,0,0,0},
    {0,1,1,1,1,1,1,1,1,1,2,1,1,1,0,0,0,0,0,0,0,0,0},
}


function love.load()
    
end

screen_manager = 'level_one'
app_manager = 'game'


function colliderect(obj1, obj2)
    return obj1.x < obj2.x + obj2.w and obj2.x < obj1.x + obj1.w
        and obj1.y < obj2.y + obj2.h and obj2.y < obj1.y + obj1.h
end



function love.update(dt)
    if app_manager == 'game' then
        game_update()
    
    else 
        menu_update()    
    end
end


function love.draw()
    if app_manager == 'game' then
        game_draw()
    
    else menu_draw()    
    end    
end


function game_update()
    --PLAYER MOVEMENT
    player.x = player.x + player.x_move
    player.y = player.y + player.y_move
    
    if love.keyboard.isDown("d") and player.x_move < 1.5 then
    	player.x_move = player.x_move + 0.05
    
    elseif love.keyboard.isDown("a") and player.x_move > -1.5 then
    	
        player.x_move = player.x_move - 0.05            
    end
    if player.x_move > 0 then
       player.x_move = player.x_move - 0.025
       
   elseif player.x_move < 0 then
       player.x_move = player.x_move + 0.025 
    end
        
    if love.keyboard.isDown("w") and player.y_move > -1.5 then
    	player.y_move = player.y_move - 0.05
        
    elseif love.keyboard.isDown("s") and player.y_move < 1.5 then
    	player.y_move = player.y_move + 0.05   
    end
    
    if player.y_move > 0 then
       player.y_move = player.y_move - 0.025
       
   elseif player.y_move < 0 then
       player.y_move = player.y_move + 0.025 
    end
    
    if player.acc > 0 then
    	player.acc = player.acc - 0.05
    end
    if player.acc < 0 then
    	player.acc = player.acc + 0.05
    end
    if love.keyboard.isDown("space") then
    	player.acc = player.acc + 0.1
    end
    
    
    -- LEVEL
    if screen_manager == 'level_one' then
       level_one_update() 
    end
    
    --TIMER
    delay = delay + 1
    
    if delay == 20 then
    	delay = 0
        timer = timer - 1
    end
    if timer == 0 then
       screen_manager = 'game_over'
       app_manager = 'menu' 
    end
end


function game_draw()
    
    if screen_manager == 'level_one' then
       level_one_draw() 
    end 
    
    --TIMER 
    love.graphics.setColor(0,0.8,0.8)
    love.graphics.rectangle('fill', 0,0,timer,20)
    
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('line',0,0,100,20)
    
    --CHECKPOINTS COMPLETED
    love.graphics.print('checkpoints : '..checkpoints_reached..' / 6', 0, 30)
    
    --CONTROLS
    -- LEFT
    love.graphics.rectangle('line',button.left.x, button.left.y, button.left.w, button.left.h)
    
    -- RIGHT
    love.graphics.rectangle('line',button.right.x, button.right.y, button.right.w, button.right.h)
    
    -- UP
    love.graphics.rectangle('line',button.up.x, button.up.y, button.up.w, button.up.h)
    
    -- DOWN
    love.graphics.rectangle('line',button.down.x, button.down.y, button.down.w, button.down.h)   
end


function level_one_update()
    for row = 1, #map_one do
       for col = 1, #map_one[row] do
           tile = map_one[row][col]
           
           if tile == 2 then
               check = {x = col * 32, y = row * 32,w = 32, h = 32 }
                table.insert(checkpoint, check)
           end 
        end
    end
    for col = 1, #particles do
        
    end
    if colliderect(checkpoint[1], player) and checkpoints_reached == 0 then
       checkpoints_reached = 1
          
    elseif colliderect(checkpoint[3], player) and checkpoints_reached == 1 then
       checkpoints_reached = 2 
    
    elseif colliderect(checkpoint[2], player) and checkpoints_reached == 2 then
        checkpoints_reached = 3
        
    elseif colliderect(checkpoint[5], player) and checkpoints_reached == 3 then
        checkpoints_reached = 4
        
    elseif colliderect(checkpoint[6], player) and checkpoints_reached == 4 then
        checkpoints_reached = 5
    
    elseif colliderect(checkpoint[4], player) and checkpoints_reached == 5 then
        checkpoints_reached = 6
    end
    
    
    
end

function level_one_draw()
    love.graphics.setBackgroundColor(0.3,0.3,0.8)
     
    
    for row = 1, #map_one do
        for col = 1, #map_one[row] do
            tile = map_one[row][col]
            
            if tile == 1 then
                love.graphics.setColor(0.2,0.2,0.6)
            	love.graphics.rectangle('fill', col * 32, row * 32, 32,32)
                
            end
            if tile == 2 then
                love.graphics.setColor(0.1, 0.1, 0.7)
                love.graphics.rectangle('fill', col * 32, row * 32, 32,32)
                check = {x = col * 32, y = row * 32,w = 32, h = 32 }
                table.insert(checkpoint, check)
            end            
            
    	end
    end
    
    --PLAYER
    love.graphics.setColor(0.8,0.8,1)
    love.graphics.rectangle('fill', player.x, player.y, player.w, player.h)
    
    
    
    
    
end
function menu_update()
    if screen_manager == 'game_over' then
        game_over_update()
    end 
    
end

function menu_draw()
    if screen_manager == 'game_over' then
       game_over_draw() 
    end
end

function game_over_update()    
   if love.keyboard.isDown("space") then
       app_manager = 'game'
       screen_manager = 'game_ove'
   end 
end

function game_over_draw()
    
   love.graphics.setColor(1,0,0)
   love.graphics.print('GAME OVER', 250, 0 , 0, 2,2) 
end

function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end

game = {}

--level manager 
level_unlocked = {one = true, two = false, three = false, four = false, five = false}
current_level = 1

--level_list_update = {level_one_update,level_}
--level_list_draw = {level_one_draw}

function game.game_update()
    
    --TRANSITION STUFF I GUESS
    if transition_inProgress ==  true then
       transition_screen = transition_screen + 0.05 
    end
    if transition_inProgress == false and transition_screen > 0 then
       transition_screen = transition_screen - 0.05 
    end
    
    
    for x = 1, 1 do
        new_particle = {player.x, player.y}
        table.insert(particles, new_particle)
        
    end
    
    --PLAYER MOVEMENT AND BUTTONS LOGIC
    player.x = player.x + player.x_move
    player.y = player.y + player.y_move
    
    --LEFT AND RIGHT
    if colliderect(mouse, button.left) then
       player.left = true 
    else player.left = false
    end
    
    if colliderect(mouse, button.right) then
        player.right = true
    else player.right = false
    end
    
    if love.keyboard.isDown("d") and player.x_move < 1.5 or player.right == true and player.x_move < 1.5 then
    	player.x_move = player.x_move + 0.05
    
    elseif love.keyboard.isDown("a") and player.x_move > -1.5 or player.left == true and player.x_move > -1.5 then
    	
        player.x_move = player.x_move - 0.05            
    end
    if player.x_move > 0 then
       player.x_move = player.x_move - 0.025
       
   elseif player.x_move < 0 then
       player.x_move = player.x_move + 0.025 
    end
    
    
    --UP AND DOWN
    if colliderect(mouse, button.up) or love.keyboard.isDown("w") then
        player.up = true
    else player.up = false
    end    
    
    if colliderect(mouse,button.down) or love.keyboard.isDown("s") then
       player.down = true
   else player.down = false  
    end
    
    
    if player.up == true and player.y_move > -1.5 then
    	player.y_move = player.y_move - 0.05
        
    elseif player.down == true and player.y_move < 1.5 then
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
    
     
    
    if colliderect(mouse, pause_button) then
        screen_manager = 'pause_menu'
        app_manager = 'menu'
        
    end
end


function game.game_draw()
    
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
    
    -- SCREEN STATE
    --love.graphics.print(screen_manager, 0, 200)
    --mouse
    love.graphics.rectangle('line', mouse.x, mouse.y, mouse.w, mouse.h)
    
       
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
    
    if colliderect(player, finish_line)  and checkpoints_reached == 6 then
       transition_inProgress = true
   end
   
   if transition_screen >= 0.9 then
       screen_manager = 'win_menu'
       app_manager = 'menu'
       transition_screen = 0
       transition_inProgress = false
       checkpoints_reached = 0
        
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
    
    --finishline
    love.graphics.setColor(0.5,0.5,1)
    love.graphics.rectangle('fill', 64, 96,32, 16)
    
    --not so useful words and signs
    love.graphics.setColor(1,1,1)
    love.graphics.print('pass all the checkpoints', 160, 160)
    
    --pause sign
    --love.graphics.rectangle('line', 295, 0, 40,20)
    love.graphics.print('||', 300, 0, 0, 2,1)
    
    -- i guess this are signs that are supposed to direct the player 
    love.graphics.print('>>' , 128, 70)
    love.graphics.print('>>' , 328, 70)
    love.graphics.print('<<' , 256, 230)
    
    love.graphics.setColor(0,0,0,0.05)
    for x = 1, #particles do
        article = particles[x]
        particle = {x = article[1] , y = article[2]}
        love.graphics.rectangle('fill', particle.x, particle.y, 4,4) 
        love.graphics.rectangle('fill', particle.x , particle.y + 8, 4,4)     
        love.graphics.rectangle('fill', particle.x + 8, particle.y, 4,4)
        love.graphics.rectangle('fill', particle.x + 8, particle.y + 8, 4,4)
        
    end
    
    
    --PLAYER
    love.graphics.setColor(0.8,0.8,1)
    love.graphics.rectangle('fill', player.x, player.y, player.w, player.h)
        
end


--level two(extremely obvious i just wanted to comment)
function level_two_update()
    
end

function level_two_draw()
    
end
return game
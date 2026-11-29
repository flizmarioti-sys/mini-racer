--player variables

player = {x = 98, y = 72, w = 10, h = 10, acc = 0, x_move = 0, y_move = 0, left = false, right = false, up = false ,down = false}
particles = {}

--SCREEN TOUCH VARIABLES
local mouse = {x = 0, y =0 , w = 40, h = 40}
screen_touch = false


--BUTTON
--game
button = {
    left = {x = 500, y = 150, w = 40, h = 40},
    right = {x = 600, y = 150, w = 40, h = 40},
    up = {x = --[[550]] 550, y = 100, w = 40, h = 40} ,
    down ={x = --[[550]] 550, y = 200, w = 40, h = 40} 
}

pause_button = {x = 300,y = 0,w = 40,h = 20}


finish_line = {x = 64,y = 96,w = 32,h = 16}


-- main menu
play_button = {x = 250,y = 100,w = 150,h = 50}


retry_menu_button = {
-- retry
retry = {x = 250,y = 100,w = 150,h = 50},

--home button
home = {x = 250,y = 200,w = 150,h = 50}
}

--PAUSE MENU  
pause_menu_button = {
    continue = {x = 200,y = 100,w = 215,h = 50},
    home = {x = 250,y = 200,w = 150,h = 50}
}

--TILE MAPS
--LEVEL ONE
checkpoint = {}
checkpoints_reached = 0
delay = 0
timer = 100

--TRNSITION SCREEN
transition_screen = 0
transition_inProgress = false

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

screen_manager = 'main_menu'
app_manager = 'menu'


function colliderect(obj1, obj2)
    return obj1.x < obj2.x + obj2.w and obj2.x < obj1.x + obj1.w
        and obj1.y < obj2.y + obj2.h and obj2.y < obj1.y + obj1.h
end



function love.update(dt)
    if screen_touch == true then
        mouse_x, mouse_y = love.mouse.getPosition() 
        
        mouse.x = mouse_x - 20
        mouse.y = mouse_y - 20
        
    else
        mouse.x, mouse.y = -100, 0
    end
    
    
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
    
    love.graphics.setColor(1,1,1,transition_screen)
    love.graphics.rectangle('fill', 0,0, 700, 350)  
end
del_x = 0

function game_update()
    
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




-- THINGS TO DO WITH MENUS
function menu_update()
    if screen_manager == 'game_over' then
        game_over_update()
        
    elseif screen_manager == 'main_menu' then
        main_menu_update()
        
    elseif screen_manager == 'pause_menu' then
        pause_menu_update()
        
    elseif screen_manager == 'win_menu' then
        win_menu_update() 
    end 
    
end

function menu_draw()
    if screen_manager == 'game_over' then
       game_over_draw()
       
   elseif screen_manager == 'main_menu' then
       main_menu_draw()
    elseif screen_manager == 'pause_menu' then
        pause_menu_draw()
        
    elseif screen_manager == 'win_menu' then
        win_menu_draw()
    end
end


function game_over_update()    
   if love.keyboard.isDown("space") or colliderect(retry_menu_button.retry, mouse) then
       app_manager = 'game'
       screen_manager = 'level_one'
       timer = 100
       checkpoints_reached = 0
       player.x, player.y = 98, 72
       for x in pairs(particles) do
          particles[x] = nil
       end
       
       
   end
   if colliderect(mouse, retry_menu_button.home) then
       screen_manager = 'main_menu'
       app_manager = 'menu'       
       
       
   end 
end

function game_over_draw()
   love.graphics.setBackgroundColor(0.3,0.3,0.8)
   
   --TITLE 
   love.graphics.setColor(1,0,0)
   love.graphics.print('GAME OVER', 200, 0 , 0, 4,4)
   
   --BUTTONS
   love.graphics.setColor(1,1,1)
   
   --RETRY
   love.graphics.rectangle('line', 250, 100, 150, 50)
   love.graphics.print('RETRY', 260, 102.5, 0 , 3, 3)
   
   --HOME
   love.graphics.rectangle('line', 250, 200, 150, 50)
   love.graphics.print('HOME', 260, 202.5, 0 , 3, 3)
    
end

function main_menu_update()
    if colliderect(mouse, play_button) then
       screen_manager = 'level_one'
       app_manager = 'game'
        
    end
        
end


function main_menu_draw()
    love.graphics.setBackgroundColor(0.3,0.3,0.8)
    
    --TITLE
    love.graphics.setColor(1,1,1)
    love.graphics.print('MINI RACER', 130,0,0,5,5)
    
    --PLAY BUTTON
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('line', 250, 100, 150, 50)
    love.graphics.print('PLAY', 280, 100,0,3,3)
    
end


function pause_menu_update()
    if colliderect(mouse, pause_menu_button.continue) then
    	screen_manager = 'level_one'
        app_manager = 'game'
        
    end
    
    if colliderect(mouse, pause_menu_button.home) then
       screen_manager = 'main_menu'  
    end
    
end

function pause_menu_draw()
    love.graphics.setBackgroundColor(0,0,0.5)
    
    love.graphics.setColor(1,1,1)
    
    --TITLE
    love.graphics.print('PAUSE MENU', 150, 0, 0 , 4,4)
    
    --CONTINUE
   love.graphics.rectangle('line', 200, 100, 215, 50)
   love.graphics.print('CONTINUE', 210, 102.5, 0 , 3, 3)
   
   --HOME
   love.graphics.rectangle('line', 250, 200, 150, 50)
   love.graphics.print('HOME', 260, 202.5, 0 , 3, 3)
    
    
end

function win_menu_update()
    if transition_screen > 0 then
    	transition_screen = transition_screen - 0.1
    end
    
    
end

function win_menu_draw()
    love.graphics.setBackgroundColor(0,0,0.5)
    
    --TITLE
    love.graphics.setColor(1,1,0)
    love.graphics.print('WIN MENU', 200,0,0, 4,4)
    
    --RETRY
    love.graphics.setColor(1,1,1)
    love.graphics.rectangle('line', 100, 150, 100,40)
    love.graphics.print('RETRY', 110, 150, 0, 2,2)
    
    -- HOME
    love.graphics.rectangle('line', 250, 150, 100,40)
    love.graphics.print('HOME', 260, 150, 0, 2,2)
    
    -- NEXT
    love.graphics.rectangle('line', 400, 150, 100,40)
    love.graphics.print('NEXT', 410, 150, 0, 2,2)
    
    
end


function love.keypressed(key)
    if key == "escape" then
        love.event.quit()
    end
end

function love.mousepressed(x,y,button)
    if button == 1 then
       screen_touch = true 
    end
end


function love.mousereleased(x, y, button)
   if button == 1 then
       screen_touch = false
   end 
    
end
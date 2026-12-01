Menu = {}

levels_list = {
    {1,1,1,1,1},
    {1,1,1,1,1}
}
-- THINGS TO DO WITH MENUS
function Menu.menu_update()
    if screen_manager == 'game_over' then
        game_over_update()
        
    elseif screen_manager == 'main_menu' then
        main_menu_update()
        
    elseif screen_manager == 'pause_menu' then
        pause_menu_update()
        
    elseif screen_manager == 'win_menu' then
        win_menu_update()
        
    elseif screen_manager == 'level_menu' then
        level_menu_update() 
    end 
    
end

function Menu.menu_draw()
    if screen_manager == 'game_over' then
       game_over_draw()
       
   elseif screen_manager == 'main_menu' then
       main_menu_draw()
       
    elseif screen_manager == 'pause_menu' then
        pause_menu_draw()
        
    elseif screen_manager == 'win_menu' then
        win_menu_draw()
        
    elseif screen_manager == 'level_menu' then
        level_menu_draw()
         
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
       screen_manager = 'level_menu'
       app_manager = 'menu'
        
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
    if colliderect(mouse, win_menu_buttons.retry) then
        app_manager = 'game'
       screen_manager = 'level_one'
       timer = 100
       checkpoints_reached = 0
       player.x, player.y = 98, 72
       for x in pairs(particles) do
          particles[x] = nil
       end
       
    end
    
    if colliderect(mouse, win_menu_buttons.home) then
       app_manager = 'menu'
       screen_manager = 'main_menu' 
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

function level_menu_update()
    
end

function level_menu_draw()
    local level = 1
    love.graphics.setBackgroundColor(0,0,0.5)
    for row = 1, #levels_list do
        for col = 1, #levels_list[row] do
            love.graphics.setColor(1,1,1)
            love.graphics.rectangle('line', col * 100, row * 100, 40, 40)
            if level < 10 then
                local levels = love.graphics.print(level, col * 105, row * 105, 0, 2,2)
            
            else    
                local levels = love.graphics.print(level, col * 100, row * 100, 0, 2,2)
            end
            
            level = level + 1 
        end
    end
    
end


return Menu
--player variables

player = {x = 98, y = 72, w = 10, h = 10, acc = 0, x_move = 0, y_move = 0, left = false, right = false, up = false ,down = false}
particles = {}

--SCREEN TOUCH VARIABLES
mouse = {x = 0, y =0 , w = 40, h = 40}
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


--WIN MENU
win_menu_buttons = {
   retry = {x = 100,y = 150,w = 100,h = 40},
   home = {x = 250,y = 150,w = 100,h = 40},
   next = {x = 400,y = 150,w = 100,h = 40}
}


--TRNSITION SCREEN
transition_screen = 0
transition_inProgress = false


--TILE MAPS
--LEVEL ONE
checkpoint = {}
checkpoints_reached = 0
delay = 0
timer = 100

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

--IMPORTING OTHER FILES
local level = require("levels") 
local menu = require("menus")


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
        level.game_update()
    
    else 
        menu.menu_update()    
    end
end


--MAIN GAME STATE MANAGER
function love.draw()
    if app_manager == 'game' then
        level.game_draw()
    
    else menu.menu_draw()    
    end  
    
    love.graphics.setColor(1,1,1,transition_screen)
    love.graphics.rectangle('fill', 0,0, 700, 350)  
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
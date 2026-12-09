function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300
end
local player = {x=384,y=284,w=32,h=32,speed=200}
function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
local dx,dy = 0,0
  if love.keyboard.isDown("left") then dx =  - playerspeed * dt end
  if love.keyboard.isDown("right") then dx =  playerspeed * dt end
  if love.keyboard.isDown("up") then dy =  - playerspeed * dt end
  if love.keyboard.isDown("down") then dy = playerspeed * dt end
 player.x = player.x +dx
  player.y = player.y + dy
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.clear(0,0,0)
  love.graphics.setColor(0.5, 0.5, 0.8)
  love.graphics.rectangle("fill", player.x, player.y, player.h,player.w)
end

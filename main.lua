
local player = {x=384,y=284,w=32,h=32,speed=200}
local images = {}
-- scale and draw images to fit inside a box
local function drawSprite(image,box)
  local scaleX = box.w/image:getWidth()
  local scaleY = box.h/image:getHeight()
  love.graphics.draw(image,box.x,box.y,0,scaleX,scaleY)
end
function love.load()
  -- keep pixel art sharp while scaling up
  love.graphics.setDefaultFilter("nearest","nearest")
images.player= love.graphics.newImage("sprites/player.png")
end
function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
local dx,dy = 0,0
  if love.keyboard.isDown("left") then dx =  - player.speed * dt end
  if love.keyboard.isDown("right") then dx =  player.speed * dt end
  if love.keyboard.isDown("up") then dy =  - player.speed * dt end
  if love.keyboard.isDown("down") then dy = player.speed * dt end
 player.x = player.x +dx
  player.y = player.y + dy
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.clear(0.8,0.7,0.9)
  love.graphics.setColor(1,1,1)
  drawSprite(images.player,player)
end

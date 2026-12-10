
local WIDTH ,HEIGHT = 800,600
local player = {x=384,y=284,w=32,h=32,speed=200}
-- list of wall boxes
local walls = {
  -- outer border
  { x = 0,y = 0,w = WIDTH,h = 40 },
  {x = 0,y = HEIGHT-40,w = WIDTH,h = 40},
  {x = 0,y = 0,w = 40,h = HEIGHT},
  {x = WIDTH-40,y = 0,w = 40,h = HEIGHT},
  -- Interior walls
  {x = 120, y = 120, w = 200, h = 40},
  {x = 480, y = 120, w = 200, h = 40},
  {x = 120, y = 440, w = 200, h = 40},
  {x = 480, y = 440, w = 200, h = 40},
  {x = 200, y = 240, w = 40, h = 120},
  {x = 560, y = 240, w = 40, h = 120},
}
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
  -- clear gives background colour
  love.graphics.clear(0.8,0.7,0.9)
  -- draw the walls
  love.graphics.setColor(0.25,0.2,0.35)
  for _,  wall in ipairs(walls) do
  love.graphics.rectangle("fill",wall.x,wall.y,wall.w,wall.h)
  end
  -- sprite
  love.graphics.setColor(1,1,1)
  drawSprite(images.player,player)
end

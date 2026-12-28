local endscrean1 = {}
local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest") 
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")
function endscrean1.draw()
  love.graphics.draw(sprite, 10, 100, 0.1, 6, 4)
  love.graphics.draw(sprite2, 10, 200, -.1, 7, 4)
  
end

return redscrean1
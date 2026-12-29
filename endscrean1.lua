local endscrean1 = {}

local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")

function endscrean1.draw()
  love.graphics.setColor(1,1,1)
  love.graphics.rectangle("fill",0,0,850,850)
  love.graphics.draw(sprite,100,100,-.2,19,5)
  love.graphics.draw(sprite2,200,170,0.2,19,7)
  love.graphics.setColor(0,1,0)
  love.graphics.print("You're Score is "..score,100,350,-.3,2)
  love.graphics.print(start,100,100)
  love.graphics.print(k,110,110)
  love.graphics.print("To Start Again Press 'Enter' ",250,500,0,1.3)
  love.graphics.setColor(1,1,1)
  resetGame()
end

return endscrean1

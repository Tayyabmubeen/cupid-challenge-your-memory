local endscrean1 = {}

local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")

function endscrean1.draw()
  love.graphics.draw(sprite, 10, 100, 0.1, 6, 4)
  love.graphics.draw(sprite2, 100, 100, -.1, 1, 1)
  love.graphics.setColor(.2,.4,.9)
  love.graphics.rectangle("fill",0,0,850,850)
  love.graphics.setColor(1,1,1)
  love.graphics.print("You're Score is "..score,100,100,.3,1.4)
  love.graphics.print("To Start Again Press 'Enter' ",250,400,0,1.3)

end
return endscrean1

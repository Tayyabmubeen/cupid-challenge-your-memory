local es = {}
-- sprites/sprite-4.png: 32×32
local sprite4 = love.graphics.newImage("sprites/sprite-4.png")
sprite4:setFilter("nearest", "nearest") -- keeps the pixels sharp when the image is scaled

-- in love.draw():
 -- x, y, rotation, scale x, scale y

function es.draw()
  love.graphics.setColor(.2,.7,.4)
  love.graphics.rectangle("fill",0,0,850,850)
  love.graphics.setColor(1,1,1)
  love.graphics.print("Wanna Challenge Again!",20,200,-.3,2)
  love.graphics.print("Press 'Enter'",450,370,-.3,2)
  love.graphics.draw(sprite4, 10, 350, 0, 8, 8)
  love.graphics.print("You Have Only Made "..pscore+score.." Correct Ans...",10,250,0,1.6,.9)
end

return es

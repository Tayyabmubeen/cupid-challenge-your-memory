local ss = {}

function ss.draw()
  love.graphics.setFont(tfont)
  love.graphics.print("Wanna Challenge Your Memory!",120,200)
  love.graphics.print("Click 'Enter' To Start The Chellange",100,250)
  love.graphics.setFont(font)
  love.graphics.print("Press 'Ecs' to leave the game!")
  
end
return ss
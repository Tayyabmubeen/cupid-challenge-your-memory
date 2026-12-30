local ss = {}

function ss.draw()
  love.graphics.setFont(tfont)
  love.graphics.setColor(.6,.9,.5)
  love.graphics.print("press r if the shape before previous shape is",0,0,0,.96)
  love.graphics.print("rectangle, t for triangle, e for ellips",100,450,0,.94)
  love.graphics.print("and c for circle.",250,500,0,.93)
  love.graphics.setColor(1,1,1)
  love.graphics.print("Wanna Challenge Your Memory!",120,200,-.2)
  love.graphics.setColor(.2,.7,.4)
  love.graphics.print("Click 'Enter' To Start The Chellange",100,250)
  love.graphics.setColor(1,1,1)
  love.graphics.setFont(font)
  love.graphics.print("Press 'Ecs' to leave the game!",200,400,-.2,1.2)

end
return ss

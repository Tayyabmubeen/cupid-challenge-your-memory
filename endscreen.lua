local es = {}

function es.draw()
  love.graphics.setColor(.2,.4,.9)
  love.graphics.rectangle("fill",0,0,850,850)
  love.graphics.setColor(1,1,1)
  love.graphics.print("You're Score is "..score,100,100,.3)
  love.graphics.print("your score is "..score,100,10)
end

return es
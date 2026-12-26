local ss = require("startscreen")

function love.load()
  x, y = 0,0
  tfont = love.graphics.newFont(50)
  font = love.graphics.newFont(30)
  ss.draw()
  resetGame()
end


function resetGame()
  number = {}
  k = 0
  timer = 0
  vertices = {x1,x2,x3,y1,y2,y3}
end

function love.update(dt)
 for i=1,10 do
    local j = love.math.random(1,4)
    table.insert(number,j)
  end
  if timer>0 then
    timer = timer-dt
  end

end

function love.draw()
  if timer>0 then
    love.graphics.print(k)
    if number[k] == 1 then
      love.graphics.rectangle("fill",400,300,50,80)
    elseif number[k] == 2 then
      love.graphics.circle("fill",400,300,90)
    elseif number[k]==3 then
      love.graphics.ellipse("fill",400,300,50,80)
    elseif number[k]==4 then
      love.graphics.polygon("fill",400,200,300,400,500,400)
    end
  else
    timer = 2
    k = k+1
  end
end



function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  elseif key=="kpenter" or key == "return" then
    resetGame()
  end
end


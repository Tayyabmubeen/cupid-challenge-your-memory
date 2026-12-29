local ss = require("startscreen")
local r1 = require("r1")
local endscrean1 = require("endscrean1")
local es = require("endscreen")
local sprite = love.graphics.newImage("sprites/sprite.png")
sprite:setFilter("nearest", "nearest")
local sprite2 = love.graphics.newImage("sprites/sprite-2.png")
sprite2:setFilter("nearest", "nearest")

function love.load()
  tfont = love.graphics.newFont(40)
  font = love.graphics.newFont(30)
  start = "start"
  ss.draw()
  resetGame()
end


function resetGame()
  number = {}
  k = 0
  score = 0
  timer = 2
  f = true
  tflag = true
  for i=1,50 do
    local j = love.math.random(1,4)
    table.insert(number,j)
  end
end

function love.update(dt)
  if start~="play" then return end
  if timer>0 then
    timer = timer-dt
  end

  if k==25 and score>=12 then
    tflag = false
    start = "level2"
  elseif k>50 then
    start = 'over'
  else
    start = "fail"
  end
end


function love.draw()
  love.graphics.print(score,200,20)
  if start == "start" then
    ss.draw()
    return
  end
  if timer>0 and f then
    love.graphics.print(k)
    if number[k] == 1 then
      love.graphics.setColor(1,0,1)
      love.graphics.rectangle("fill",150,200,500,300)
    elseif number[k] == 2 then
      love.graphics.setColor(1,1,0)
      love.graphics.circle("fill",400,300,200)
    elseif number[k]==3 then
      love.graphics.setColor(0,1,1)
      love.graphics.ellipse("fill",400,300,300,200)
    elseif number[k]==4 then
      love.graphics.setColor(1,1,1)
      love.graphics.polygon("fill",400,100,100,500,700,500)
    end

    if tflag then
      timer = 2
      k = k+1
      f = true
    else
      timer = 1.25
    end
  end


  if start=="over" then
    es.draw()
    return
  end

  if start=="fail" then
    endscrean1.draw()
    return
  end

  if k==25 and score>=12 then
    r1.draw()
    return
  elseif k==25 and score<12 then
    love.graphics.print("You're score is "..score,250,400)
    endscrean1.draw()
    return
  end

  if k==50 then
    es.draw()
    return
  end

end


function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  elseif key=="return" then
    start = "play"
    resetGame()
  end
  if start=="play" and k>2 and f then
    f = false
    if key=="r" and number[k-2] == 1 then
      score = score+1
    elseif key=='c' and number[k-2]==2 then
      score = score+1
    elseif key=='e' and number[k-2]==3 then
      score = score+1
    elseif key=='t' and number[k-2]==4 then
      score = score+1
    end
  end
end


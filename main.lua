local ss = require("startscreen")
local r1 = require("r1")
local endscrean1 = require("endscrean1")
local es = require("endscreen")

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
  score = 10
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
  if timer>0 then timer = timer-dt end

  if k==25 and score>=12 then
    tflag = false
    start = "level2"
  elseif k==25 and score<12 then
    start = 'fail'
  elseif k>50 then
    start = "over"
  end
end


function love.draw()
  love.graphics.print(score,200,20)
  if start == "start" then
    ss.draw()
    return
  end
  if timer<0 and flag then
    tflag = false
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
  end
  love.graphics.setColor(1,1,1)
  if timer<0 then
    timer = 2
    k = k+1
    tflag = true
    -- else
    --   timer = 1.25
  end

  if start=="over" then es.draw() return end
  if start=="fail" then endscrean1.draw() return end

  if k==25 and score>=12 then
    r1.draw()
    return
  end
  if k==25 and score<12 then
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
  elseif key=="return" or key=="kpenter" then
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


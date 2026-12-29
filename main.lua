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
  round2()
  pk = 0
  round = 1
  pscore = 0
end

function resetGame()
  number = {}
  k = 0
  score = 13
  timer = 1.5
  roundandend = true
  f = true
  tflag = true
  state = "not"
  for i=1,50 do
    local j = love.math.random(1,4)
    table.insert(number,j)
  end
end

function round2()
  number = {}
  k = 27
  score = 0
  timer = 1
  f = true
  tflag = true
  state = "not"
  for i=1,50 do
    local rt = love.math.random(1,4)
    table.insert(number,rt)
  end
end

function love.update(dt)
  if start~="play" then return end
  if timer>0 then timer = timer-dt*80  end

  if k==26 and score>=12 then
    tflag = false
    state = "level2"
    pscore = score
    pk = 26
  elseif k==26 and score<12 then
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
  if timer>0 and start~='fail' then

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
  if timer<0 and state~="level2" then
    timer = 1.5
    k = k+1
    f = true
  else
      timer = 1
  end

  if start=="over" then es.draw() return end
  if start=="fail" then endscrean1.draw() return end
  if state=="level2" then r1.draw() return end
end


function love.keypressed(key)

  if key == "escape" then
    love.event.quit()
  elseif key=="return" or key=="kpenter" then
    start = "play"
    resetGame()
  end
  if key == "space" and state == "level2" then
    start = "play"
    round2()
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


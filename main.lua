local ss = require("startscreen")
local r1 = require("r1")
local endscrean1 = require("endscrean1")
local es = require("endscreen")
local soundEffect = love.audio.newSource("sfx/sound-effect.wav", "static")
local soundEffect2 = love.audio.newSource("sfx/sound-effect-2.wav", "static")


function love.load()
  tfont = love.graphics.newFont(40)
  font = love.graphics.newFont(30)
  start = "start"
  first1 = 1
  ss.draw()
  resetGame()
  round2()
  pk = 0
  changeover = false
  pscore = 0
end

function resetGame()
  number = {}
  k = 1
  duration = 0
  wrongduration = 0
  score = 0
  timer = 1.5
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

  if timer>0 then timer = timer-dt  end

  if duration > 0 then
    duration = duration - dt
  end
  if wrongduration >0 then
    wrongduration = wrongduration-dt
  end

  if k>=26 and score>=12 then
    tflag = false
    changeover = true
    state = "level2"
    pscore = score
    pk = 26

  elseif k==26 and score<12 then
    start = 'fail'

  elseif k>50 then
    start = "over"
  end

  if timer < 0 and k<=26 then
    timer = 1.5
    k = k+1
    f = true
  end

  if timer <0 and k>26 then
    timer = 1
    k=k+1
    f=true
  end


end

function love.draw()
  if start == "start" then
    ss.draw()
    return
  end

  if timer>0 and start~='fail' then

    love.graphics.print("Score: "..score+pscore,300,10)
    love.graphics.print("Turn: "..k,2,10)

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



  if start=="over" then es.draw() return end
  if start=="fail" then endscrean1.draw() return end
  if state=="level2" then
    r1.draw()
    return
  elseif first1==2 and k==26 then
    s=es.draw()
    return
  end

  if duration>0 then
    love.graphics.setColor(.5,1,.5)
    love.graphics.rectangle("fill",0,0,850,850)
    soundEffect:clone():play()  
    love.graphics.setColor(1,1,1)
  end

  if wrongduration>0 then
    love.graphics.setColor(1,.5,.5)
    love.graphics.rectangle('fill',0,0,850,850)
    soundEffect2:clone():play()
    love.graphics.setColor(1,1,1)
  end
end


function love.keypressed(key)

  if key == "escape" then
    love.event.quit()
  elseif (key=="return" or key=="kpenter") and start~="play"then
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
      duration = .2

    elseif key=='c' and number[k-2]==2 then
      score = score+1
      duration = .2

    elseif key=='e' and number[k-2]==3 then
      score = score+1
      duration = .2

    elseif key=='t' and number[k-2]==4 then
      score = score+1
      duration = .2
    end

    if duration <= 0 then
      wrongduration = .1
    end
  end

end

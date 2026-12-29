local r1 = {}

function r1.draw()
  love.graphics.setColor(1,.5,.9)
  love.graphics.rectangle('fill',0,0,850,850)
  love.graphics.setColor(1,0,0)
  love.graphics.print("RoUnD II",300,50,0,1.2,2)
  love.graphics.setColor(1,1,1)
  love.graphics.line(300,120,500,130)
  love.graphics.print("Ohh! You Have Qualified The Easy Round",10,50,.2,1.4)
  love.graphics.print("ReAdy fOr NeXt rOunD? ",50,500,-.27,1.6)
  love.graphics.setColor(.1,0,1)
  love.graphics.print("PrEss 'SpaCe' if you have enough cOurAGe",10,250,0,1,1.4)
  love.graphics.print("OtherwIsE LeAve is bEsT OptIoN bY prEssiNg 'esC'",12,300,0,1,2)

end

return r1

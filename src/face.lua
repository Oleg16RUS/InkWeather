local function font(i) return i==1 and C.fonts.small or i==3 and C.fonts.large or C.fonts.medium end
local function width(s,i) return font(i):measure(s) or 9999 end
local function fit(s,i,w)
  if width(s,i)<=w-2 then return s end
  local lo,hi=0,(utf8.len(s) or 1)-1
  local r='…'
  while lo<=hi do
    local mid=(lo+hi)//2
    local v=s:sub(1,utf8.offset(s,mid+1)-1)..'…'
    if width(v,i)<=w-2 then r=v;lo=mid+1 else hi=mid-1 end
  end
  return r
end
local function txt(g,x,y,s,i,w,bold,align,color)
  g:text(x,y,fit(tostring(s),i,w),{font=font(i),color=color or 15,align=align or 'center',valign='middle',bold=bold or false})
end
local function box(g,x,y,w,h,fill,col,r,lw)
  g:rect(x,y,w,h,{fill=fill,color=col or 15,radius=r or 0,line_width=lw or 1})
end
local function shape(g,name,x,y,sx,sy)
  for n,line in ipairs(paths[name]) do
    local pts={}
    for j=1,#line,2 do
      pts[j]=round(x+line[j]*sx);pts[j+1]=round(y+line[j+1]*sy)
    end
    g:polygon(pts,{fill=true,color=n==1 and 15 or 0})
  end
end
local function digits(g,s,x,y,sx,sy,step)
  for i=1,#s do shape(g,'n'..s:sub(i,i),x+(i-1)*step,y,sx,sy) end
end
local function disk(g,x,y,r,w,color)
  g:circle(round(x),round(y),max(1,round(r)),{fill=not w,line_width=w or 1,color=color or 15})
end
local function kind(k)
  if k==0 then return 0 elseif k<=2 then return 1 elseif k==3 then return 2
  elseif k<=48 then return 3 elseif k<=55 then return 4 elseif k<=57 or k==66 or k==67 then return 8
  elseif k<=65 then return 5 elseif k<=77 or k==85 or k==86 then return 6
  elseif k<=82 then return 9 elseif k==95 then return 7 else return 10 end
end
-- All rectangles are relative to the upper left of a native-size bitmap.
local ink={fill=true,color=15,radius=0,line_width=1}
local function icon(g,k,day,x,y,small)
  local id=(day==0 and k<=1) and (12+k) or (1+k)
  local data=(small and hourlyIcons or currentIcons)[id]
  for i=1,#data,4 do
    local a,b,w,h=data:byte(i,i+3)
    g:rect(x+a-35,y+b-35,w-35,h-35,ink)
  end
end
local function arrow(g,deg)
  local a=math.rad(deg+180)
  local c,s=math.cos(a),math.sin(a)
  local p={-2,10,2,10,2,-1,7,-1,0,-11,-7,-1,-2,-1}
  for i=1,#p,2 do
    local x,y=p[i],p[i+1]
    p[i],p[i+1]=round(166+x*c-y*s),round(405+x*s+y*c)
  end
  g:polygon(p,{color=15,fill=true})
end
local function temperature(g,t)
  local a=tostring(math.abs(round(t)))
  local neg=round(t)<0
  local x=round(310-(34*#a+(neg and 31 or 0)+15)/2)
  if neg then box(g,x,324,21,6,true);x=x+31 end
  digits(g,a,x+17,295,.62,.739,34)
  disk(g,x+34*#a+9,296,7,3)
end
local function degrees(t) return num(t,-100,100) and (round(t)..'°') or '—' end
-- Native 6 x 8 oval with two-pixel sides and a two-pixel gap.
-- No dependency on the firmware's small-radius circle outline.
local function minuteZero(g,x)
  g:rect(x+2,442,2,1,ink)
  g:rect(x+1,443,4,1,ink)
  g:rect(x,444,2,4,ink)
  g:rect(x+4,444,2,4,ink)
  g:rect(x+1,448,4,1,ink)
  g:rect(x+2,449,2,1,ink)
end
local function weather(g,w,h)
  local k=w.code and kind(w.code)
  if k then
    icon(g,k,w.day,124,271,false)
    temperature(g,w.temp)
  else
    box(g,293,323,34,5,true)
  end
  txt(g,77,405,k and tr('w'..(k+1)) or '—',1,144,true)
  if num(w.direction,0,360) and w.speed~=0 then arrow(g,w.direction) end
  txt(g,227,405,num(w.speed,0,200) and fmt('%.1f',w.speed)..tr('speed') or '—',1,99)
  local range=k and (degrees(w.hi)..'…'..degrees(w.lo)) or '—'
  local full=k and (tr('temp')..range) or range
  txt(g,375,405,width(full,1)>183 and range or full,1,186)
  g:line(18,430,462,430,{color=15})
  for i=1,6 do
    local x=49+(i-1)*76
    local r=w.rows[i]
    if i==1 then txt(g,x,452,tr('now'),1,75,true)
    else
      txt(g,x-7,452,r and r.hour or fmt('%02d',(h+2*(i-1))%24),1,33)
      minuteZero(g,x+5);minuteZero(g,x+13)
      g:line(x+5,452,x+18,452,{color=15})
    end
    if r then
      icon(g,kind(r.code),r.day,x-26,472,true)
      txt(g,x,534,degrees(r.temp),2,72,true)
    else txt(g,x,504,'—',2,70) end
  end
end
local function dimensions(b)
  if b:sub(1,8)=='\137PNG\r\n\26\n' and #b>=24 then
    local function be32(i) local a,c,d,e=b:byte(i,i+3); return ((a*256+c)*256+d)*256+e end
    return be32(17),be32(21)
  end
  if b:sub(1,2)~='\255\216' then return end
  local p=3
  while p+8<=#b do
    if b:byte(p)~=255 then return end
    while b:byte(p)==255 do p=p+1 end
    local m=b:byte(p); p=p+1
    if not m or m==0xd9 or m==0xda then return end
    if m~=0x01 and not (m>=0xd0 and m<=0xd7) then
      local a,c=b:byte(p,p+1); if not c then return end
      local n=a*256+c; if n<2 or p+n-1>#b then return end
      if (m>=0xc0 and m<=0xc3) or (m>=0xc5 and m<=0xc7) or (m>=0xc9 and m<=0xcb) or (m>=0xcd and m<=0xcf) then
        if n<7 then return end
        local h1,h2,w1,w2=b:byte(p+3,p+6); return w1*256+w2,h1*256+h2
      end
      p=p+n
    end
  end
end
local image,loaded,imageError
local function release()
  if image then pcall(function() image:release() end) end
  image=nil;loaded=nil;imageError=nil
end
local function decode(file)
  local bytes
  if nameOK(file) then
    local n=C.storage:size(file)
    if not n or n>196608 then return end
    bytes=C.storage:read(file)
  end
  if type(bytes)~='string' then return end
  local w,h=dimensions(bytes)
  if not w or w<1 or h<1 or w>1440 or h>1440 or w*h>460800 then return end
  return C.image:decode(bytes,{max_w=w,max_h=h})
end
local function art(g,y)
  if loaded~=S.file then
    release();loaded=S.file
    if S.file=='' then return end
    local ok,v=pcall(decode,S.file)
    if not ok or not v then
      imageError=true
      return
    end
    if ok then image=v end
  end
  if not image then return end
  local w,h=image.width,image.height
  local opt={}
  if S.fit==3 then
    local a,b=min(w,480),min(h,240)
    opt.src={x=(w-a)//2,y=(h-b)//2,w=a,h=b};w,h=a,b
  elseif S.fit==2 then w,h=480,240
  else local f=min(480/w,240/h);w,h=max(1,round(w*f)),max(1,round(h*f)) end
  opt.w=w;opt.h=h
  g:image(image,(480-w)//2,y+(240-h)//2,opt)
end
local function statusRow(g,y,mode,pct)
  local caption=tr('locked')
  if pct and mode==2 then caption=caption..' · '..pct..'%' end
  txt(g,240,y,caption,1,mode==1 and 204 or 430,true)
  if pct and mode==1 then
    txt(g,413,y,pct..'%',1,68,true,'right')
    box(g,423,y-8,33,16,false,15,3,2)
    box(g,458,y-3,3,6,true,15,1)
    if pct>0 then box(g,427,y-4,max(1,round(25*pct/100)),8,true) end
  end
end
local function details(g,w,iso)
  if not S.updated and not S.solar then return end
  local stampText='—'
  if S.updated and cache then
    local hm,dt,previous=date(cache.at)
    stampText=previous==iso and (hm:sub(1,2)..':'..hm:sub(3)) or dt:sub(1,5):gsub('/','.')
  end
  -- Keep full HH:MM and DD.MM strings. Real device digits can exceed the old 53px limit.
  local widest=S.updated and width(stampText,1) or 0
  if S.solar then widest=max(widest,width(w.rise or '—',1),width(w.set or '—',1)) end
  local right=max(454,min(462,398+widest))
  local function value(y,text)
    g:text(right,y,text,{font=font(1),align='right',valign='middle',color=15,bold=false})
  end
  local bottom=340
  local pen={color=15,line_width=2}
  local function line(pts)
    for i=1,#pts,2 do pts[i]=pts[i]-12 end
    g:polyline(pts,pen)
  end
  local function sun(y,up,time)
    value(y,time or '—')
    line({386,y+6,406,y+6})
    line({390,y+6,391,y+3,393,y+1,396,y,399,y+1,401,y+3,402,y+6})
    line({389,y-1,387,y-3});line({403,y-1,405,y-3})
    line({396,y-10,396,y-3})
    line(up and {393,y-7,396,y-10,399,y-7} or {393,y-6,396,y-3,399,y-6})
  end
  if S.updated then
    value(bottom,stampText)
    line({402,337,400,334,397,333,394,333,391,335,390,338,390,341,392,344,395,345,398,345,401,344,402,342})
    line({397,337,402,337,402,332})
    bottom=bottom-22
  end
  if S.solar then
    sun(bottom-22,true,w.rise);sun(bottom,false,w.set)
  end
end
local function face(g)
  g:clear(0)
  local t=epoch()
  local hm,dt,iso,h=date(t)
  local w=forecast(t,iso,h)
  statusRow(g,38,S.battery,battery())
  digits(g,hm:sub(1,2),131,103,1,1,57)
  digits(g,hm:sub(3),289,103,1,1,57)
  disk(g,240,124,6);disk(g,240,160,6)
  -- 1970-01-01 was Thursday. Count local days from Monday.
  local day=(floor(t+offset())//86400+3)%7+1
  dt=dt:gsub('/','.')..' '..tr('day'..day)
  local title=label()..', '..dt
  local size=width(title,2)>414 and 1 or 2
  title=fit(label(),size,410-width(', '..dt,size))..', '..dt
  local px=240-width(title,size)//2-14
  disk(g,px,242,8)
  g:polygon({px-7,245,px,255,px+7,245},{fill=true,color=15})
  disk(g,px,242,3,nil,0)
  txt(g,253,244,title,size,418,true)
  w=w or {rows={}}
  weather(g,w,h)
  details(g,w,iso)
  pcall(art,g,560)
end

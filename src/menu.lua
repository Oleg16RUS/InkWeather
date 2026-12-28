local page,focus,buttons,results,files,part,lastMinute,lastKey,lastMS
local perPage=8
local cityPages=(#cities+perPage-1)//perPage
local startX,startY,previewParent
local logPages=1
local function listPage() return page=='cities' or page=='files' end
local function pageCount()
  if page=='files' then return (#files+perPage-1)//perPage end
  if page=='journal' then return logPages end
  return cityPages
end
local function indicators(g)
  local count=pageCount()
  if count<=1 then return end
  local step=min(28,548//(count-1))
  local r=max(2,min(7,(step-3)//2))
  for i=1,count do
    local cy=404+(2*i-count-1)*step//2
    if part==i then disk(g,444,cy,r) else disk(g,444,cy,r,r<5 and 1 or 2) end
  end
end
local function chosenIndex()
  local key=cityID(S.city)
  for i,c in ipairs(cities) do if cityID(c)==key then return i end end
end
local function go(dest)
  if dest=='preview' then previewParent=page end
  if dest=='cities' then
    if page~='results' then part=((chosenIndex() or 1)-1)//perPage+1 end
  elseif dest~='results' then part=1 end
  startX=nil;startY=nil
  page=dest;focus=0;buttons={};notice=nil;redraw()
end
local function flipPage(dir)
  local target=part+dir
  if target<1 or target>pageCount() then return end
  part=target;focus=0;buttons={};redraw()
end
local function back()
  if page=='main' then C:quit()
  elseif page=='preview' then go(previewParent or 'main')
  elseif page=='results' then go('cities')
  elseif page=='files' or page=='fit' then go('art')
  else go('main') end
end
local function button(g,x,y,w,h,fn)
  buttons[#buttons+1]={x=x,y=y,w=w,h=h,fn=fn}
  if focus==#buttons then box(g,x+1,y+1,w-2,h-2,false,15,9,3) end
end
local function action(g,x,y,w,s,fn)
  box(g,x,y,w,56,false,15,11,2)
  txt(g,x+w//2,y+28,s,1,w-8,true,'center',15)
  button(g,x-5,y-5,w+10,66,fn)
end
local function rule(g,y,right) g:line(20,y,right or 460,y,{color=15,line_width=1}) end
local function heading(g,s,detail)
  txt(g,22,38,s,3,436,true,'left')
  if detail then txt(g,22,80,detail,1,438,false,'left') end
  rule(g,detail and 108 or 74)
end
local function row(g,y,h,s,v,fn,selected)
  if selected~=nil then
    disk(g,42,y+h//2,11,2)
    if selected then disk(g,42,y+h//2,6) end
  else
    local mid=y+h//2
    g:polyline({439,mid-7,446,mid,439,mid+7},{line_width=3,color=15})
  end
  local x=selected~=nil and 71 or 26
  -- Keep the page markers outside row hitboxes and focus outlines.
  local besideDots=(page=='cities' and (y==330 or y==404)) or (page=='files' and pageCount()>1)
  local wid=besideDots and 351 or (selected~=nil and 383 or 397)
  txt(g,x,y+h//2-(v and (h==61 and 10 or 13) or 0),s,2,wid,true,'left')
  if v then txt(g,x,y+h//2+(h==61 and 14 or 15),v,1,wid,false,'left') end
  rule(g,y+h,besideDots and (page=='files' or y+h==404) and 422 or nil)
  button(g,14,y,besideDots and 408 or 452,h,fn)
end
local function span(m)
  if m==0 then return tr('manual') end
  if m<60 then return m..tr('minutes') end
  return (m//60)..tr('hours')
end
local function picture() return S.file=='' and tr('noImage') or S.file end
local function mode(i)
  return tr('mode'..i)
end
local function isDefault()
  local ok,yes=pcall(function() return C.lockscreen:is_default() end)
  return ok and yes==true
end
local function setLock()
  local ok,r,why=pcall(function()
    if isDefault() then return C.lockscreen:clear_default() end
    return C.lockscreen:set_default()
  end)
  if not ok or r==false or why then notice=tr('lockError') end
  redraw()
  pcall(function() C:after(1200,function() if active then redraw() end end) end)
end
local function choose(c)
  if cityID(S.city)==cityID(c) and cache then go('main');return end
  if cityID(S.city)~=cityID(c) then cache=nil;lastTry=nil end
  S.city=c;go('main')
  pending=nil
  if save() and S.period~=0 then
    if busy then pending=function() if S.period~=0 then refresh(true) end end
    else refresh(true) end
  end
end
local function search()
  local ctx=C
  local ok,r,why=pcall(function()
    return C.input:text({title=tr('cityName'),text=''},function(_,s)
      if not active or ctx~=C or type(s)~='string' then return end
      local q=s:match('^%s*(.-)%s*$')
      if (utf8.len(q) or 0)<2 or utf8.len(q)>64 or #q>128 then notice=tr('length');redraw();return end
      local enc=q:gsub('[^%w_.%-]',function(v) return fmt('%%%02X',v:byte()) end)
      notice=nil
      local function lookup()
        if page~='cities' then return end
        ask('https://geocoding-api.open-meteo.com/v1/search?count=7&format=json&language='..S.lang..'&name='..enc,function(d)
        if page~='cities' or not d then return end
        results={}
        for _,v in ipairs(d.results or {}) do
          local c=city(v.name,v.name,v.latitude,v.longitude)
          if validCity(c) then
            local region=type(v.admin1)=='string' and (v.admin1..' · ') or ''
            c.detail=region..(v.country_code or '')..fmt('   %.3f, %.3f',c.lat,c.lon)
            results[#results+1]=c
          end
        end
        if #results>0 then go('results') else notice=tr('noCity') end
      end)
      end
      if busy then pending=lookup else lookup() end
    end)
  end)
  if not ok or r==false or why then notice=tr('keyboard');redraw() end
end
local function gallery()
  files={''}
  local ok,list=pcall(function() return C.storage:list() end)
  if ok and type(list)=='table' then
    for _,v in ipairs(list) do
      local n=type(v)=='table' and v.name or v
      if nameOK(n) then files[#files+1]=n end
    end
  end
  table.sort(files)
  go('files')
  part=((find(files,S.file) or 1)-1)//perPage+1
end
local function info()
  if busy then return tr('loading') end
  if notice then
    if cache then
      local hm=date(cache.at)
      return notice..' · '..hm:sub(1,2)..':'..hm:sub(3)
    end
    return notice
  end
  if not cache then return tr('noData') end
  local hm,dt=date(cache.at)
  return tr('updated')..hm:sub(1,2)..':'..hm:sub(3)..' · '..dt:gsub('/','.')
end
-- pages included here
local function menu(g)
  local function dest(s) return function() go(s) end end
  if page=='preview' then face(g);return end
  g:clear(0)
  if page=='main' then
    icon(g,2,1,23,21,true)
    txt(g,90,44,'Ink Weather',3,232,true,'left')
    rule(g,89)
    row(g,89,61,tr('city'),label(),dest('cities'))
    row(g,150,61,tr('clock'),S.lang=='ru' and S.step==1 and 'Каждую минуту' or span(S.step),dest('step'))
    row(g,211,61,tr('weather'),'Open-Meteo · '..span(S.period),dest('period'))
    row(g,272,61,tr('offline'),S.days==1 and tr('today') or fmt(tr('incl'),tr('days'..S.days)),dest('offline'))
    row(g,333,61,tr('extra'),extraText(),dest('extras'))
    row(g,394,61,tr('picture'),S.file=='' and picture() or picture()..' · '..mode(S.fit),dest('art'))
    row(g,455,61,tr('screen'),isDefault() and tr('disable') or tr('enable'),setLock)
    row(g,516,61,tr('language'),tr('native'),dest('languages'))
    row(g,577,61,tr('journal'),info(),dest('journal'))
    txt(g,240,663,'Open-Meteo · GeoNames · CC BY 4.0',1,456)
    txt(g,240,690,'open-meteo.com   /   v1.1.1',1,450)
    action(g,11,722,146,tr('exit'),back)
    action(g,167,722,146,tr('preview'),dest('preview'))
    action(g,323,722,146,tr('refresh'),function() refresh(true);redraw() end)
    return
  elseif page=='extras' then extras(g)
  elseif page=='offline' then offline(g)
  elseif page=='journal' then journal(g)
  elseif page=='languages' then
    heading(g,tr('language'))
    for i,code in ipairs(langs) do
      row(g,74+(i-1)*78,78,words.native[i],nil,function()
        S.lang=code;go('main');save()
      end,code==S.lang)
    end
  elseif page=='cities' then
    txt(g,22,38,tr('city'),3,340,true,'left')
    txt(g,458,38,part..' / '..cityPages,1,92,false,'right')
    txt(g,22,80,notice or (busy and tr('loading')) or tr('selected')..label(),1,438,false,'left')
    rule(g,108)
    local first=(part-1)*perPage
    for i=1,perPage do
      local c=cities[first+i]
      if not c then break end
      row(g,108+(i-1)*74,74,label(c),'UTC+'..(c.offset//3600),
          function() choose(c) end,cityID(S.city)==cityID(c))
    end
    indicators(g)
    action(g,220,722,238,tr('find'),search)
  elseif page=='results' then
    heading(g,tr('results'),notice or (busy and tr('loading')) or tr('selected')..label())
    for i,c in ipairs(results) do
      row(g,108+(i-1)*83,83,label(c),c.detail,function() choose(c) end,cityID(S.city)==cityID(c))
    end
  elseif page=='period' or page=='step' then
    local met=page=='period'
    heading(g,met and tr('weather') or tr('clock'),
      met and tr('wifi') or tr('timezone'))
    for i,n in ipairs(met and periods or steps) do
      row(g,108+82*(i-1),82,span(n),nil,function()
        if met then S.period=n
        else S.step=n end
        go('main');if save() then refresh(false) end
      end,n==(met and S.period or S.step))
    end
    if not met then
      txt(g,22,575,tr('next1') ,1,444,false,'left')
      txt(g,22,605,tr('next2'),1,444,false,'left')
    end
  elseif page=='art' then
    heading(g,tr('picture'),'480 × 240 px   ·   JPEG / PNG')
    art(g,118)
    if S.file=='' then txt(g,240,235,tr('noImage'),2,420) end
    rule(g,368)
    row(g,368,84,tr('chooseFile'),picture(),gallery)
    row(g,452,84,tr('layout'),mode(S.fit),dest('fit'))
    txt(g,22,574,'XTApps/inkweather/files/',2,440,true,'left')
    txt(g,22,613,tr('filenames'),1,440,false,'left')
    txt(g,22,647,tr('limits'),1,440,false,'left')
    if imageError then txt(g,240,685,tr('fileError'),1,450,true) end
  elseif page=='fit' then
    heading(g,tr('layout'),'480 × 240 px')
    for i=1,3 do
      row(g,108+96*(i-1),96,mode(i),tr('note'..i),function() S.fit=i;go('art');save() end,S.fit==i)
    end
    art(g,420)
  elseif page=='files' then
    txt(g,22,38,tr('files'),3,340,true,'left')
    txt(g,458,38,part..' / '..pageCount(),1,92,false,'right')
    txt(g,22,80,'XTApps/inkweather/files/',1,438,false,'left')
    rule(g,108)
    for i=1,perPage do
      local n=files[(part-1)*perPage+i];if not n then break end
      row(g,108+(i-1)*74,74,n=='' and tr('noImage') or n,nil,function()
        S.file=n;release();go('art');save()
      end,n==S.file)
    end
    indicators(g)
  end
  action(g,22,722,174,tr('back'),back)
end
function on_load(c)
  init(c)
  lastKey=nil;lastMS=nil;lastMinute=epoch()//60
  go('main')
  pcall(function() C:set_tick(5000) end)
  refresh(false)
end
function on_resume(c)
  if not active then on_load(c);return end
  if not busy then init(c);release();refresh(false) end
  redraw()
end
function on_tick(c)
  if not active then return end
  local m=epoch()//60
  if lastMinute~=m then
    lastMinute=m
    refresh(false)
    if page=='preview' or page=='offline' then redraw() end
  end
end
function on_draw(c,g)
  buttons={}
  if not active then return end
  local ok,err=pcall(menu,g)
  if not ok then
    buttons={};g:clear(0)
    txt(g,240,360,tr('displayError'),2,450,true)
    txt(g,240,410,tostring(err),1,450)
    action(g,20,700,440,tr('back'),function() go('main') end)
  end
end
function on_input(c,e)
  if not active then return true end
  if e.type=='key' then
    local k=e.key or e.name
    local phase=e.phase or e.action or e.state
    if phase=='up' or phase=='release' or phase=='released' or e.pressed==false then return true end
    local now=e.time_ms or c.clock:millis()
    if k==lastKey and now>=lastMS and now-lastMS<230 then return true end
    lastKey=k;lastMS=now
    if k=='back' or page=='preview' then back()
    elseif page=='journal' and (k=='left' or k=='right' or k=='up' or k=='down') then
      flipPage((k=='up' or k=='left') and -1 or 1)
    elseif page=='journal' and (k=='ok' or k=='confirm') then back()
    elseif listPage() and (k=='ok' or k=='confirm') then
      if focus==0 then
        local index
        if page=='files' then index=find(files,S.file) else index=chosenIndex() end
        local selected=(index or 0)-(part-1)*perPage
        focus=(selected>=1 and selected<=perPage) and selected or 1
        redraw()
      elseif buttons[focus] then buttons[focus].fn() end
    elseif listPage() and (k=='left' or k=='right' or k=='up' or k=='down') then
      local dir=(k=='up' or k=='left') and -1 or 1
      if focus==0 or k=='left' or k=='right' then flipPage(dir)
      elseif #buttons>0 then focus=(focus-1+dir)%#buttons+1;redraw() end
    elseif k=='ok' and buttons[focus] then buttons[focus].fn()
    elseif #buttons>0 then
      local dir=(k=='up' or k=='left') and -1 or 1
      focus=focus==0 and 1 or ((focus-1+dir)%#buttons+1);redraw()
    end
  elseif e.type=='pointer' or e.type=='touch' then
    if e.phase=='down' then startX=e.x;startY=e.y;return true end
    if e.phase=='cancel' then startX=nil;startY=nil;return true end
    if e.phase and e.phase~='up' then return true end
    local dx=startX and e.x and e.x-startX or 0
    local dy=startY and e.y and e.y-startY or 0
    startX=nil;startY=nil
    if listPage() or page=='journal' then
      if e.gesture=='swipe_up' then flipPage(1);return true end
      if e.gesture=='swipe_down' then flipPage(-1);return true end
      if not e.gesture or e.gesture=='tap' then
        if math.abs(dy)>=48 and math.abs(dy)>math.abs(dx) then
          flipPage(dy<0 and 1 or -1);return true
        end
        if math.abs(dx)>=35 or math.abs(dy)>=35 then return true end
      end
    end
    focus=0
    if e.gesture=='swipe_right' then back()
    elseif e.gesture==nil or e.gesture=='tap' then
      if page=='preview' then back()
      elseif e.x and e.y then
        for _,b in ipairs(buttons) do
          if e.x>=b.x and e.y>=b.y and e.x<b.x+b.w and e.y<b.y+b.h then b.fn();break end
        end
      end
    end
  end
  return true
end
function on_leave() active=false;busy=nil;buttons={};release() end

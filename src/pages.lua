local function extraText()
  local s={}
  if S.battery~=3 then s[#s+1]=S.battery==1 and tr('bRight') or tr('bCenter') end
  if S.solar then s[#s+1]=tr('sShort') end
  if S.updated then s[#s+1]=tr('uShort') end
  return #s==0 and tr('nothing') or table.concat(s,' · ')
end
local function toggle(g,y,key,title,top,height)
  local on=S[key]
  txt(g,26,y,title,2,364,true,'left')
  box(g,400,y-14,54,28,on,15,14,2)
  disk(g,on and 440 or 414,y,10,nil,on and 0 or 15)
  button(g,14,top,452,height,function() S[key]=not S[key];save();redraw() end)
end
local function extras(g)
  txt(g,22,40,tr('extra'),3,436,true,'left')
  txt(g,22,99,tr('charge'),2,436,true,'left');rule(g,126)
  local pct=battery() or 72
  for i,s in ipairs({tr('rightCharge'),tr('centerCharge'),tr('hideCharge')}) do
    local y=126+(i-1)*102
    disk(g,42,y+30,11,2)
    if S.battery==i then disk(g,42,y+30,6) end
    txt(g,69,y+30,s,2,385,true,'left')
    statusRow(g,y+70,i,pct);rule(g,y+102)
    button(g,14,y,452,102,function() S.battery=i;save();redraw() end)
  end
  toggle(g,479,'solar',tr('solar'),432,94);rule(g,526)
  toggle(g,574,'updated',tr('lastUpdate'),526,96);rule(g,622)
  txt(g,22,654,notice or tr('autoSave'),1,436,false,'left')
  action(g,220,722,238,tr('preview'),function() go('preview') end)
end
local months={'января','февраля','марта','апреля','мая','июня','июля','августа','сентября','октября','ноября','декабря'}
local function shortDate(d,m)
  if S.lang=='ru' then return d..' '..months[m] end
  if S.lang=='zh' then return m..'月'..d..'日' end
  return fmt('%02d.%02d',d,m)
end
local function interval(n,t)
  local _,m,d=civil(t,offset())
  local _,em,ed=civil(t+(n-1)*86400,offset())
  if n==1 then return tr('today')..', '..shortDate(d,m) end
  if m==em and S.lang=='ru' then return d..'–'..shortDate(ed,em) end
  return shortDate(d,m)..' – '..shortDate(ed,em)
end
local function offline(g)
  heading(g,tr('offline'),tr('rangeQ'))
  local t=epoch()
  for i,n in ipairs({1,3,5,7}) do
    row(g,108+78*(i-1),78,tr('days'..n),interval(n,t),function()
      S.days=n;save();redraw()
    end,S.days==n)
  end
  toggle(g,452,'eco',tr('eco'),420,138)
  local limit=pauses[S.days][5]//60
  local spanText=S.lang=='ru' and limit..(limit==1 and ' часа' or ' часов') or span(limit*60)
  txt(g,26,495,S.eco and tr('firstRetry') or tr('disabledEco'),1,434,false,'left')
  txt(g,26,523,S.eco and fmt(tr('grow'),spanText) or tr('constantRetry'),1,434,false,'left')
  rule(g,558)
  txt(g,26,600,tr('savedForecast'),2,434,true,'left')
  if cache then
    local a=cache.d.hourly.time
    local tail=a[#a]
    if type(tail)=='string' then
      local m,d,hm=tail:match('^%d+%-(%d%d)%-(%d%d)T(%d%d:%d%d)')
      if m then
        local v=' · '..tr('untilTime')..shortDate(tonumber(d),tonumber(m))..', '..hm
        txt(g,26,633,fit(label(),1,430-width(v,1))..v,1,434,false,'left')
      end
    end
  end
  txt(g,26,660,info(),1,434,false,'left')
end
local function journal(g)
  local items=history()
  logPages=max(1,(#items+5)//6)
  part=min(part,logPages)
  txt(g,22,38,tr('journal'),3,340,true,'left')
  txt(g,458,38,part..' / '..logPages,1,92,false,'right')
  local tz=zone(offset()):gsub('^([+-])0','%1'):gsub(':00$','')
  local suffix=' · UTC'..tz
  txt(g,22,80,fit(label(),1,290-width(suffix,1))..suffix,1,294,false,'left')
  local count=tr('count')..' '..#items
  if S.lang=='ru' then
    local n=#items
    local ending=n>=11 and n<=14 and 'записей' or n%10==1 and 'запись' or
      n%10>=2 and n%10<=4 and 'записи' or 'записей'
    count=n..' '..ending
  end
  txt(g,458,80,count,1,140,false,'right')
  rule(g,108)
  local resultsByCode={OK=tr('logOK'),NET_UNAVAILABLE=tr('logNET'),TIMEOUT=tr('logTIME'),DNS_ERROR=tr('logDNS'),
    TLS_ERROR=tr('logTLS'),HTTP_429=tr('logLIMIT'),HTTP_5XX=tr('logSERVER'),INVALID_JSON=tr('logJSON'),
    INVALID_DATA=tr('logDATA'),CACHE_WRITE_ERROR=tr('logSAVE'),INTERRUPTED=tr('logSTOP')}
  if #items==0 then txt(g,240,385,tr('noHistory'),2,420) end
  for i=1,6 do
    local e=items[(part-1)*6+i]
    if not e then break end
    local y=157+(i-1)*98
    local yy,m,d,h,mi=civil(e.started.unix,e.offset)
    txt(g,26,y-14,fmt('%02d:%02d',h,mi),2,115,true,'left')
    txt(g,26,y+15,fmt('%02d.%02d.%04d',d,m,yy),1,115,false,'left')
    local state=e.state=='pending' and tr('loading') or resultsByCode[e.code] or tr('logUNKNOWN')
    if e.code=='OK' then
      disk(g,158,y,14,2)
      g:polyline({151,y,156,y+5,165,y-6},{color=15,line_width=3})
    elseif e.state=='pending' then disk(g,158,y,14,2)
    else
      disk(g,158,y,14);box(g,157,y-8,3,10,true,0);disk(g,158,y+6,2,nil,0)
    end
    local what=e.kind=='manual' and tr('byHand') or e.kind=='retry' and tr('retry') or tr('scheduled')
    if e.id~=cityID(S.city) and type(e.city)=='string' then what=what..' · '..e.city end
    txt(g,188,y-14,state,width(state,2)>218 and 1 or 2,239,true,'left')
    txt(g,188,y+15,what,1,238,false,'left')
    rule(g,y+49,logPages>1 and 423 or nil)
  end
  if logPages>1 then
    for i=1,logPages do
      local y=402+(2*i-logPages-1)*14
      if part==i then disk(g,444,y,7) else disk(g,444,y,7,2) end
    end
  end
end

local function battery()
  local ok,p=pcall(function() return C.device:battery().percent end)
  if ok and num(p,0,100) then return round(p) end
end
local function millis()
  local ok,n=pcall(function() return C.clock:millis() end)
  if ok and type(n)=='number' then return n end
end
local pauses={[1]={15,30,60,60,60},[3]={15,30,60,120,180},[5]={15,30,60,180,360},[7]={15,30,60,180,360}}
local function waitSeconds(n)
  return 60*(S.eco and pauses[S.days][min(5,max(1,n))] or 15)
end
local function zone(off)
  local v=math.abs(off)
  return (off<0 and '-' or '+')..fmt('%02d:%02d',v//3600,v//60%60)
end
local function stamp(t,off)
  if not t then return end
  local y,m,d,h,mi=civil(t,off)
  return {unix=t,iso=fmt('%04d-%02d-%02dT%02d:%02d:%02d',y,m,d,h,mi,t%60)..zone(off)}
end
local function history()
  local list={}
  for _,v in ipairs(read('history.json')) do
    if type(v)=='table' and type(v.started)=='table' and num(v.started.unix,1,1e11)
      and num(v.offset,-43200,50400) and type(v.id)=='string' then
      list[#list+1]=v
      if #list==30 then break end
    end
  end
  return list
end
-- Explicit JSON nulls survive codecs which return nil on decoding null.
local nullFields={'planned','finished','delaySec','durationMs','lastSuccess','next','battery',
  'http','bytes','error','parsed','cacheSaved','timezone','code'}
local function record(entry)
  return pcall(function()
    local rows=history()
    for i,r in ipairs(rows) do
      if r.id==entry.id and r.started.unix==entry.started.unix and r.source==entry.source and r.state=='pending' then
        table.remove(rows,i);break
      end
    end
    local copy={}
    for key,v in pairs(entry) do copy[key]=v end
    table.insert(rows,1,copy)
    rows[31]=nil
    for _,r in ipairs(rows) do
      for _,k in ipairs(nullFields) do
        if r[k]==nil then r[k]='__IW_NULL__' end
      end
    end
    local encoded=C.json:encode(rows):gsub(':%s*"__IW_NULL__"',':null')
    return C.storage:write('history.json',encoded)
  end)
end
local function mark(e)
  lastTry={id=e.id,at=e.started.unix,n=e.number,pending=e.state=='pending'}
  write('attempt.json',lastTry)
end
-- A network wake can coincide with a clock refresh without changing the saved clock setting.
local function setWake()
  if not LOCK or not C.lock then return end
  local m=S.step
  if S.period>0 then
    m=min(m,S.period)
    if lastTry then m=min(m,15) end
    -- Device wakes are on its own local boundaries. Allow for fractional-hour zones.
    local diff=(offset()//60-(tonumber(clock().offset_minutes) or 0))%m
    if diff~=0 then m=min(m,15) end
  end
  pcall(function() C.lock:set_interval(m*60) end)
end
local function finishAttempt(e,code,started)
  local t=epoch()
  local endMS=millis()
  e.code=code;e.state=code=='OK' and 'success' or 'failed'
  if code~='INTERRUPTED' then
    e.finished=stamp(t,e.offset)
    e.durationMs=started and endMS and endMS>=started and endMS-started or max(0,t-e.started.unix)*1000
  end
  if code=='OK' then
    e.lastSuccess=stamp(cache.at,e.offset)
    if S.period>0 then e.next=stamp(boundary(t,e.offset)+S.period*60,e.offset) end
    lastTry=nil
    write('attempt.json',{n=0})
  elseif cityID(S.city)==e.id then
    if S.period>0 then e.next=stamp(e.started.unix+waitSeconds(e.number),e.offset) end
    mark(e)
  else
    lastTry=nil
    write('attempt.json',{n=0})
  end
  record(e);setWake()
end
restoreAttempt=function()
  local a=read('attempt.json')
  if not num(a.at,1,epoch()) or not num(a.n,1,10000000) then return end
  if a.pending then
    local row=history()[1]
    if row and row.state=='pending' and row.started.unix==a.at and row.id==a.id then
      if cache and cache.at>=a.at and cache.id==a.id and cache.started==a.at then
        row.cacheSaved=true;row.parsed=true;finishAttempt(row,'OK')
      else finishAttempt(row,'INTERRUPTED') end
      return
    end
  end
  if a.id==cityID(S.city) and (not cache or cache.at<=a.at) then lastTry=a end
end
local function resultCode(r,d)
  local s=tonumber(r.status)
  if s==429 then return 'HTTP_429' end
  if s and s>=500 and s<=599 then return 'HTTP_5XX' end
  local err=tostring(r.err or ''):lower()
  if err:find('timeout') or err:find('timed out') then return 'TIMEOUT' end
  if err:find('dns') or err:find('resolve host') or err:find('getaddrinfo') then return 'DNS_ERROR' end
  if err:find('tls') or err:find('ssl') or err:find('certificate') then return 'TLS_ERROR' end
  if err:find('no_network') or err:find('network unavailable') then return 'NET_UNAVAILABLE' end
  if s~=200 or r.ok==false or r.err then return 'UNKNOWN' end
  if not d then return 'INVALID_JSON' end
  return 'OK'
end
local function completeData(d,days)
  if not valid(d) or #d.daily.time<days or #d.hourly.time<days*24-1 then return false end
  for i=1,days do
    if type(d.daily.time[i])~='string' or not num(d.daily.temperature_2m_max[i],-100,100)
       or not num(d.daily.temperature_2m_min[i],-100,100) then return false end
  end
  local h=d.hourly
  for i=1,#h.time do
    if type(h.time[i])~='string' or not h.time[i]:match('^%d%d%d%d%-%d%d%-%d%dT%d%d:00$')
      or not num(h.temperature_2m[i],-100,100) or not num(h.weather_code[i],0,99)
      or not num(h.is_day[i],0,1) or not num(h.wind_speed_10m[i],0,200)
      or not num(h.wind_direction_10m[i],0,360) then return false end
  end
  return true
end
local function refresh(force)
  if busy or not active or (not force and S.period==0) then return end
  local t=epoch()
  if t<1577836800 or clock().valid==false then notice=tr('checkTime');return end
  local off=offset()
  local key=cityID(S.city)
  if lastTry and (lastTry.id~=key or lastTry.at>t) then lastTry=nil end
  local plan,kind=boundary(t,off),'scheduled'
  if force then plan=nil;kind='manual'
  elseif lastTry then
    plan=lastTry.at+waitSeconds(lastTry.n);kind='retry'
    if t<plan then return end
  elseif cache and cache.at<=t and cache.at>=plan then return end
  local allowed=not not (C.net and not (LOCK and C.lock and C.lock.net==false))
  local e={version='1.1.1',city=label(),id=key,offset=off,timezone=cache and cache.d.timezone,
    periodMin=S.period,clockMin=S.step,days=S.days,eco=S.eco,battery=battery(),planned=stamp(plan,off),
    started=stamp(t,off),delaySec=plan and t-plan,lastSuccess=cache and stamp(cache.at,off),
    source=LOCK and 'lock' or 'app',kind=kind,number=(lastTry and lastTry.n or 0)+1,
    netAllowed=allowed,host='api.open-meteo.com',state='pending'}
  local start=millis()
  notice=nil
  mark(e);record(e)
  if not allowed then
    notice=tr('network');finishAttempt(e,'NET_UNAVAILABLE',start);redraw();return
  end
  local url=fmt('https://api.open-meteo.com/v1/forecast?latitude=%.4f&longitude=%.4f',S.city.lat,S.city.lon)
    ..'&timezone=auto&wind_speed_unit=ms&forecast_days='..S.days..'&current='..fields..'&hourly='..fields
    ..'&daily=temperature_2m_max,temperature_2m_min,sunrise,sunset'
  ask(url,function(d,r)
    e.http=tonumber(r.status)
    if r.err then
      local msg=tostring(r.err)
      e.error=msg:sub(1,(utf8.offset(msg,121) or (#msg+1))-1)
    end
    if num(r.bytes,0,1e9) then e.bytes=r.bytes elseif type(r.body)=='string' then e.bytes=#r.body end
    local code=resultCode(r,d)
    if e.http==200 and e.bytes and not r.err and r.ok~=false then e.parsed=d~=nil end
    if key~=cityID(S.city) then code='INTERRUPTED'
    elseif code=='OK' and not completeData(d,e.days) then code='INVALID_DATA';notice=tr('noForecast')
    elseif code=='OK' then
      local received=epoch()
      e.offset=d.utc_offset_seconds;e.timezone=d.timezone
      e.started=stamp(t,e.offset);e.planned=stamp(plan,e.offset)
      local newCache={d=d,at=received,id=key,started=t,slot=boundary(received,e.offset)}
      e.cacheSaved=write('forecast.json',newCache)
      if e.cacheSaved then cache=newCache
      else
        if cache then write('forecast.json',cache) end
        notice=tr('notSaved');code='CACHE_WRITE_ERROR'
      end
    end
    finishAttempt(e,code,start)
  end,true)
end

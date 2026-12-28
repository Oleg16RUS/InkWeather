local C,S,cache,busy,notice,active,lastTry
local floor,min,max,fmt=math.floor,math.min,math.max,string.format
local function round(x) return floor(x+.5) end
local langIndex={}
for i,code in ipairs(langs) do langIndex[code]=i end
local function tr(key) return words[key][langIndex[S.lang] or 1] end
local function city(ru,en,lat,lon,off)
  return {ru=ru,en=en,lat=lat,lon=lon,offset=off and off*3600}
end
local cities={
  city('Москва','Moscow',55.753,37.620,3),
  city('Санкт-Петербург','Saint Petersburg',59.939,30.315,3),
  city('Казань','Kazan',55.796,49.106,3),
  city('Нижний Новгород','Nizhny Novgorod',56.326,44.006,3),
  city('Калининград','Kaliningrad',54.710,20.511,2),
  city('Ростов-на-Дону','Rostov-on-Don',47.222,39.719,3),
  city('Краснодар','Krasnodar',45.035,38.975,3),
  city('Сочи','Sochi',43.599,39.726,3),
  city('Мурманск','Murmansk',68.969,33.075,3),
  city('Самара','Samara',53.195,50.101,4),
  city('Екатеринбург','Yekaterinburg',56.839,60.606,5),
  city('Новосибирск','Novosibirsk',55.030,82.920,7),
  city('Красноярск','Krasnoyarsk',56.010,92.853,7),
  city('Иркутск','Irkutsk',52.287,104.281,8),
  city('Владивосток','Vladivostok',43.116,131.882,10),
  city('Хабаровск','Khabarovsk',48.482,135.084,10)
}
local periods={15,30,60,180,360,720,0}
local steps={1,5,15,30,60}
local function one(x,a,b) for _,v in ipairs(a) do if v==x then return v end end return b end
local function num(x,a,b) return type(x)=='number' and x>=a and x<=b end
local function nameOK(n)
  return type(n)=='string' and #n<=64 and n:match('^[a-z0-9_%-][a-z0-9._%-]*$')
    and (n:match('%.jpg$') or n:match('%.jpeg$') or n:match('%.png$'))
end
local function cityID(c) return fmt('%.4f,%.4f',c.lat,c.lon) end
local presetNames={}
for i,c in ipairs(cities) do presetNames[cityID(c)]='c'..i end
local function label(c)
  c=c or S.city
  local key=presetNames[cityID(c)]
  return key and tr(key) or (S.lang=='ru' and c.ru or c.en)
end
local function clock() return C.clock:now() end
local function epoch() return floor(tonumber(clock().epoch_sec) or 0) end
local function read(name)
  local ok,data=pcall(function() return C.json:decode((C.storage:read(name))) end)
  if ok and type(data)=='table' then return data end
  return {}
end
local function write(name,data)
  local ok,v=pcall(function()
    local s=C.json:encode(data)
    return type(s)=='string' and C.storage:write(name,s)~=false and C.storage:read(name)==s
  end)
  return ok and v
end
local function redraw() if active and not LOCK then C:invalidate() end end
local function save()
  if not write('settings.json',S) then notice=tr('saveError') return false end
  return true
end
local function validCity(c)
  return type(c)=='table' and type(c.ru)=='string' and type(c.en)=='string' and #c.ru>0 and #c.en>0
   and num(c.lat,-90,90) and num(c.lon,-180,180)
end
local pending,restoreAttempt,valid
local function init(ctx)
  pending=nil
  C=ctx;active=true;busy=nil;notice=nil;lastTry=nil
  S=read('settings.json')
  S.lang=one(S.lang,langs,'ru')
  S.period=one(S.period,periods,60)
  S.step=one(S.step,steps,1)
  S.days=one(S.days,{1,3,5,7},7)
  S.battery=one(S.battery,{1,2,3},1)
  S.solar=S.solar~=false
  S.updated=S.updated~=false
  S.eco=S.eco~=false
  S.fit=one(S.fit,{1,2,3},1)
  if not nameOK(S.file) then S.file='' end
  if not validCity(S.city) then S.city=cities[1] end
  cache=read('forecast.json')
  if cache.id~=cityID(S.city) or not num(cache.at,1,1e11) or not valid(cache.d) then cache=nil end
  restoreAttempt()
end
-- Convert seconds from the Unix epoch to local civil time without os.date.
local function civil(t,off)
  local n=floor(t+off)
  local a=n//86400+719468
  local era=a//146097
  local d=a%146097
  local yy=(d-d//1460+d//36524-d//146096)//365
  local day=d-(365*yy+yy//4-yy//100)
  local mp=(5*day+2)//153
  local m=mp<10 and mp+3 or mp-9
  local y=yy+era*400+(m<=2 and 1 or 0)
  return y,m,day-(153*mp+2)//5+1,n//3600%24,n//60%60
end
local function offset()
  local off=cache and cache.d.utc_offset_seconds or S.city.offset
  return num(off,-43200,50400) and off or (tonumber(clock().offset_minutes) or 0)*60
end
local function date(t)
  local y,m,d,h,mi=civil(t,offset())
  return fmt('%02d%02d',h,mi),fmt('%02d/%02d/%04d',d,m,y),fmt('%04d-%02d-%02d',y,m,d),h
end
local fields='temperature_2m,weather_code,wind_speed_10m,wind_direction_10m,is_day'
valid=function(d)
  if type(d)~='table' or not num(d.utc_offset_seconds,-43200,50400) then return false end
  local h,r,a=d.hourly,d.current,d.daily
  if type(h)~='table' or type(r)~='table' or type(a)~='table' or type(r.time)~='string' then return false end
  if type(h.time)~='table' or #h.time<23 or type(a.time)~='table' or #a.time<1 then return false end
  for k in fields:gmatch('[^,]+') do
    if type(r[k])~='number' or type(h[k])~='table' or #h[k]~=#h.time then return false end
  end
  return type(a.temperature_2m_max)=='table' and type(a.temperature_2m_min)=='table'
    and num(r.temperature_2m,-100,100) and num(r.weather_code,0,99)
    and type(h.time[1])=='string' and type(a.time[1])=='string'
end
local function ask(url,fn,weatherRequest)
  local token={}
  busy=token;redraw()
  local function finish(_,res)
    if not active or busy~=token then return end
    busy=nil
    local ok=pcall(function()
      local d
      if res and res.status==200 and res.ok~=false and not res.err and type(res.body)=='string' then
        local good,value=pcall(function() return C.json:decode(res.body) end)
        if good and type(value)=='table' then d=value end
      end
      if not d then notice=tr('network') end
      fn(d,res or {})
    end)
    if not ok then notice=tr('dataError') end
    if pending then
      local todo=pending;pending=nil;notice=nil;todo();redraw();return
    end
    redraw()
    if LOCK then pcall(function() C.lock:done() end) end
  end
  local good,r,err=pcall(function()
    return C.net:request({url=url,method='GET',timeout_ms=weatherRequest and 30000 or 22000,headers={Accept='application/json'}},finish)
  end)
  if not good or not r then finish(nil,{err=good and err or r}) end
end
-- Most recent local schedule boundary, expressed as a UTC epoch.
local function boundary(t,off)
  if S.period==0 then return nil end
  return t-(t+off)%(S.period*60)
end
local function find(a,v) for i,x in ipairs(a) do if x==v then return i end end end
local function forecast(t,iso,hour)
  if not cache or not valid(cache.d) or t<cache.at-300 then return end
  local d=cache.d
  local h,a,r=d.hourly,d.daily,d.current
  local i=find(h.time,iso..fmt('T%02d:00',hour))
  local j=find(a.time,iso)
  if not i or not j then return end
  local fresh=t-cache.at<3600 and r.time:sub(1,13)==h.time[i]:sub(1,13)
  local function value(k) if fresh then return r[k] end return h[k][i] end
  local function event(arr)
    local v=type(arr)=='table' and arr[j]
    if type(v)=='string' and v:sub(1,10)==iso and v:match('^%d%d%d%d%-%d%d%-%d%dT[012]%d:[0-5]%d$') and tonumber(v:sub(12,13)) and tonumber(v:sub(12,13))<24 then
      return v:sub(12,16)
    end
    return '—'
  end
  local w={rise=event(a.sunrise),set=event(a.sunset),temp=value('temperature_2m'),code=value('weather_code'),day=value('is_day'),
    speed=value('wind_speed_10m'),direction=value('wind_direction_10m'),
    hi=a.temperature_2m_max[j],lo=a.temperature_2m_min[j],rows={}}
  if w.rise=='00:00' and (w.set=='00:00' or w.set=='23:59') then w.rise='—';w.set='—' end
  if not num(w.temp,-100,100) or not num(w.code,0,99) then return end
  w.rows[1]={temp=w.temp,code=w.code,day=w.day}
  for k=1,5 do
    local n=i+2*k
    if type(h.time[n])=='string' and num(h.temperature_2m[n],-100,100) and num(h.weather_code[n],0,99) then
      w.rows[k+1]={hour=h.time[n]:sub(12,13),temp=h.temperature_2m[n],code=h.weather_code[n],day=h.is_day[n]}
    end
  end
  return w
end

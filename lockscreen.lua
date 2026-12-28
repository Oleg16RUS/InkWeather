local langs={"ru","en","de","fr","es","it","pt","zh"}
local words={
saveError={"Ошибка записи настроек","Could not save settings","Speichern fehlgeschlagen","Échec de l’enregistrement","Error al guardar los ajustes","Errore nel salvataggio delle impostazioni","Erro ao salvar configurações","无法保存设置"},
network={"Ошибка сети или ответа","Network or response error","Netzwerk- oder Antwortfehler","Erreur de réseau ou de réponse","Error de red o de respuesta","Errore di rete o di risposta","Erro de rede ou de resposta","网络或响应错误"},
dataError={"Ошибка данных","Data error","Datenfehler","Erreur de données","Error de datos","Errore nei dati","Erro nos dados","数据错误"},
checkTime={"Проверьте часы устройства","Check the device clock","Gerätezeit prüfen","Vérifiez l’heure de l’appareil","Revisa la hora del dispositivo","Controlla l’ora del dispositivo","Verifique a hora do dispositivo","请检查设备时间"},
noForecast={"Нет данных прогноза","Forecast unavailable","Keine Wetterdaten","Prévisions indisponibles","Pronóstico no disponible","Previsioni non disponibili","Previsão indisponível","暂无天气数据"},
notSaved={"Не удалось сохранить прогноз","Forecast not saved","Wetterdaten nicht gespeichert","Prévisions non enregistrées","No se guardó el pronóstico","Previsioni non salvate","Previsão não salva","未能保存天气预报"},
speed={" м/с"," m/s"," m/s"," m/s"," m/s"," m/s"," m/s"," 米/秒"},
temp={"Темп. ","Temp. ","Temp. ","Temp. ","Temp. ","Temp. ","Temp. ","气温 "},
now={"сейчас","now","jetzt","actuel","ahora","ora","agora","现在"},
locked={"Заблокировано","Locked","Gesperrt","Verrouillé","Bloqueado","Bloccato","Bloqueado","已锁定"},
open={"Откройте Ink Weather","Open Ink Weather","Ink Weather öffnen","Ouvrez Ink Weather","Abre Ink Weather","Apri Ink Weather","Abra o Ink Weather","打开 Ink Weather"},
w1={"Ясно","Clear","Klar","Dégagé","Despejado","Sereno","Céu limpo","晴"},
w2={"Малооблачно","Partly cloudy","Wolkig","Peu nuageux","Poco nuboso","Poco nuvoloso","Poucas nuvens","少云"},
w3={"Облачно","Cloudy","Bedeckt","Couvert","Nublado","Nuvoloso","Nublado","阴"},
w4={"Туман","Fog","Nebel","Brouillard","Niebla","Nebbia","Nevoeiro","雾"},
w5={"Морось","Drizzle","Nieselregen","Bruine","Llovizna","Pioviggine","Garoa","毛毛雨"},
w6={"Дождь","Rain","Regen","Pluie","Lluvia","Pioggia","Chuva","雨"},
w7={"Снег","Snow","Schnee","Neige","Nieve","Neve","Neve","雪"},
w8={"Гроза","Storm","Gewitter","Orage","Tormenta","Temporale","Trovoada","雷雨"},
w9={"Гололёд","Freezing rain","Eisregen","Pluie glacée","Lluvia helada","Gelicidio","Chuva gelada","冻雨"},
w10={"Ливень","Showers","Schauer","Averses","Chubascos","Rovesci","Pancadas","阵雨"},
w11={"Град","Hail","Hagel","Grêle","Granizo","Grandine","Granizo","冰雹"},
c1={"Москва","Moscow","Moskau","Moscou","Moscú","Mosca","Moscou","莫斯科"},
c2={"Санкт-Петербург","Saint Petersburg","Sankt Petersburg","Saint-Pétersbourg","San Petersburgo","San Pietroburgo","São Petersburgo","圣彼得堡"},
c3={"Казань","Kazan","Kasan","Kazan","Kazán","Kazan","Kazan","喀山"},
c4={"Нижний Новгород","Nizhny Novgorod","Nischni Nowgorod","Nijni Novgorod","Nizhni Nóvgorod","Nižnij Novgorod","Níjni Novgorod","下诺夫哥罗德"},
c5={"Калининград","Kaliningrad","Kaliningrad","Kaliningrad","Kaliningrado","Kaliningrad","Kaliningrado","加里宁格勒"},
c6={"Ростов-на-Дону","Rostov-on-Don","Rostow am Don","Rostov-sur-le-Don","Rostov del Don","Rostov sul Don","Rostov do Don","顿河畔罗斯托夫"},
c7={"Краснодар","Krasnodar","Krasnodar","Krasnodar","Krasnodar","Krasnodar","Krasnodar","克拉斯诺达尔"},
c8={"Сочи","Sochi","Sotschi","Sotchi","Sochi","Soči","Sochi","索契"},
c9={"Мурманск","Murmansk","Murmansk","Mourmansk","Múrmansk","Murmansk","Murmansk","摩尔曼斯克"},
c10={"Самара","Samara","Samara","Samara","Samara","Samara","Samara","萨马拉"},
c11={"Екатеринбург","Yekaterinburg","Jekaterinburg","Iekaterinbourg","Ekaterimburgo","Ekaterinburg","Ecaterimburgo","叶卡捷琳堡"},
c12={"Новосибирск","Novosibirsk","Nowosibirsk","Novossibirsk","Novosibirsk","Novosibirsk","Novosibirsk","新西伯利亚"},
c13={"Красноярск","Krasnoyarsk","Krasnojarsk","Krasnoïarsk","Krasnoyarsk","Krasnojarsk","Krasnoiarsk","克拉斯诺亚尔斯克"},
c14={"Иркутск","Irkutsk","Irkutsk","Irkoutsk","Irkutsk","Irkutsk","Irkutsk","伊尔库茨克"},
c15={"Владивосток","Vladivostok","Wladiwostok","Vladivostok","Vladivostok","Vladivostok","Vladivostok","符拉迪沃斯托克"},
c16={"Хабаровск","Khabarovsk","Chabarowsk","Khabarovsk","Jabárovsk","Chabarovsk","Khabarovsk","哈巴罗夫斯克"},
day1={"Пн","Mon","Mo","lun.","lun","lun","seg","周一"},
day2={"Вт","Tue","Di","mar.","mar","mar","ter","周二"},
day3={"Ср","Wed","Mi","mer.","mié","mer","qua","周三"},
day4={"Чт","Thu","Do","jeu.","jue","gio","qui","周四"},
day5={"Пт","Fri","Fr","ven.","vie","ven","sex","周五"},
day6={"Сб","Sat","Sa","sam.","sáb","sab","sáb","周六"},
day7={"Вс","Sun","So","dim.","dom","dom","dom","周日"},}
local LOCK=true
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

local paths={n0={{0,0,5,0,9,1,12,2,15,3,18,5,21,7,23,10,24,13,25,17,26,21,26,25,26,44,26,48,25,52,24,56,23,59,21,62,18,64,15,66,12,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-15,66,-18,64,-21,62,-23,59,-24,56,-25,52,-26,48,-26,44,-26,25,-26,21,-25,17,-24,13,-23,10,-21,7,-18,5,-15,3,-12,2,-9,1,-5,0,0,0,0,0},{0,10,-4,10,-7,11,-10,12,-12,15,-14,17,-15,21,-15,25,-15,44,-15,48,-14,52,-12,54,-10,57,-7,58,-4,59,0,60,4,59,7,58,10,57,12,54,14,52,15,48,15,44,15,25,15,21,14,17,12,15,10,12,7,11,4,10,0,10,0,10}},
n1={{-18,29,-6,1,15,1,15,68,4,68,4,10,1,10,-7,29,-18,29}},
n2={{-24,22,-24,18,-23,14,-21,11,-19,7,-16,5,-13,3,-9,1,-5,0,0,0,5,0,10,1,14,3,18,6,20,8,22,12,24,16,24,20,24,25,23,29,21,32,19,35,16,38,13,41,9,44,-10,58,25,58,25,68,-24,68,-24,59,-23,56,-21,52,-18,49,-13,45,1,34,5,31,9,28,11,25,13,22,13,20,12,16,11,14,8,12,5,10,0,10,-5,10,-8,12,-11,14,-12,18,-13,22,-24,22}},
n3={{-24,19,-23,15,-22,11,-20,8,-18,6,-16,4,-12,2,-9,1,-5,0,0,0,5,0,10,1,14,3,17,5,20,7,22,11,23,14,23,18,23,22,22,26,20,29,17,31,14,33,18,35,21,37,23,41,25,45,25,49,25,53,24,57,22,60,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-16,66,-18,64,-21,61,-22,59,-24,56,-25,52,-25,48,-14,48,-13,52,-11,55,-8,57,-5,59,0,59,5,59,9,57,12,55,13,53,14,49,13,45,12,42,9,40,5,38,0,38,-8,38,-8,29,0,29,4,29,8,27,10,25,12,23,12,19,12,16,10,13,8,11,4,10,0,10,-4,10,-8,11,-10,13,-12,16,-13,19,-24,19}},
n4={{4,1,18,1,18,43,26,43,26,53,18,53,18,68,7,68,7,53,-27,53,-27,44,4,1},{7,14,-14,43,7,43,7,14}},
n5={{-21,1,22,1,22,11,-11,11,-13,29,-10,27,-6,25,-2,24,2,24,7,24,11,25,15,27,18,30,21,33,23,37,25,41,25,46,25,51,23,55,22,59,19,62,16,64,13,66,9,68,5,69,0,69,-5,69,-9,68,-13,67,-16,65,-19,63,-21,61,-23,58,-24,54,-25,50,-14,50,-13,53,-11,56,-8,58,-4,59,0,59,4,59,8,58,10,56,12,53,14,50,14,46,14,42,12,39,10,36,8,34,4,33,0,33,-4,33,-8,34,-11,36,-13,39,-24,39,-21,1}},
n6={{24,19,13,19,12,16,10,13,7,11,4,10,0,10,-5,10,-8,12,-11,14,-13,17,-15,20,-15,25,-15,32,-12,29,-9,28,-6,26,-2,25,3,25,8,25,12,26,16,27,19,29,21,31,23,34,25,38,26,42,26,46,26,50,25,54,24,58,22,61,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-12,67,-15,66,-18,64,-21,62,-23,59,-24,56,-25,52,-26,48,-26,44,-26,25,-26,21,-25,17,-24,13,-23,10,-21,7,-18,5,-15,3,-12,2,-9,1,-5,0,0,0,4,0,8,1,12,2,15,4,18,6,20,8,22,11,23,15,24,19,24,19},{0,34,-5,34,-8,35,-11,37,-13,39,-15,42,-15,46,-15,50,-13,53,-11,56,-8,58,-5,59,0,59,5,59,8,58,11,56,13,53,15,50,15,46,15,42,13,39,11,37,8,35,5,34,0,34,0,34}},
n7={{-24,1,25,1,25,10,-5,68,-17,68,13,11,-24,11,-24,1}},
n8={{0,0,5,0,10,1,14,3,18,5,20,7,22,11,24,14,24,18,24,22,22,25,21,28,18,31,14,33,18,35,22,38,24,41,26,45,26,49,26,53,24,57,23,60,20,63,17,65,13,67,9,68,5,69,0,69,-5,69,-9,68,-13,67,-17,65,-20,63,-23,60,-24,57,-26,53,-26,49,-26,45,-24,41,-22,38,-18,35,-14,33,-18,31,-21,28,-22,25,-24,22,-24,18,-24,14,-22,11,-20,7,-18,5,-14,3,-10,1,-5,0,0,0,0,0},{0,9,-4,9,-8,11,-11,13,-12,16,-13,19,-12,22,-11,25,-8,27,-4,28,0,28,4,28,8,27,11,25,12,22,13,19,12,16,11,13,8,11,4,9,0,9,0,9},{0,38,-5,38,-10,40,-13,42,-14,45,-15,49,-14,53,-12,56,-9,58,-5,60,0,60,5,60,9,58,12,56,14,53,15,49,14,45,13,42,10,40,5,38,0,38,0,38}},
n9={{0,0,5,0,9,1,13,2,17,4,20,6,22,9,24,12,26,16,27,20,27,24,27,44,27,49,26,53,24,56,22,60,20,62,17,65,14,67,10,68,6,69,1,69,-4,69,-9,68,-13,66,-16,64,-20,61,-22,58,-24,54,-25,49,-14,49,-12,53,-10,56,-7,57,-3,59,2,59,6,59,10,57,12,55,14,53,16,49,16,45,16,37,12,40,8,42,3,43,-2,43,-7,43,-12,41,-16,40,-20,37,-22,34,-24,30,-26,26,-26,22,-26,18,-25,14,-23,11,-20,7,-17,5,-14,3,-10,1,-5,0,0,0,0,0},{0,9,-5,10,-9,11,-12,14,-14,18,-15,22,-14,26,-12,30,-9,32,-5,34,0,34,6,33,10,32,13,29,15,26,16,22,16,18,14,15,12,12,9,11,5,9,0,9,0,9}}}
local currentIcons={
"]+'1>8'$|8'$>9(${9($>:)$z:)$>;*$y;*$?<*$x<*$@=*$w=*$A>*$Y>/$v>*$B?*$U?7$u?*$C@)$S@;$u@)$DA($QA?$uA($EB'$PB/$bB/$uB'$NC-$fC-$MD+$iD+$LE*$kE*$KF*$lF*$JG)$nG)$IH)$oH)$II($pI($HJ($qJ($GK)$qK)$GL($rL($FM(%sM(%EO(&tO(&ER'$uR'$DS(&uS(&DV')vV')1W1'\127W1'D\092(&u\092(&E_'$u_'$E`(&t`(&Fc(%sc(%Ge($re($Gf)$qf)$Hg($pg)$Ih($ph($Ii)$oi)$Jj)$mj*$Kk*$lk*$Ll*$kl*$Mm+$im+$Nn-$fn-$Eo'$Po/$bo/$uo'$Dp($Qp?$up($Cq)$Sq;$uq)$Br*$Ur7$ur*$As*$Ys/$vs*$@t*$wt*$?u*$xu*$>v*$yv*$>w)$zw)$>x(${x($>y'$]y'1|y'$",
"H#'.0-&$a-&$/.($`.($//)$_/)$/0*$^0*$01*$D1/$]1*$12*$A25$\0922*$23)$?39$\0923)$34($=4=$\0924($45'$<5.$M5.$\0925'$;6+$Q6+$:7*$S7*$98)$U8)$89)$V9)$7:)$W:)$6;)$X;)$6<($Y<($5=(%Z=(%4?(%[?(%4A'$\092A'$3B(&\092B(&3E')[E0$%F.'WF;$UG=$SH?$RI/$dI0$PJ-$iJ,$3K(&OK+$kK,$NL*$mL+$MM*$]M)$oM*$4N'$LN)$ZN,$pN*$4O(%KO)$XO.$qO)$JP)$VP0$rP)$5Q(%JQ($UQ.$sQ)$IR)$TR+$tR($6S($IS($RS+$uS($6T)$HT(%QT*$uT)$7U)$QU)$vU($8V)$GV(%QV($wV(&9W)$QW'$:X*$GX'$9Y5$xY/$4Z:$xZ2$3[:$y[3$2\092;$y\0924$1].$A],$y]6$0^+$\133^+$/_*$\135_*$/`)$\136`*$/a($\137a)$.b(%\138b)$\139c)$-d(%\140d($\141e(%-f'$,g(+\142g'$\142h(%\143j'&\143m(&-o'$-p(%\143p'%.r(%\142r(%/t($\141t($/u)$\140u)$0v)$\139v)$1w*$\137w+$2x,$\134x-$3y\127$4z|$6{y$9|s$",
"H20$E35$C49$B5<$@6-$R6-$?7+$U7,$>8*$W8+$=9*$Y9*$<:)$Z:)$<;($[;)$;<($\092<)$:=)$]=($:>($^>(%9?(%_@(%9A'$qA/$4B,$`B(&oB3$0C0$mC7$.D1$kD;$-E2$aE'%kE,$zE-$,F3$kF)$}F+$+G*$kG'$\127G*$*H)$\129H)$*I($YI/$\130I)$)J(&VJ6$\131J($SK;$\132K($QL?$\132L)$)M'(PM0$bM0$\133M($NN-$gN-$\134N+$MO+$iO,$\134O.$LP*$kP+$\134P0$KQ*$YQ)$mQ*$\135Q1$)R(%JR)$VR,$nR*$\135R2$IS)$US-$pS)$\143S+$*T($IT($ST/$qT)$\145T)$*U)$HU($RU-$rU($\146U)$+V)$GV)$QV+$rV)$\147V($+W+$GW($PW*$sW)$\148W(%,X-$FX(%OX)$tX($-Y,$OY($uY(%\149Y''/Z*$EZ(%OZ'%1[($v[(%E\092'$8]4$w]'$\148](%6^6$w^.$3_8$w_2$\147_($2`9$x`3$\146`)$1a-$?a,$xa5$\144a*$0b+$xb6$\144b)$/c*$\132c+$\144c($.d)$\134d*$\144d'$-e)$\135e*$-f($\137f($,g(%\137g)$\138h($,i'$\139i(%+j(,\140k'$\140l(,,s'$,t(%\140u'$-v($\139v(%-w)$.x)$\138x($/y)$\137y)$/z*$\136z)$0{+$\134{*$1|-$\131|,$2}|$4~y$6\127u$8\128p$",
"V*/$R+8$O,=$M-B$K.F$J/.$d/.$H0,$g0-$G1+$j1+$F2*$k2+$E3*$m3*$D4)$n4*$C5)$p5)$B6)$q6($A7)$q7)$A8($r8)$@9)$s9($@:($t:(%?;($6<1$u</$2=4$u=4$0>6$u>6$.?7$v?7$-@8$v@8$-A*$\131A,$,B)$\134B)$+C)$\136C(%*D)$*E($\137E(%)F(%\138G'*(H(&(K'$(L(%)N($\137N(%)O)$*P*$\137P'&*Q-$,R.$-S-$/T+$2U($1]o'Ckn'/yc'",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Ez%$^z%$wz%$C{)%\092{)%u{)%B}+%[}+%t}+%C\127)%\092\127)%u\127)%E\129%$^\129%$w\129%$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Gs'%_s'%ws'%Fu(%^u(%vu(%Ew(%]w(%uw(%Dy(%\092y(%ty(%C{(%[{(%s{(%B}(%Z}(%r}(%A\127(%Y\127(%q\127(%@\129(%X\129(%p\129(%@\131'%X\131'%p\131'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$@r%$Hr%$tr%$|r%$?s'$Gs'$ss'${s'$?t(%Ft(%st(%zt(%@v-%tv-%Ax+$ux+$<y5$py5$;z7%oz7%Z{%$b{%$<|5$Y|'$a|'$p|5$A}+$Y}(%`}(%u}+$@~-%t~-%Z\127-%?\128(%F\128(%s\128(%z\128(%[\129+$?\130'$G\130'$V\1305$s\130'${\130'$@\131%$H\131%$U\1317%t\131%$|\131%$V\1335$[\134+$Z\135-%Y\137(%`\137(%Y\139'$a\139'$Z\140%$b\140%$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$_o-$^p/$]q/$\092r/$[s0$Zt0$Yu1$Xv1$Ww1$Vx2$Uy>$Tz?$S{?$R|?$Q}?$P~>$Q\127<$[\1280$[\129/$[\130.$Z\131-$Z\132,$Y\133+$Y\134*$X\135*$X\136($W\137($W\138&$V\139&$W\140$$",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$As%$Is%$ss%${s%$@t'$Ht'$rt'$zt'$@u(%Gu(%`u'%ru(%yu(%Aw-%_w(%sw-%By+$^y(%ty+$=z5$oz5$<{7%]{(%n{7%=}5$\092}(&o}5$B~+$t~+$A\127-%s\127-%[\128(%@\129(%G\129(%r\129(%y\129(%Z\130(%@\131'$H\131'$r\131'$z\131'$A\132%$I\132%$Y\132(%s\132%${\132%$Y\134'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Ap'%Tp'%gp'%zp'%@r(%Sr(%fr(%yr(%?t($Rt($et($xt($>u)$Qu)$du)$wu)$>v($Qv($dv($wv($=w)$Pw)$cw)$vw)$=x($Px($cx($vx($<y(%Oy(%by(%uy(%<{'%O{'%b{'%u{'%=\128'%P\128'%c\128'%v\128'%<\130(%O\130(%b\130(%u\130(%;\132(%N\132(%a\132(%t\132(%:\134(%M\134(%`\134(%s\134(%9\136(%L\136(%_\136(%r\136(%9\138'%L\138'%_\138'%r\138'%",
"L),$I*2$G+6$F,9$D-.$R-.$C.+$V.+$B/*$X/*$A0*$Z0)$A1)$[1)$@2($\0922)$?3)$]3($?4(%^4(%>6($_6(%n6-$97-$l72$68/$`8'$j86$590$`9(%i98$4:1$i:+$v:,$3;1$a;&$i;($y;*$2<)$j<%${<)$2=($Y=/$|=)$1>(%V>6$}>)$T?:$~?($1@'$R@>$\127@($0A(&QA.$bA/$\127A+$OB,$fB,$\128B-$NC+$]C$$iC*$\128C/$1D'$MD*$YD)$jD*$\128D0$1E(%ME)$WE,$lE)$\129E0$LF)$UF-$mF)$\136F*$1G)$KG)$TG.$nG)$\138G)$2H)$KH($SH+$oH)$\139H($3I+$JI($RI*$pI($\140I'$3J,$IJ)$QJ)$pJ)$\140J((5K+$IK(%QK($qK($6L)$QL'$rL(%9M&$HM($RM%$=N3$sN'$;O4$sO.$\139O(%9P6$sP1$8Q7$tQ2$\137Q)$7R,$ER)$tR3$\136R*$6S*$uS'${S-$\136S)$5T)$\127T*$\136T($4U)$\129U)$\138U$$4V($\130V)$3W(%\131W($\132X(%3Y'&\133Z'%2\092(%\133\092()3^'%3`(&\133b'$4c($\132c(%4d)$5e)$\131e($6f)$\130f)$6g*$\129g)$7h,$~h+$8ip$:jm$;kk$>le$Cr)$ur)$As-$ss-$@t/$rt/$?u1%qu1%>w)$Hw)$pw)$zw)$>x('Ix('px('{x('>|)$H|)$\092|)$p|)$z|)$?}1%Z}-$q}1%Y~/$@\127/$X\1271%r\127/$A\128-$s\128-$C\129)$W\129)$a\129)$u\129)$W\130('b\130('W\134)$a\134)$X\1351%Y\137/$Z\138-$\092\139)$",
"W1($T2+$Q3.$O40$M51$K63$J7,$V7'$I8+$U8(%G9+$F:+$U:'%E;*$D<*$T<(&C=*$B>)$A?)$T?''@@)$@A($?B)$>C)$SC(&>D($=E)$=F($TF''<G(%;I(%TJ(&;K'$:L(%UM'$:N'%UN(%9P(&VP'$VQ(%9S',WS(%XU($XV)$YW($ZX($ZY)$[Z)$\092[*$9\092(&]\092*$^]*$_^+$\130^'$:_'%`_-$\127_*$b`.${`.$:a(%caF$ebD$;c'$hc@$;d(%kd5$\128d($pe+$\127e(%<f(%~g(%=h($=i)$}i($>j($|j)$?k($|k($?l)${l($@m)$zm)$An)$yn)$Bo)$xo)$Bp*$wp)$Cq*$vq)$Dr*$ur)$Es+$ss*$Ft+$qt+$Hu+$pu+$Iv,$mv-$Jw.$kw-$Lx/$gx0$NyG$PzC$R{>$U|8$[}-$",
",g$+-d$1.b$5/`$90E$%0_$;1?$21^$+1p$+2<$82]$*2r$*3:$<3\092$)3t$)48$@4[$)4u$)56$.5K$.5[$(5v$(65$,6O$,6Z%(6w%(73$,7Q$+82$+8S$.8x$'91$*9T$-9x%(:0$*:V$+;0$);W$*;yn'</$)<X$(=.$)=Y''>-$)?-$(@,%(AY)(B+%(D*%(E1$1F*$;G)$>GV$+H)$@HT$-I)$-I<$/IR$/J)$*J@$,JP$.K)$'KB$+KO$,LD$*LN$+MF$)MM$*NG$/OH$,PI$*QI$)QT$'RI$(RS%(SH$)TH$(TR$)UG%(UQ$)VP$)WF&(WP$(XO%(ZF$'ZN%([E&(\092N$']M&(^E)'`M&'dE'(hF$'iF%(kG%(mH%(oI$(pI$)qJ$)rK$)sK$*tL$*uM$+vN$+wP$,xQ$-yS$.zT$-{V$+|Y+(\132Z$'\133Z%(\134x&(\135[$(\136[$)\137\092$)\137w%(\138]$)\139]$*\139v$)\140^$*\140u$)\141_$+\141t$)\142`$-\142r$+\143b$:\144c$8\145e$4\146h$/\147m$&"
}
local hourlyIcons={
"<%%*.+&$I+&$.,'$H,'$.-($G-($/.'$:.)$G.'$0/&$8/-$G/&$601$51($@1($42'$B2'$33'$C3'$34&$D4&$25&%E5&%17&)F7&)(9*%K9*%2=&%E=&%3?&$D?&$3@'$C@'$4A'$BA'$5B($@B($6C1$0D&$8D-$GD&$/E'$:E)$GE'$.F($GF($.G'$HG'$.H&$<H%*IH&$",
"3$%(((&$=(&$()'$<)'$(*($;*($)+'$0++$;+'$*,&$.,/$;,&$--)$5-)$,.'$8.'$,/&$9/&$+0&&:0&$:1+$820$$3(%+3%%633$54($C4'$+5&&45'$D5'$46&$F6&$37&%<7'$F7'$,8&$:8)$G8&$,9($29&$99($H9&%,:,$8:'$*;-$9;$$H;+$)<($1<&$I<+$(='$N='$(>&$O>'$'?&&P?&$Q@&)'B%$'C&&(F&$PF&$(G'$OG'$)HL$*IJ$-JE$",
"0*,$/+/$.,($7,($--&$9-'$,.&$:.&$F.'$)/)$;/&%C/,$'0*$C0-$&1*$C1%$J1'$%2'$92,$L2&$%3&$730$M3&$$4&%54)$?4*$M4+$45'$B5($N5+$%6%$36'$D6'$S6&$%7&$37&$E7&$T7&%%8($28&$:8($F8&%&9'$.9*$99)$T9%$+:,$8:&$G:)$S:&$);.$8;%$G;+$R;'$)<'$H<+$R<%$(=&$M='$(>%$N>'$'?&&O?&'(B&$(C'$NC'$)D($LD($*EI$+FG$",
"7$-$5%1$3&*$=&*$2'($A'($1('$C('$0)'$D)&$0*&$E*&$-+($E+'$),,$F,,$(-,$G--$'.'$G..$'/&$O/&$&0&$P0&(%1&'%5'$P5%%&6($'7($(8'$)<C&0CD&(J?&",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$/F%$<F%$IF%$.G'%;G'%HG'%/I%$<I%$II%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$2D%$>D%$JD%$1E&%=E&%IE&%0G&$<G&$HG&$/H'$;H'$GH'$/I&$;I&$GI&$.J&%:J&%FJ&%.L%$:L%$FL%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$,D%$1D%$GD%$LD%$-E%$0E%$HE%$KE%$.F&$IF&$+G,$FG,$.H&$:H%$?H%$IH&$-I%$0I%$;I%$>I%$HI%$KI%$,J%$1J%$<J&$GJ%$LJ%$9K,$<L&$;M%$>M%$:N%$?N%$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$;C*$:D*$9E*$8F*$7G/$6H/$5I/$;J'$:K'$:L&$9M%$9N$$",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$>D&%,E%$1E%$GE%$LE%$-F%$0F%$=F&%HF%$KF%$.G&$IG&$+H,$<H&$FH,$.I&$;I'$II&$-J%$0J%$;J&$HJ%$KJ%$,K%$1K%$:K&%GK%$LK%$:M%$",
"$.$%%,$*&+$,'*$''1$&'9$&(*$&(2%%(7$*))&&)5$-*5$&*<$'+4%&+=$'+L$&,($',>%&,K$'-'$'-4$%-J$'.&$'.3'&.?A%.E$&.J$&/%$&/D$'0$&&0C$'1C$&22$'3$'%30$)4/$(4L$&5.$'5K$'6.$&6J$'7$%&7-$&7E$&7J$&8-$%84$%8D$'9%$&9,%&93$&9C$':%$':2$&:C$&;&$(;,'%;2'%<'$'=)$%=L$&>K$'?,&&?J$'@E$&@J$&AD$'B-%&BC$'C)%&CC$&D.$&E)$%E.$'F('&F/$(FL$&G0$)GK$'H2$(HJ$'I4'&IE$&IJ$&J)%&JD$'KC$'L*$&L>%&LC$&M+$'M5$&N,$'N5$'N=$'O-$&O6$-P.&%P7$+Q8$)R5$%S.$&S4$&T.$+U/$*V1$%",
"0$,$/%/$.&($7&($-'&$9''$,(&$:(&$F('$)))$;)&%C),$'**$C*-$&+*$C+%$J+'$%,'$9,,$L,&$%-&$7-0$M-&$$.&%5.)$?.*$M.+$4/'$B/($N/+$%0%$30'$D0'$S0&$%1&$31&$E1&$T1&%%2($22&$:2($F2&%&3'$.3*$93)$T3%$+4,$84&$G4)$S4&$)5.$85%$G5+$R5'$)6'$H6+$R6%$(7&$M7'$(8%$N8'$'9&&O9&'(<&$(='$N='$)>($L>($*?I$+@G$/C%$IC%$-D)$GD)$,E+$FE+$,F%&2F%&FF%&LF%&;G'$:H)$,I+$9I&$>I&$FI+$-J)$9J%%?J%%GJ)$/K%$IK%$9L&$>L&$:M)$;N'$",
"*7$)+3$1,1$5-0$)->$)..$(.A$(/-$'/C$'0,$'0D$'1+$'1E$'2+$&2F$&3*$&3G$&4)%&4G$'5H$&6(%&6I$%7-$+7I%&8($39'$69J%%:'$(:6$(;($$;8$';J(&<9$'=;$&><%&@=%&@J$%AI&&B>-&DH%&FG$&GF$'HF$&IE$&JC$'KB$'L=$+M=$*N=$(O=$&",
"1$&$/%($-&*$,'*$*(($0(&+*)&$)*&$(+&%'-&%'/%$&0&(10&%:1+$22&$820$237$34*$C4'$'5%$45'$D5'$'6&%46&$F6&$37&%<7'$F7'$(8&%:8)$G8&$29&$99($H9&%):/$8:'$);.$9;$$H;+$)<($1<&$I<+$(='$N='$(>&$O>'$'?&&P?&$Q@&)'B%$'C&&(F&$PF&$(G'$OG'$)HL$*IJ$-JE$"
}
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

function on_load(ctx)
  init(ctx)
  pcall(refresh,false)
  setWake()
end
function on_draw(ctx,g)
  local ok=pcall(face,g)
  if not ok then
    g:clear(0)
    local n=clock()
    txt(g,240,355,fmt('%02d:%02d',n.hour,n.minute),3,460,true)
    txt(g,240,410,tr('open'),2,460)
  end
end
function on_leave() active=false;busy=nil;release() end


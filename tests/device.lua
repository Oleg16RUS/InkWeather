local now=1798214880
local objects,store,lock,requests={}, {}, {}, {}
local function clone(t)
 if type(t)~='table' then return t end
 local r={};for k,v in pairs(t) do r[k]=clone(v) end;return r
end
local c={net={},storage={},json={},fonts={},base64={},image={},device={},lockscreen={},input={},
  clock={now=function() return {epoch_sec=now,hour=19,minute=8,valid=true} end,millis=function() return now*1000 end}}
c.json=dofile('tests/json.lua')
function c.storage:read(n) return store[n] end
function c.storage:size(n) return #store[n] end
function c.storage:write(n,v) store[n]=v;return true end
function c.storage:list() return {'../x.png','settings.json','a.jpg',{name='b.png'},'Not Valid.jpg','/x.jpg'} end
function c.device:battery() return {percent=72} end
function c.image:decode(b) local w,h=dimensions(b);return {width=w,height=h,release=function() end} end
function c.net:request(opts,fn) assert(#requests==0 and #opts.url<1024);requests[1]={opts,fn};return {} end
function c:quit() self.exited=true end
function c:invalidate() end
function c:after(ms,fn) fn(self) end
function c:set_tick(m) assert(m>0) end
function c.input:text(o,fn) fn(c,'Москва') end
function c.lockscreen:is_default() return self.active==true end
function c.lockscreen:set_default() self.active=true end
function c.lockscreen:clear_default() self.active=false end
function lock:set_interval(i) self.i=i end
function lock:done() self.doneCount=(self.doneCount or 0)+1 end
c.savedNet=c.net
if LOCK then c.lock=lock;lock.net=true end
local widths=dofile('tests/widths.lua')
for i,k in ipairs({'small','medium','large'}) do
 c.fonts[k]={id=i,line_height=({20,24,30})[i],measure=function(_,s)
  local w=0;for _,u in utf8.codes(s) do w=w+(widths[i][u] or 12) end;return w
 end}
end
local g,trace,ncmd,lines={},nil,0,{}
local function log(...)
 ncmd=ncmd+1
 if trace then local a={...};for i,v in ipairs(a) do a[i]=tostring(v) end;trace:write(table.concat(a,'\t'),'\n') end
end
function g:clear(n) log('clear',n);lines={} end
function g:text(x,y,t,o)
 assert(utf8.len(t) and y>=0 and y<=800)
 local w=o.font:measure(t)
 local l=x-(o.align=='center' and w/2 or o.align=='right' and w or 0)
 assert(l>=-1 and l+w<=481,'out of bounds: '..t)
 lines[#lines+1]=t
 log('text',x,y,o.font.id,o.color,o.bold and 1 or 0,o.align or 'left',t)
end
function g:rect(x,y,w,h,o) assert(x>=0 and y>=0 and x+w<=480 and y+h<=800);log('rect',x,y,w,h,o.color,o.radius,o.fill and 0 or o.line_width) end
function g:line(x,y,a,b,o) log('line',x,y,a,b,o.color,o.line_width or 1) end
function g:polygon(p,o) assert(#p<=256 and #p>=6);log('polygon',o.color,table.concat(p,',')) end
function g:polyline(p,o) assert(#p<=256 and #p>=4);log('polyline',o.color,o.line_width,table.concat(p,',')) end
function g:circle(x,y,r,o) log('circle',x,y,r,o.color,o.fill and 0 or o.line_width) end
function g:image(v,x,y,o)
 assert(o.w+x<=480 and x>=0 and y>=0 and y+o.h<=800)
 g.last={x=x,y=y,o=o}
 log('image',x,y,o.w,o.h)
end
local peak=0
local function render(name)
 ncmd=0;g.last=nil
 if name then trace=assert(io.open('tests/out/'..name..'.txt','w')) end
 on_draw(c,g)
 if trace then trace:close();trace=nil end
 if not LOCK then assert(lines[1]~=tr('displayError'),table.concat(lines,'|')) end
 assert(ncmd<=1024,ncmd);peak=max(peak,ncmd)
 return table.concat(lines,'|')
end
local function tap(x,y) render();on_input(c,{type='pointer',gesture='tap',phase='up',x=x,y=y}) end
local function swipe(dir)
 render()
 on_input(c,{type='pointer',gesture='swipe_'..dir,phase='up',x=110,y=295})
end
local tm=10000
local function press(k)
 render();tm=tm+400
 on_input(c,{type='key',key=k,phase='down',time_ms=tm})
 on_input(c,{type='key',key=k,phase='up',time_ms=tm+50})
end
local function respond(d)
 local r=assert(table.remove(requests,1))
 r[2](c,d and {status=200,ok=true,body=c.json:encode(d)} or {ok=false,err='timeout'})
end
local h={time={},temperature_2m={},weather_code={},wind_speed_10m={},wind_direction_10m={},is_day={}}
for i=0,167 do
  local j=i+1
  h.time[j]=fmt('2026-12-%02dT%02d:00',25+i//24,i%24)
  h.temperature_2m[j]=i<=21 and -8 or -9
  h.weather_code[j]=i==25 and 73 or 3
  h.wind_speed_10m[j]=5.6;h.wind_direction_10m[j]=225;h.is_day[j]=0
end
local d={hourly=h,current={time='2026-12-25T19:00',temperature_2m=-8,weather_code=3,wind_speed_10m=5.6,wind_direction_10m=225,is_day=0},
  daily={time={'2026-12-25','2026-12-26','2026-12-27'},temperature_2m_max={-8,-7,-9},temperature_2m_min={-13,-15,-19}},utc_offset_seconds=10800}
d.daily.sunrise={};d.daily.sunset={};d.timezone='Europe/Moscow'
for i=1,7 do
  local dt='2026-12-'..(24+i)
  d.daily.time[i]=dt
  d.daily.temperature_2m_max[i]=d.daily.temperature_2m_max[i] or -9
  d.daily.temperature_2m_min[i]=d.daily.temperature_2m_min[i] or -16
  d.daily.sunrise[i]=dt..'T08:13';d.daily.sunset[i]=dt..'T15:18'
end
on_load(c);assert(#requests==1);render('loading')
assert(S.days==7 and S.eco and S.battery==1 and S.solar and S.updated and S.file=='')
assert(requests[1][1].timeout_ms==30000 and requests[1][1].url:find('forecast_days=7') and requests[1][1].url:find('sunrise,sunset'))
respond(d)
assert(cache and store['forecast.json'] and not busy and not notice,notice)
assert(#cities==16 and label()=='Москва' and date(now)=='1908')
local w=forecast(now,'2026-12-25',19)
assert(w.rows[4].hour=='01' and w.rows[4].code==73 and w.rows[6].hour=='05')
local function checkFace()
 local text=render('ru')
 assert(text:find('Москва, 25.12.2026 Пт') and text:find('Облачно') and not g.last,text)
 S.lang='en';assert(render('en'):find('Moscow, 25.12.2026 Fri'))
 S.lang='ru'
 for _,k in ipairs({0,1,2,3,45,51,61,67,73,81,95,99}) do
   cache.d.current.weather_code=k;cache.d.current.is_day=1;cache.d.current.temperature_2m=-13
   for j=1,168 do cache.d.hourly.weather_code[j]=k;cache.d.hourly.is_day[j]=1 end
   assert(render():find('Москва') and not g.last)
 end
 cache.d=clone(d)
 local cases={0,2,3,45,51,61,73,95,67,81,96,0,2}
 for i,v in ipairs(cases) do
   local day=i>=12 and 0 or 1
   cache.d.current.weather_code=v;cache.d.current.is_day=day
   for j=1,168 do cache.d.hourly.weather_code[j]=v;cache.d.hourly.is_day[j]=day end
   assert(render((LOCK and 'locked-' or 'preview-')..i):find('Москва'))
 end
 for i,v in ipairs({73,2}) do
   cache.d=clone(d)
   cache.d.current.weather_code=v
   S.lang=i==1 and 'ru' or 'en'
   for j,code in ipairs({v,73,3,2,0,0}) do cache.d.hourly.weather_code[18+j*2]=code end
   local oldCity,oldAt,oldTime=S.city,cache.at,now
   S.city=cities[3];now=now+86400;cache.at=now-360;cache.id=cityID(S.city)
   cache.d.current.time='2026-12-26T19:00'
   for j,code in ipairs({v,73,3,2,0,0}) do cache.d.hourly.weather_code[42+j*2]=code end
   render('example-'..S.lang)
   assert(lines[1]==tr('locked') and lines[2]=='72%' and find(lines,'19:02'))
   if i==1 then assert(lines[3]=='Казань, 26.12.2026 Сб',lines[3]) end
   now=oldTime;S.city=oldCity;cache.at=oldAt;cache.id=cityID(oldCity)
 end
 S.lang='ru';cache.d=clone(d)
end
if LOCK then
 assert(lock.i==60 and lock.doneCount==1)
 checkFace()
 local start=now
 local battery=c.device.battery
 for _,pct in ipairs({0,1,50,100}) do
   c.device.battery=function() return {percent=pct} end
   render('battery-'..pct)
   assert(lines[2]==pct..'%')
 end
 c.device.battery=function() error('unavailable') end
 render();assert(lines[1]==tr('locked') and lines[2]:find('Москва'))
 c.device.battery=battery
 for _,lang in ipairs(langs) do
   S.lang=lang;save();on_load(c)
   assert(render():find(tr('w3'),1,true) and label()==tr('c1'))
   assert(lines[1]==tr('locked') and lines[3]==label()..', 25.12.2026 '..tr('day5'))
   for j=0,6 do
     now=start+j*86400
     render()
     assert(lines[1]==tr('locked') and lines[3]:find(' '..tr('day'..((j+4)%7+1)),1,true))
   end
   now=start
 end
 S.lang='ru';save()
 local baseline=clone(cache)
 for _,m in ipairs({15,30,60,180,360,720}) do
   S.period=m;save()
   baseline.slot=nil;baseline.at=start+4
   write('forecast.json',baseline);store['attempt.txt']=tostring(start+1)
   for i=1,24 do
     local due=start-((start+10800)%(m*60))+m*60*i
     now=due-58;on_load(c);assert(#requests==0)
     now=due+i%3;on_load(c);assert(#requests==1)
     now=now+4;respond(d)
     assert(cache.slot==due and cache.at==now)
   end
 end
 S.period=60;save();write('forecast.json',baseline)
 local due=start+52*60 -- 20:00 local
 store['attempt.txt']=tostring(start)
 now=due;on_load(c);respond(nil)
 now=now+840;on_load(c);assert(#requests==0)
 assert(render():find('19:08',1,true) and lines[1]=='Заблокировано')
 now=now+60;on_load(c);assert(#requests==1);respond(d)
 assert(cache.slot==due)
 now=due+3600;on_load(c);assert(#requests==1);respond(d)
 now=due+6*3600+121;on_load(c);assert(#requests==1);respond(d)
 assert(cache.slot==due+6*3600)
 now=due+7*3600-50;refresh(true);respond(d)
 now=now+49;on_load(c);assert(#requests==0)
 now=now+1;on_load(c);assert(#requests==1);respond(d)
 now=now+3598;refresh(true);now=now+5;respond(d)
 on_load(c);assert(#requests==0)
 for _,off in ipairs({-12600,20700,36000}) do
   for _,m in ipairs({15,30,60,180,360,720}) do
     S.period=m
     local midnight=1798243200-off
     assert(boundary(midnight-1,off)==midnight-m*60)
     assert(boundary(midnight+12,off)==midnight)
   end
 end
 S.period=0;save();now=now+86400;on_load(c);assert(#requests==0)
 S.period=60;save()
 now=start+120;write('forecast.json',baseline);store['attempt.txt']=tostring(start)
 on_load(c);assert(#requests==0)
 print('Minute slots, 24 periods x 6 settings, legacy cache, retry and skipped wakes OK')
 now=now+6*3600;c.net=nil;lock.net=false;on_load(c)
 assert(render('offline'):find('26.12.2026 Сб') and lines[1]=='Заблокировано' and find(lines,'25.12') and forecast(now,'2026-12-26',1).hi==-7)
 now=now+168*3600;assert(render('expired'):find('—') and not forecast(now,'2027-01-02',1))
else
 for i,lang in ipairs(langs) do
   tap(240,535);assert(page=='languages')
   render();assert(#buttons==9 and lines[1+i]==words.native[i])
   tap(200,113+78*(i-1));assert(page=='main' and S.lang==lang and #requests==0)
   on_leave();on_load(c);assert(S.lang==lang and #requests==0)
   render('main-'..lang);assert(#buttons==12 and lines[17]==tr('native'))
   if lang=='ru' then
      assert(lines[23]=='Просмотр' and #lines==24)
      local measure=c.fonts.small.measure
      c.fonts.small.measure=function(self,t) return math.ceil(1.25*measure(self,t)) end
      render();assert(lines[23]=='Просмотр' and #lines==24)
      c.fonts.small.measure=measure
      render()
   end
   for j,key in ipairs({'exit','preview','refresh'}) do
      assert(lines[21+j]==tr(key),table.concat(lines,'|'))
      local b=buttons[9+j];assert(b.x==6+156*(j-1) and b.w==156 and b.y==717 and b.h==66)
   end
   tap(240,750);assert(page=='preview')
   assert(render('face-'..lang):find(tr('w3'),1,true))
   for n=1,11 do assert(width(tr('w'..n),1)<=142,tr('w'..n)) end
   tap(20,50)
   for _,dest in ipairs({'languages','cities','period','step','art','fit','offline','extras','journal'}) do
     go(dest);render(dest..'-'..lang)
     for _,line in ipairs(lines) do assert(not line:find('…',1,true),lang..dest..line) end
   end
   go('cities');tap(340,750);assert(requests[1][1].url:find('language='..lang..'&',1,true))
   respond({results={{name='Berlin',latitude=52.52,longitude=13.405}}});assert(render():find('Berlin'))
   go('main')
 end
 tap(75,747);assert(c.exited)
 tap(240,540);tap(100,113);render('main');tap(382,34);assert(page=='main' and S.lang=='ru')
 local priorCity=S.city
 S.city=cities[3];render('main-kazan');S.city=priorCity
 tap(110,535);render('languages');tap(110,191);assert(S.lang=='en');render('main-en')
 tap(120,116);render('cities-en');tap(95,740);tap(110,535);tap(110,113)
 tap(80,130);render('cities');swipe('up');assert(part==2);tap(100,589)
 assert(S.city.en=='Vladivostok' and not cache and date(now)=='0208')
 respond(nil);assert(not cache)
 tap(50,125);assert(part==2);swipe('down');tap(70,145);respond(d)
 tap(240,750);assert(page=='preview');checkFace();tap(12,44)
 tap(80,480);assert(isDefault());tap(80,480);assert(not isDefault())
 tap(60,230);tap(60,640);assert(S.period==0)
 tap(70,180);tap(86,230);assert(S.step==5)
 tap(100,420);render('art');tap(55,400);assert(#files==3 and files[1]=='' and render('files'):find('Нет'))
 store['a.jpg']='invalid';tap(75,220);render();assert(imageError and not g.last)
 store['a.jpg']='\137PNG\r\n\26\n'..string.rep('x',8)..string.pack('>I4I4',640,300)
 release();render();assert(g.last.o.w==480 and g.last.o.h==225)
 tap(100,490);tap(52,245);render();assert(g.last.o.w==480 and g.last.o.h==240)
 tap(100,490);tap(52,360);render();assert(g.last.o.src.x==80 and g.last.o.src.y==30)
 tap(55,400);tap(50,145);assert(S.file=='' and not render():find('Ошибка') and not g.last)
 tap(92,750);tap(70,122);tap(330,748)
 assert(requests[1][1].url:find('%%D0%%9C'))
 respond({results={{name='Москва',latitude=55.75,longitude=37.62,country_code='RU'}}})
 assert(page=='results');tap(62,157);assert(page=='main' and #requests==0)
 tap(350,745);respond(d);local before=cache
 tap(350,745);respond({hourly={}});assert(cache==before)
 on_leave();on_load(c);assert(S.period==0 and S.fit==3 and S.step==5 and cache and #requests==0)
  S.period=60;save();now=now+7200;on_leave();on_load(c)
  assert(#requests==1)
  tap(52,114);tap(100,293);assert(S.city.en=='Kazan' and not cache)
  respond(d)
  assert(not cache and #requests==1 and requests[1][1].url:find('latitude=55.7960',1,true))
  respond(d);assert(cache.id==cityID(cities[3]))
  S.period=0
  local ruOrder={'Москва','Санкт-Петербург','Казань','Нижний Новгород','Калининград','Ростов-на-Дону','Краснодар','Сочи','Мурманск','Самара','Екатеринбург','Новосибирск','Красноярск','Иркутск','Владивосток','Хабаровск'}
  tap(60,125);assert(page=='cities' and part==1)
  render('preset1');tap(444,390);tap(444,418)
  assert(page=='cities' and part==1 and S.city.en=='Kazan')
  tap(450,38);assert(part==1 and page=='cities')
  swipe('down');assert(part==1)
  swipe('up');assert(part==2);render('preset2');tap(444,390);tap(444,418)
  assert(page=='cities' and part==2 and S.city.en=='Kazan')
  swipe('up');assert(part==2 and #requests==0)
  assert(S.city.en=='Kazan')
  tap(330,745);respond({results={{name='Berlin',latitude=52.52,longitude=13.405}}})
  assert(page=='results');tap(50,750);assert(page=='cities' and part==2)
  press('up');assert(part==1);press('down');assert(part==2)
  press('left');assert(part==1);press('right');assert(part==2)
  for _,delta in ipairs({180,-180}) do
    render()
    on_input(c,{type='touch',phase='down',x=160,y=400})
    on_input(c,{type='touch',phase='up',x=163,y=400+delta})
    assert(page=='cities' and part==(delta>0 and 1 or 2) and S.city.en=='Kazan')
  end
  press('ok');assert(focus==1)
  for n=2,8 do press('down');assert(focus==n) end
  press('ok');assert(page=='main' and S.city.en=='Khabarovsk')
  save();on_leave();on_load(c);tap(60,125);assert(part==2)
  swipe('right');assert(page=='main')
  for _,lang in ipairs(langs) do
    S.lang=lang
    for i,q in ipairs(cities) do
      assert(ruOrder[i]==q.ru)
      tap(60,125);assert(page=='cities' and part==((chosenIndex()-1)//8)+1)
      local target=(i-1)//8+1
      if part~=target then swipe(part==1 and 'up' or 'down') end
      assert(part==target);render()
      assert(#lines==21 and #buttons==10 and lines[2]==part..' / 2')
      assert(lines[3]==tr('selected')..label(),lines[3])
      for j=1,8 do
        local n=(part-1)*8+j
        assert(lines[2*j+2]==tr('c'..n) and lines[2*j+3]=='UTC+'..(cities[n].offset//3600))
      end
      tap(85,145+74*((i-1)%8))
      assert(page=='main' and label()==tr('c'..i) and #requests==0)
      assert(cityID(read('settings.json').city)==cityID(q))
    end
  end
  print('All 16 cities x 8 languages, swipe, touch, keys, search and persisted page OK')
  now=1798214880
  for i,q in ipairs(cities) do
    S.city=q;cache=nil
    local hm,dt=date(1798214880)
    assert(hm==({'1908','1908','1908','1908','1808','1908','1908','1908','1908','2008','2108','2308','2308','0008','0208','0208'})[i])
    assert(dt==(i>=14 and '26/12/2026' or '25/12/2026'))
    for _,lang in ipairs(langs) do S.lang=lang;page='preview';assert(render():find(tr('c'..i),1,true) and lines[3]:find(' '..tr(i>=14 and 'day6' or 'day5'),1,true),table.concat(lines,'|')) end
  end
end
-- release tests here
on_leave()
print(LOCK and 'Lock screen OK' or 'Settings OK','peak commands',peak)

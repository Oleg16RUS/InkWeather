-- Run after the original device regression suite, in both app and lock contexts.
do
 local start=1798214880
 local slot=start+112*60
 now=start
 c.net=c.savedNet;lock.net=true;store={};requests={}
 local old=clone(d);old.daily.sunrise=nil;old.daily.sunset=nil
 for _,a in pairs(old.hourly) do for n=168,73,-1 do a[n]=nil end end
 for _,a in pairs(old.daily) do for n=7,4,-1 do a[n]=nil end end
 write('settings.json',{city=cities[3],lang='ru',period=180,step=5,fit=3,file='book.jpg'})
 write('forecast.json',{d=old,at=start,id=cityID(cities[3])})
 store['book.jpg']=io.open('assets/icon.png','rb'):read('*a')
 on_load(c)
 assert(cache and S.file=='book.jpg' and S.fit==3 and S.days==7 and S.step==5 and S.period==180 and #requests==0)
 if not LOCK then go('preview') end
 assert(render():find('Казань') and g.last and g.last.y>=560)
 assert(forecast(now,'2026-12-25',19).rise=='—')
 S.file='';save();assert(render():find('19:08') and not g.last)
 assert(#history()==0)
 now=slot;on_load(c);assert(#requests==1 and history()[1].state=='pending')
 now=now+30;respond(nil)
 local first=history()[1]
 assert(first.code=='TIMEOUT' and first.number==1 and first.durationMs==30000 and first.next.unix==slot+900)
 assert(cache.at==start and first.delaySec==0 and first.kind=='scheduled')
 now=slot+899;on_load(c);assert(#requests==0 and #history()==1)
 now=slot+900;on_load(c);assert(#requests==1)
 now=now+2;respond(d)
 local r=history()
 assert(#r==2 and r[1].code=='OK' and r[1].number==2 and r[1].kind=='retry' and r[1].next.unix==slot+10800)
 assert(r[2].code=='TIMEOUT' and r[1].cacheSaved and r[1].parsed)
 if not LOCK then go('preview') end
 assert(render('retry-success'):find('21:15'))
 now=slot+10799;on_load(c);assert(#requests==0)
 now=slot+10800+15*60;on_load(c);now=now+1;respond(d)
 assert(#history()==3 and history()[1].delaySec==900 and history()[1].kind=='scheduled')
 local backup=store['forecast.json']
 local saveWrite=c.storage.write
 c.storage.write=function(self,n,v) if n=='forecast.json' then return false end;return saveWrite(self,n,v) end
 now=now+60;refresh(true);respond(d)
 assert(history()[1].code=='CACHE_WRITE_ERROR' and history()[1].cacheSaved==false and store['forecast.json']==backup)
 c.storage.write=saveWrite
 now=now+60;refresh(true);respond(old)
 assert(history()[1].code=='INVALID_DATA' and store['forecast.json']==backup)
 for _,z in ipairs({{'HTTP_429',429},{'HTTP_5XX',502},{'INVALID_JSON',200},{'TLS_ERROR',0,'TLS handshake'},
    {'DNS_ERROR',0,'DNS error'},{'UNKNOWN',0,'bad response'},{'NET_UNAVAILABLE',0,'no_network'}}) do
    now=now+60;refresh(true);local req=table.remove(requests,1)
    req[2](c,{status=z[2],body='invalid',err=z[3]})
    assert(history()[1].code==z[1] and store['forecast.json']==backup)
 end
 now=now+60;refresh(true);local stale=table.remove(requests,1)
 on_leave();now=now+60;on_load(c);assert(history()[1].code=='INTERRUPTED' and #requests==0)
 stale[2](c,{ok=true,status=200,body=c.json:encode(d)})
 assert(history()[1].code=='INTERRUPTED' and store['forecast.json']==backup)
 now=now+60;refresh(true);respond(d);assert(not lastTry)
 local tests={[1]={15,30,60,60,60,60},[3]={15,30,60,120,180,180},[5]={15,30,60,180,360,360},[7]={15,30,60,180,360,360}}
 for _,days in ipairs({1,3,5,7,0}) do
    S.eco=days>0;S.days=days>0 and days or 7;S.period=15;save()
    now=now+900;on_load(c)
    for i=1,6 do
      local delay=days>0 and tests[days][i] or 15
      assert(#requests==1 and requests[1][1].url:find('forecast_days='..S.days))
      respond(nil);assert(history()[1].next.unix==now+delay*60)
      now=now+delay*60-1;on_load(c);assert(#requests==0)
      now=now+1;on_load(c)
    end
    respond(d);assert(history()[1].code=='OK' and not lastTry)
 end
 assert(#history()==30)
 local function dump(file,s) local f=assert(io.open('tests/out/'..file,'w'));f:write(s);f:close() end
 dump('history.json',store['history.json']);dump('forecast.json',store['forecast.json'])
 collectgarbage('collect')
 local mem=collectgarbage('count')
 local entries=history();local stored=read('forecast.json')
 assert(#entries==30 and #stored.d.hourly.time==168)
 print('Lua 5.4 memory delta, copy of 30 records and 168h forecast in KiB',collectgarbage('count')-mem)
 print('168 hours / 30 records (bytes)',#store['forecast.json'],#store['history.json'])
 now=now+900;c.net=nil;on_load(c);assert(history()[1].code=='NET_UNAVAILABLE' and not history()[1].netAllowed)
 local logged=store['history.json']
 for i=1,14 do now=now+60;on_load(c);assert(logged==store['history.json']) end
 c.net=c.savedNet
 S.period=0;save();now=now+7200;on_load(c);assert(#requests==0)
 refresh(true);respond(d);assert(not history()[1].next)
 print('1.0.6 upgrade, 21:00 -> 21:15 -> 00:00, late wake, retries and all error types OK')
 now=start;S.period=180;S.eco=true;S.days=7;S.battery=1;S.updated=true;S.solar=true;save()
 store['history.json']=nil
 refresh(true);respond(d)
 if not LOCK then
   go('main');tap(210,363);assert(page=='extras')
   tap(220,273);tap(100,577)
   assert(S.battery==2 and not S.updated and S.solar)
   tap(350,745);assert(page=='preview' and render():find('Заблокировано · 72%%'))
   tap(20,50);assert(page=='extras')
   tap(60,355);tap(30,475);tap(30,740)
   assert(page=='main' and render():find('Ничего не выбрано'))
   tap(150,303);assert(page=='offline')
   for i,n in ipairs({1,3,5,7}) do
     tap(110,147+78*(i-1));assert(S.days==n and read('settings.json').days==n)
   end
   tap(330,456);assert(not S.eco and render():find('отключена'))
   tap(410,456);assert(S.eco)
   assert(interval(7,start+86400)=='26 декабря – 1 января')
   go('preview')
 end
 for b=1,3 do
   S.battery=b
   for _,solar in ipairs({true,false}) do
     for _,updated in ipairs({true,false}) do
       S.solar=solar;S.updated=updated
       local text=render('details-'..b..(solar and '-sun' or '')..(updated and '-time' or ''))
       assert((text:find('19:08')~=nil)==updated and (text:find('08:13')~=nil)==solar)
       assert((text:find('72%%')~=nil)==(b~=3))
     end
   end
 end
 S.solar=true;S.updated=true;S.battery=1
 -- Test each glyph combination directly, including wider device font metrics.
 do
   local savedAt=cache.at
   local measure=c.fonts.small.measure
   local midnight=start-(19*60+8)*60
   local _,_,iso=date(midnight)
   for _,weight in ipairs({0,13,15}) do
     if weight>0 then
       c.fonts.small.measure=function(_,text)
         local n=0
         for glyph in text:gmatch('.') do n=n+((glyph==':' or glyph=='.') and 4 or glyph=='1' and 9 or weight) end
         return n
       end
     end
     local test,expected,positions={},nil,{}
     local widest=0
     function test:text(x,y,t,o)
       local w=o.font:measure(t)
       assert(t==expected and x-w>=398 and x<=462 and o.align=='right',t)
       widest=max(widest,w)
       positions[y]=t
     end
     function test:polyline(pts)
       for i=1,#pts,2 do assert(pts[i]>=374 and pts[i]<=394) end
     end
     for i=0,1439 do
       cache.at=midnight+i*60
       expected=fmt('%02d:%02d',i//60,i%60)
       details(test,{rise=expected,set=expected},iso)
       for _,y in ipairs({296,318,340}) do assert(positions[y]==expected) end
     end
     print('1440 times, all 3 rows, max width',widest)
     c.fonts.small.measure=measure
   end
   cache.at=savedAt
 end
 cache.d.daily.sunrise[1]=false;cache.d.daily.sunset[1]='2026-12-25T99:99'
 assert(not render():find('08:13') and not render():find('15:18'))
 cache.d=clone(d)
 for i=-99,99 do
   cache.d.current.temperature_2m=i
   assert(render((i==-99 or i==99) and 'temp'..i or nil):find('Казань'))
 end
 assert(forecast(start+6*86400,'2026-12-31',19).rows[3] and not forecast(start+6*86400,'2026-12-31',19).rows[4])
 assert(not forecast(start+7*86400,'2027-01-01',19))
 now=start+86400;assert(render():find('25.12'))
 if not LOCK then
   S.period=180;now=slot;refresh(false);now=now+30;respond(nil)
   now=slot+900;refresh(false);now=now+2;respond(d)
   go('journal');render('journal-demo')
   store['history.json']=logged;render();assert(logPages==5)
   for i=2,5 do swipe('up');assert(part==i) end
   for i=4,1,-1 do press('up');assert(part==i) end
   for _,code in ipairs(langs) do
     S.lang=code
     for i=1,5 do part=i;render();assert(#lines==29) end
   end
   assert(logged==store['history.json'] and #requests==0)
 end
 print('All battery/solar/time combinations, temperatures, dates and history OK')
end

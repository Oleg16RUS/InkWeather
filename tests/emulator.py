"""Integration with inkemu 0.2.0. Run after tests/run.py. Optionally pass the wallpaper folder."""
from pathlib import Path
from tempfile import TemporaryDirectory
import json,shutil,sys,os
from inkemu import Emu
os.chdir(Path(__file__).resolve().parents[1])
out=Path('tests/out')
weather=json.loads((out/'forecast.json').read_text())['d']
weather['current']['weather_code']=73
weather['hourly']['weather_code'][19:30:2]=[73,73,3,2,0,0]
fields='temperature_2m,weather_code,wind_speed_10m,wind_direction_10m,is_day'
url='https://api.open-meteo.com/v1/forecast?latitude=55.7530&longitude=37.6200&timezone=auto&wind_speed_unit=ms&forecast_days=7&current='+fields+'&hourly='+fields+'&daily=temperature_2m_max,temperature_2m_min,sunrise,sunset'
def replay(ms,status=200):
    (net/'weather.body').write_text(json.dumps(weather))
    (net/'weather.json').write_text(json.dumps({'request':{'url':url,'method':'GET','body_sha256':None},
       'response':{'status':status,'body_file':'weather.body','headers':{},'delay_ms':ms}}))
def start(t,location):
    e=Emu('.',state_dir=root/location,fixtures_dir=net.parent,start_time='2026-12-25T'+t+':00+03:00',fresh=True)
    e.wait(500)
    return e
def screenshot(name):
    assert not e.errors and not e.warnings,(e.errors,e.warnings)
    e.save_shot(out/('emu-'+name+'.png'))
def logs():
    return json.loads((e.state_dir/'files/history.json').read_text())
with TemporaryDirectory() as tmp:
    root=Path(tmp);net=root/'fixtures/net';net.mkdir(parents=True)
    replay(200)
    e=start('19:08','primary')
    assert e.has_text('Нет') and e.has_text('На 7 дней') and logs()[0]['code']=='OK'
    screenshot('main')
    e.tap(230,750);screenshot('face')
    assert all(t['y']>200 for t in e.texts() if ':' in t['text'])
    assert e.raw_frame().convert('L').crop((0,560,480,800)).getextrema()==(255,255)
    e.tap(220,560);e.tap(120,365);screenshot('extra')
    e.tap(430,575);e.tap(340,750);screenshot('sun')
    assert e.has_text('15:18') and not e.has_text('19:08')
    e.tap(20,30);e.tap(430,575);e.tap(430,475);e.tap(340,750);screenshot('time')
    assert e.has_text('19:08') and not e.has_text('15:18')
    e.tap(20,30);e.tap(430,475);e.tap(80,750);e.tap(90,302);screenshot('offline')
    e.tap(80,750)
    if len(sys.argv)>1:
        pictures=sorted(Path(sys.argv[1]).glob('*.jpg'))
        assert len(pictures) >= 16, "Use a folder with at least 16 JPEGs for the scrolling test"
        pages = (len(pictures) + 8) // 8
        for p in pictures:
            shutil.copyfile(p,e.state_dir/'files'/p.name)
        e.tap(100,420);e.tap(80,405);screenshot('files')
        assert e.has_text(f'1 / {pages}') and e.has_text('Нет')
        assert not e.has_text('<') and not e.has_text('>')
        e.tap(444,390);assert e.has_text(f'1 / {pages}')
        e.swipe('up');screenshot('files2');assert e.has_text(f'2 / {pages}')
        e.key('down');assert e.has_text(f'3 / {pages}')
        e.key('up');assert e.has_text(f'2 / {pages}')
        e.swipe('down');assert e.has_text(f'1 / {pages}')
        e.tap(80,750);e.tap(80,750)
        for i,p in enumerate(pictures):
            e.tap(100,420);e.tap(80,405)
            if (i+1)%8==0:e.swipe('up')
            assert e.has_text(p.name),[i,p,e.texts()]
            e.tap(95,145+74*((i+1)%8))
            assert e.has_text(p.name) and not e.has_text('Не удалось')
            e.tap(90,750);e.tap(230,750)
            assert e.raw_frame().convert('L').crop((0,560,480,800)).getextrema()==(0,255),p
            e.tap(80,400)
        e.tap(100,420);e.tap(80,405)
        for i in range(pages-1): e.key('up');e.wait(300)
        e.tap(100,142);e.tap(100,750)
        assert e.has_text('Нет') and not e.warnings and not e.errors
        print(f'{len(pictures)} actual JPEGs loaded by emulator, then disabled')
    else:
        e.tap(100,420);e.tap(80,405);screenshot('files')
        e.tap(80,750);e.tap(80,750)
    for i in range(8):
        e.tap(170,550);e.tap(100,113+78*i)
        for y in [0,301,362,611,423,750]:
            if y:e.tap(110 if y!=750 else 220,y)
            assert not [r for r in e.texts() if '…' in r['text'] and '°' not in r['text']],(i,y,e.texts())
            if y:e.tap(100,750)
    assert not e.errors and not e.warnings
    print('InkEmu menus in all eight languages OK')
    e=start('20:45','delay')
    e.tap(200,245);e.tap(150,395);e.tap(100,480)
    replay(29000)
    e.lock();e.wait('980s')
    assert logs()[0]['code']=='INTERRUPTED'
    replay(200)
    e.wait('14m')
    assert e.has_text('21:15') and logs()[0]['next']['iso']=='2026-12-26T00:00:00+03:00'
    e.unlock();e.tap(80,609);screenshot('journal')
    assert e.has_text('Прервано') and e.has_text('Повторная попытка')
    print('29 second response interrupted on lock, retry 21:15, next 00:00')
    e=start('18:01','history')
    for n in range(35):
        e.tap(390,750);e.wait(500)
    assert len(logs())==30 and all(v['code']=='OK' for v in logs())
    e.tap(90,601);assert e.has_text('1 / 5')
    e.swipe('up');assert e.has_text('2 / 5')
    e.key('down');assert e.has_text('3 / 5')
    e.restart();e.wait(500);assert len(logs())==30
    assert not e.warnings and not e.errors,(e.warnings,e.errors)
    print('30 records in emulator, paging and persistence OK')

    weather['current']['time']='2026-12-25T00:00'
    weather['current']['temperature_2m']=-99
    weather['daily']['sunrise'][0]='2026-12-25T00:00'
    weather['daily']['sunset'][0]='2026-12-25T20:08'
    replay(200)
    e=start('00:00','midnight')
    e.tap(230,750);screenshot('midnight')
    for step in (0,1):
        times=[t for t in e.texts() if 280<t['y']<350]
        assert sorted(t['text'] for t in times)==['00:00','00:00','20:08'],times
        assert all(t['x']>=398 and t['x']+t['w']<=462 for t in times)
        if not step:
            e.tap(200,100);e.tap(100,480);e.lock();e.wait(200)
    print('Midnight time fits alongside -99 in preview and on lock')

    # Exercise the emulator's own font and alignment at every minute, including 00:00.
    e=start('00:00','day')
    files=e.state_dir/'files'
    settings={'lang':'ru','period':0,'step':1}
    (files/'settings.json').write_text(json.dumps(settings))
    e.restart()
    e.tap(230,750)
    assert e.has_text('00:00')
    widths={}
    # The next day is checked by tests/release.lua. Use each minute as a solar event here.
    sample=json.loads((files/'forecast.json').read_text())
    for minute in range(1440):
        time=f'{minute//60:02}:{minute%60:02}'
        sample['d']['daily']['sunrise'][0]='2026-12-25T'+time
        (files/'forecast.json').write_text(json.dumps(sample))
        e.restart();e.tap(230,750)
        entry=next(t for t in e.texts() if t['y']==286)
        assert entry['text']==time and entry['x']>=398 and entry['x']+entry['w']<=462,(time,entry)
        widths[time]=entry['w']
    assert not e.errors and not e.warnings
    print('InkEmu measured 1440 times, width at midnight',widths['00:00'],'max',max(widths.values()))

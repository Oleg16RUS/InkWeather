from pathlib import Path
import os,subprocess,sys
from PIL import ImageFont
os.chdir(Path(__file__).resolve().parents[1])
def run(*a):subprocess.run([sys.executable,*a],check=True)
run('build.py')
run('tools/check_const_loops.py','index.lua','lockscreen.lua')
Path('tests/out').mkdir(exist_ok=True)
symbols=set(Path('index.lua').read_text())
widths=[]
for size in [17,21,26]:
    f=ImageFont.truetype('DejaVuSans.ttf',size,layout_engine=ImageFont.Layout.BASIC)
    widths.append('{'+','.join('[%s]=%s'%(ord(c),round(f.getlength(c))) for c in sorted(symbols))+'}')
Path('tests/widths.lua').write_text('return {'+','.join(widths)+'}')
for script in ['index.lua','lockscreen.lua']:
    Path('tests/out/check.lua').write_text(Path(script).read_text()+'\n'+Path('tests/device.lua').read_text().replace('-- release tests here',Path('tests/release.lua').read_text()))
    run('tools/lua54.py','tests/out/check.lua')

# Compare emitted pixel coverage in the two entrypoints, including nighttime.
sys.path.insert(0,str(Path.cwd()))
from tools.weather import NAMES
from PIL import Image
for i,name in enumerate(NAMES,1):
    for folder,x,y,w,h in [('large',124,271,120,108),('hourly/png',23,472,52,46)]:
        with Image.open(Path('assets')/folder/(name+'.png')) as im:
            expected=im.convert('L').tobytes()
        for mode in ('locked','preview'):
            actual=bytearray([255])*(w*h)
            for record in Path(f'tests/out/{mode}-{i}.txt').read_text().splitlines():
                op,*values=record.split('\t')
                if op!='rect':continue
                a,b,r,t,color,radius,border=map(int,values)
                if x<=a<x+w and y<=b<y+h:
                    assert color==15 and radius==border==0 and a+r<=x+w and b+t<=y+h
                    for row in range(b-y,b-y+t):
                        at=row*w+a-x
                        actual[at:at+r]=bytes(r)
            assert actual==expected,(mode,name,folder)
print('All 26 native icons match the PNG originals in both entrypoints.')

for mode in ('locked','preview'):
    for idx in range(1,14):
        rows=Path(f'tests/out/{mode}-{idx}.txt').read_text().splitlines()
        for x in range(125,430,76):
            assert f'line\t{x+5}\t452\t{x+18}\t452\t15\t1' in rows
            for z in [x+5,x+13]:
                mask=set()
                for r in rows:
                    if not r.startswith('rect\t'): continue
                    a,b,w,h,*_=map(int,r.split('\t')[1:])
                    if z<=a<z+6 and 442<=b<450:
                        mask.update((u-z,v-442) for u in range(a,a+w) for v in range(b,b+h))
                assert len(mask)==28 and all((5-u,7-v) in mask for u,v in mask)
                assert (0,0) not in mask and (2,4) not in mask
print('Underlines and minute zeroes OK')

for n in (1,2):
    rows=Path(f'tests/out/preset{n}.txt').read_text().splitlines()
    assert [r for r in rows if r.startswith('circle\t444\t')]==[
      f'circle\t444\t{y}\t7\t15\t{0 if i==n else 2}' for i,y in enumerate((390,418),1)]
    assert 'line\t20\t404\t422\t404\t15\t1' in rows
    assert 'rect\t220\t722\t238\t56\t15\t11\t2' in rows
    assert 'text\t339\t750\t1\t15\t1\tcenter\tНайти город' in rows
for p in Path('tests/out').glob('*.txt'):
    for row in p.read_text().splitlines():
        a=row.split('\t')
        if a[0]=='text' and a[2]=='750':
            assert a[3:7]==['1','15','1','center'],(p,row)
        if a[0]=='rect' and a[2]=='722' and a[4]=='56':
            assert a[5:]==['15','11','2'],(p,row)
print('Both city page markers and shared footer styling OK')

for pct,fill in [(0,0),(1,1),(50,13),(72,18),(100,25)]:
    frame='example-ru' if pct==72 else 'battery-'+str(pct)
    rows=Path('tests/out/'+frame+'.txt').read_text().splitlines()
    assert [int(r.split()[3]) for r in rows if r.startswith('rect\t427\t34\t')]==([fill] if fill else [])
print('Battery level and fill OK')

import json
records=json.loads(Path('tests/out/history.json').read_text())
assert len(records)==30 and records[0]['code']=='OK' and records[0]['error'] is None
assert records[1]['http'] is None and records[1]['cacheSaved'] is None
for r in records:
    assert r.keys()==records[0].keys()
    assert r['started']['iso'].endswith('+03:00')
for path in Path('tests/out').glob('details-*.txt'):
    rows=[row.split('\t') for row in path.read_text().splitlines() if row.startswith('text\t')]
    assert not any(int(r[1])<170 and int(r[2])<90 for r in rows)
    details={int(r[2]):r[-1] for r in rows if r[1]=='454'}
    expected={}
    if '-time' in path.stem: expected[340]='19:08'
    if '-sun' in path.stem:
        y=318 if expected else 340
        expected.update({y-22:'08:13',y:'15:18'})
    assert details==expected,(path,details)
assert len(list(Path('tests/out').glob('details-*.txt')))==12
print('JSON nulls and fixed bottom edge for all 12 layouts OK')

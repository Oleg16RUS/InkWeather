"""Generate two self-contained entry scripts from shared Lua and SVG-derived paths."""
from pathlib import Path
import json, os, re, math
from tools.pack import pack
from tools.weather import icons
from tools.locales import translations
os.chdir(Path(__file__).resolve().parent)

def flatten(path):
    tokens=iter(re.findall(r'[MLHVQCZ]|-?\d+(?:\.\d+)?',path))
    groups=[]
    def point():return float(next(tokens)),float(next(tokens))
    for cmd in tokens:
        if cmd=='M':
            line=[point()];groups.append(line)
        elif cmd=='L':line.append(point())
        elif cmd=='H':line.append((float(next(tokens)),line[-1][1]))
        elif cmd=='V':line.append((line[-1][0],float(next(tokens))))
        elif cmd=='Z':line.append(line[0])
        else:
            curve=[line[-1]]+[point() for i in range(2 if cmd=='Q' else 3)]
            n=max(3,math.ceil(sum(math.dist(p,q) for p,q in zip(curve,curve[1:]))/5))
            for i in range(1,n+1):
                a=curve;t=i/n
                while len(a)>1:a=[(x+(u-x)*t,y+(v-y)*t) for (x,y),(u,v) in zip(a,a[1:])]
                line.append(a[0])
    assert all(2<=len(g)<=128 for g in groups)
    return '{'+','.join('{'+','.join(str(round(c)) for pt in g for c in pt)+'}' for g in groups)+'}'
p=json.loads(Path('assets/paths.json').read_text())
art='local paths={'+',\n'.join(k+'='+flatten(v) for k,v in p.items())+'}\n'
art+=icons()
m=json.loads(Path('manifest.json').read_text())
def read(name):return Path('src/'+name+'.lua').read_text()+'\n'
code={}
for lock in [False,True]:
    name=m['lockscreen']['entry'] if lock else m['entry']
    lua='local LOCK='+str(lock).lower()+'\n'+read('common')+read("updates")+art+read('face')+(read('lock') if lock else read('menu').replace('-- pages included here',read('pages')))
    lua=translations(lua)+lua
    code[name]=lua.encode()
    Path(name).write_bytes(code[name])
    print(name,len(code[name]))
out=Path('InkWeather-v'+m['version']+'.xtapp')
pack(code,m,'assets/icon.png',out)
print(out,out.stat().st_size)

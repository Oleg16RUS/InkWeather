"""Pack exact 1-bit artwork as disjoint, filled rectangles for InkApp."""
from pathlib import Path
from PIL import Image
import re
NAMES=('clear','partly-cloudy','cloudy','fog','drizzle','rain','snow',
       'thunderstorm','freezing-rain','showers','hail','clear-night','partly-cloudy-night')

def runs(plane):
    rects=[]
    active={}
    for y,row in enumerate(plane):
        current={}
        for m in re.finditer(b'\x00+',row):
            a,b=m.span()
            if (a,b) in active:
                r=active[a,b]
                r[3]+=1
            else:
                r=[a,y,b-a,1]
                rects.append(r)
            current[a,b]=r
        active=current
    return rects

def encode(filename,w,h):
    with Image.open(filename) as im:
        assert im.size==(w,h)
        pixels=im.convert('L').tobytes()
    assert set(pixels)=={0,255}
    rows=runs([pixels[y*w:(y+1)*w] for y in range(h)])
    cols=[[x,y,a,b] for y,x,b,a in runs([pixels[x::w] for x in range(w)])]
    rects=min(rows,cols,key=len)
    # Verify an exact, non-overlapping cover of all black pixels.
    check=bytearray([255])*(w*h)
    for x,y,a,b in rects:
        assert 0<=x<x+a<=w and 0<=y<y+b<=h
        for j in range(y,y+b):
            for i in range(x,x+a):
                assert check[j*w+i]==255
                check[j*w+i]=0
    assert check==pixels
    # Bias the bytes so the common values stay printable in Lua source.
    def literal(v):
        b=v+35
        return chr(b) if b<127 and b!=92 else '\\%03d'%b
    return len(rects), '"'+''.join(literal(v) for r in rects for v in r)+'"'

def icons():
    out=''
    for var,folder,w,h in [('currentIcons','large',120,108),('hourlyIcons','hourly/png',52,46)]:
        items=[encode(Path('assets')/folder/(name+'.png'),w,h) for name in NAMES]
        out+='local '+var+'={\n'+',\n'.join(item for _,item in items)+'\n}\n'
        print(var,'rectangles per icon:',[n for n,_ in items])
    return out

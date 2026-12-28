#!/usr/bin/env python3
"""Check loop-variable const semantics using Lua 5.4 explicit <const> locals.

The device rejects writes to loop control variables. Some desktop Lua versions
allow them. Transform each for header for compile-only checking, with unique
hidden variables and explicitly const aliases. Source packages are not modified.
"""
import argparse, re, subprocess, tempfile, sys
from pathlib import Path
from ctypes.util import find_library
TOKEN=re.compile(r'--(?:\[(=*)\[.*?\]\1\]|[^\n]*)|\[(=*)\[.*?\]\2\]|"(?:\\.|[^"\\])*"|\'(?:\\.|[^\'\\])*\'|[A-Za-z_]\w*|[^\s]', re.DOTALL)
def transform(source):
    tokens=[m for m in TOKEN.finditer(source) if not m.group().startswith('--')]
    changes=[]; number=0
    for i,m in enumerate(tokens):
        if m.group()!='for':continue
        j=i+1; names=[]
        while j<len(tokens) and re.fullmatch(r'[A-Za-z_]\w*',tokens[j].group()):
            names.append(tokens[j]);j+=1
            if j<len(tokens) and tokens[j].group()==',':j+=1
            else:break
        if not names or j>=len(tokens) or tokens[j].group() not in ('in','='):
            raise ValueError(f'Cannot parse for loop at offset {m.start()}')
        depth=0
        while j<len(tokens):
            t=tokens[j].group()
            if t=='function':raise ValueError('Function literal in a loop initializer needs separate checking')
            if t in ('(', '[','{'):depth+=1
            elif t in (')',']','}'):depth-=1
            elif t=='do' and depth==0:break
            j+=1
        if j==len(tokens):raise ValueError('Unterminated for initializer')
        number+=1
        hidden=[f'__opds_const_loop_{number}_{k}' for k in range(len(names))]
        aliases=', '.join(f'{name.group()} <const>' for name in names)
        for name,generated in zip(names,hidden):
            if generated in source:raise ValueError('Hidden variable collision')
            changes.append((name.start(),name.end(),generated))
        changes.append((tokens[j].end(),tokens[j].end(),' local '+aliases+' = '+', '.join(hidden)+'; '))
    for start,end,replacement in sorted(changes,reverse=True):
        source=source[:start]+replacement+source[end:]
    if not number:raise ValueError('Expected source with for loops')
    return source,number

def check(path):
    if not find_library('lua5.4'):
        raise RuntimeError('Install liblua5.4 for explicit const-loop validation')
    source=Path(path).read_text(encoding='utf-8')
    strict,count=transform(source)
    with tempfile.TemporaryDirectory() as d:
        d=Path(d); (d/'check.lua').write_text("assert(loadfile(arg[1]))\n")
        (d/'const-loops.lua').write_text(strict,encoding='utf-8')
        r=subprocess.run([sys.executable,str(Path(__file__).with_name('lua54.py')),str(d/'check.lua'),str(d/'const-loops.lua')],capture_output=True,text=True)
        if r.returncode:
            raise RuntimeError(r.stderr.strip())
    print(f'{Path(path).parent.name}: {count} loops, const-variable compile check: OK')
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('source',nargs='+')
    for f in p.parse_args().source:check(f)

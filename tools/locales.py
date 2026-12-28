"""Generate Lua strings, leaving settings-only translations out of the sleep script."""
import json,re
from pathlib import Path

def translations(source):
    rows=[line.split('|') for line in Path('src/messages.txt').read_text(encoding='utf-8').splitlines()]
    langs=rows[0][1:]
    assert langs==['ru','en','de','fr','es','it','pt','zh']
    required=set(re.findall(r"tr\('([A-Za-z0-9]+)'\)",source))
    required.update('c'+str(i) for i in range(1,17))
    required.update('w'+str(i) for i in range(1,12))
    required.update('day'+str(i) for i in range(1,8))
    if 'local function menu(' in source:
        required.update(('native','exit','refresh','preview'))
        required.update('days'+str(i) for i in [1,3,5,7])
        required.update(x+str(i) for i in range(1,4) for x in ('mode','note'))
    out=['local langs={'+','.join(map(json.dumps,langs))+'}','local words={']
    seen=set()
    for key,*values in rows[1:]:
        assert key not in seen and len(values)==len(langs) and all(v.strip() for v in values),key
        seen.add(key)
        if key in required:
            out.append(key+'={'+','.join(json.dumps(s,ensure_ascii=False) for s in values)+'},')
    assert required<=seen,required-seen
    return '\n'.join(out)+'}\n'

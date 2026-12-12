"""从指定的 china-laws 本地快照生成中国大陆地方性法规候选目录。"""
import base64, csv, json, re, sys, hashlib, datetime
from pathlib import Path
from collections import Counter, defaultdict
from urllib.parse import unquote

ROOT = Path(__file__).resolve().parents[1]
PROVINCES = "北京市 天津市 河北省 山西省 内蒙古自治区 辽宁省 吉林省 黑龙江省 上海市 江苏省 浙江省 安徽省 福建省 江西省 山东省 河南省 湖北省 湖南省 广东省 广西壮族自治区 海南省 重庆市 四川省 贵州省 云南省 西藏自治区 陕西省 甘肃省 青海省 宁夏回族自治区 新疆维吾尔自治区".split()
FIRST = "北京市 上海市 重庆市 天津市 江苏省 浙江省".split()
ORDER = FIRST + [p for p in PROVINCES if p not in FIRST]
CODES = dict(enumerate(PROVINCES,17))
NUM = '零一二三四五六七八九'
def cn(x):
    if x < 10: return NUM[x]
    if x < 100: return (NUM[x//10] if x>=20 else '') + '十' + (NUM[x%10] if x%10 else '')
    b,y = divmod(x,100)
    return NUM[b]+'百'+(('零' if y<10 else '一' if y<20 else '')+cn(y) if y else '')
ORDERED = {cn(i):i for i in range(1,1000)}
BASE_LABEL = re.compile(r'(?m)^[ \t>*\u3000\ufeff#\u200b]*第[ \t\u3000]*([零一二三四五六七八九十百 \t\u3000]+?)条(?!之)')
LABEL = re.compile(r'(?m)^[ \t>*\u3000\ufeff#\u200b\u00a0\ue004]*第[ \t\u3000]*([零一二三四五六七八九十百 \t\u3000]+?)条(?!之)')
# 这四份已核对的快照，部分条号前使用不换行空格或私用区排版字符。
# 保留其他待核快照的排除状态，避免仅因放宽空白匹配就扩大统计范围。
CHECKED_LAYOUTS = {
    'ff8080816eb1afb8016eba96f55868ac', '4028abcc612777930161288213443b2f',
    '4028abcc6127779301612842311b01b4', 'ff8081817fbb5c82017fd50637634907',
}

def inventory_marks(key, text):
    marks = list((LABEL if key in CHECKED_LAYOUTS else BASE_LABEL).finditer(text))
    # 多条共用一行的文档若只识别出第一条，不作为单条法规登记。
    if len(marks) == 1 and re.search('第二条',text[marks[0].end():]):
        return []
    return marks
BEGINS = re.compile(r'本(?:条例|规定|办法|规则)自(\d{4})年(\d{1,2})月(\d{1,2})日起施行。')
def region(r):
    return re.split('人大|人民代表大会',r['zdjgName'])[0].strip()
def make(root):
    index=(root/'new_list.json').read_bytes()
    assert hashlib.sha256(index).hexdigest()=='88fb87da090cf2d2c15f166e1c4c8a019cd441396c27cbb67c583c131585a7e6'
    rows=[r for r in json.loads(index)['rows'] if r['flfgCodeId']==230 and r['flxz']=='地方法规' and r['sxx']==3 and region(r)!='莱芜市']
    mapping={region(r):CODES[r['zdjgCodeId']//10] for r in rows if r['zdjgCodeId']!=9999}
    mapping['黔东南苗族侗族自治州']='贵州省'
    selected={}
    for r in sorted(rows,key=lambda x:(x['gbrq'] or '',x['bbbs'])):
        office=region(r)
        key=(mapping[office],office,r['title'].strip())
        selected[key]=r
    # 苏州三件的废止依据见 SCOPE.md。
    for title in ('苏州市渔业管理条例','苏州市有线电视条例','苏州市经济开发区管理条例'):
        selected.pop(('江苏省','苏州市',title))
    ids={r['bbbs'] for r in selected.values()}
    counts,starts={},{}
    for f in sorted((root/'markdown'/'地方性法规').rglob('*.md')):
        s=f.read_text()
        match=re.search(r'^id: "([^"]+)"',s[:1000],re.M)
        if not match: continue
        key=base64.b64decode(unquote(match[1])).decode()
        if key not in ids: continue
        tags=inventory_marks(key,s)
        ns=[ORDERED.get(''.join(m[1].split()),0) for m in tags]
        # 逐一核对 1..N，避免将条内引用或目录重复计入。
        if not ns or ns != list(range(1,len(ns)+1)): continue
        counts[key]=len(ns)
        tail=re.sub(r'[\s*\u200b\ufeff>]','',s[tags[-1].end():])
        m=BEGINS.match(tail)
        if m and (not tail[m.end():].strip('─—-0123456789') or key=='ff808181a1440cda01a18540f8a02eb1'):
            date=datetime.date(*map(int,m.groups()))
            starts[key]=(date.isoformat(), '第'+cn(len(ns))+'条　'+(tail if key=='ff808181a1440cda01a18540f8a02eb1' else m[0]))
    selection=defaultdict(list)
    with (ROOT/'data/inventory.csv').open('w',newline='') as out:
        w=csv.writer(out,lineterminator='\n')
        w.writerow(['省级地区','制定地区','法规','公布日期','施行日期','连续条号数','国家库ID'])
        for (province,office,title),r in sorted(selected.items()):
            i=r['bbbs']
            w.writerow([province,office,title,r['gbrq'],r['sxrq'],counts.get(i,''),i])
            if office==province or i not in starts: continue
            day,text=starts[i]
            if day!=r['sxrq'] or not r['gbrq'] or r['gbrq']>day or day>'2026-12-09':continue
            selection[office].append((day, title, i, text))
    missing=set(mapping)-set(PROVINCES)-set(selection)
    print('原记录',len(rows),'去重',len(selected),'可计',len(counts),'合计',sum(counts.values()),'市州',len(selection),'缺少',missing)
    starts={city:max(cases) for city,cases in sorted(selection.items())}
    with (ROOT/'data/commencement.csv').open('w',newline='') as out:
        w=csv.writer(out,lineterminator='\n')
        w.writerow(['制定地区','国家库ID','施行日','末条原文'])
        for city,(day,title,i,text) in starts.items():w.writerow([city,i,day,text])
if __name__=='__main__':
    make(Path(sys.argv[1]))

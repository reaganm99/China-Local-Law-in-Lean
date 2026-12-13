"""逐年重复的指定月、日和活动周。只识别明确标出的公历月日，外部核实活动、属地和周界。"""
import re
from datetime import date
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from check_amounts import number
from index import cn
LABEL={'month':'逐年活动月份核对','day':'逐年活动日期核对','week':'逐年活动所在周核对','nth':'逐年活动指定周核对'}
KINDS=set(LABEL.values())
N=r'[0-9一二三四五六七八九十零]{1,3}'
FORM=re.compile('(?:每年的?|[^；，。]{2,27}为每年的?|[^；。]{2,42}，(?:设立|确定|将)?每年的?)('+N+')月(?:('+N+')日)?(.*)')
OMIT=re.compile('农历|阴历|闰月|传统节日|初一|前后|每月|最后|月底|期间[内的]|工作日|截止|以前|月底前|内为|日前|月前|月后|日后|或者|；|：|例外|除外|如有|时限|起止|[^，。]至[^，。]|救助|禁用|未按|安防|军事|战备|防空|防范技术|消防|警用|武装|化验|疾病|传染|生物|医学|军|安检|试验|刑事|危险|应急|安保|化学|作战|武器|侦查|枪|暴力|技术操作|袭击|进攻|自杀|药品|疫情|毒品|检疫|养殖|射击|事故|管制|安全生产|恐怖|监视|爆破|[{}\\#*"<>]|不适用|另有|如果')
def parse(q):
    if not 7<=len(q)<=238 or not q.endswith('。') or q.count('。')!=1 or q.count('每年')!=1:return
    if any(p.search(q) for p in (STOP,UNSAFE,OMIT)):return
    m=FORM.fullmatch(q[:-1])
    if not m:return
    month,day,tail=m.groups('')
    if any(not z.isdecimal() and not re.fullmatch('[一二三四五六七八九十]{1,3}',z) for z in (month,day) if z):return
    mm=number(month);dd=number(day) if day else 0
    try:date(2000,mm,dd or 1)
    except ValueError:return
    if day and not dd:return
    if any(z and not z.isdecimal() and cn(num)!=z for z,num in [(month,mm),(day,dd)]):return
    if not tail and '为每年' not in q:return
    if re.search('、|[0-9一二三四五六七八九十]+月|每周|星期|例外|法定节假|双休日|假期|[^，。]节前|自.*日起|为期|日内|月内|周内',tail.split('，')[0]):return
    nth=0
    if day:
        w=re.fullmatch('(?:的)?(?:“[^”]{1,21}”|[一-龥]{2,17})?所在(?:的)?(?:一)?周(.*)',tail)
        if w:
            mode='week';tail=w[1]
        else:mode='day'
    else:
        w=re.fullmatch('(?:的)?第([一二三四五1-5])(?:个)?周(.*)',tail)
        if w:
            mode='nth';nth=number(w[1]);tail=w[2]
        else:mode='month'
    if '为每年' in q and not tail:pass
    else:
        if not re.match('(?:为|是|定为|确定为|设为|作为|被确定为|设立为|确定为|规定为).{2,57}',tail):return
        title=tail.split('，')[0].strip('”')
        if mode=='month' and not title.endswith(('月','月份')):return
        if mode=='day' and not title.endswith(('日','节')):return
        if mode in ('week','nth') and not title.endswith(('周','星期')):return
    return LABEL[mode],mode,mm,dd,nth
def select(text):
    if '每年' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '每年' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(r[2:])]
INTRO='''import LocalLaw.AnnualEvents

/- 仅核对句中首个“每年”直接指定的公历活动时段。属地、年份、活动名称以及当地周界先行核实。
输入日序以该年指定月一日为零，允许活动周跨月。未给出必要的周界数据时保留未知。
测试使用 2024 年，示例指定日位于一周的第三天，示例第一周从月初开始。其他工作要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AnnualEvents

'''

def render_clause(tag,kind,quote):
    from calendar import monthrange
    typ,mode,m,d,n=parse(quote)
    assert typ==kind
    if mode=='day':a,b=d-1,d
    elif mode=='month':a,b=0,monthrange(2024,m)[1]
    elif mode=='week':a,b=d-3,d+4
    else:a,b=(n-1)*7,n*7
    x='none' if mode=='nth' else 'some true'
    y='none' if mode=='week' else 'some true'
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", .{mode}, {m}, {d}, {n}⟩
theorem rule_{tag} (c : Calendar) (offset : Int) :
    within check_{tag} c offset = some true ↔
      ∃ a b, window check_{tag} c = some (a, b) ∧ a ≤ offset ∧ offset < b :=
  within_iff check_{tag} c offset
example : tests check_{tag} ({a}) {b} =
    [some false, some true, some true, some false, none, {x}, {y}, {y}] := by rfl'''

"""按连续的（一）（二）核对清单前两项，保留各项自身的条件和例外。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

HEAD=re.compile(r'([^。；：]{2,140})：（一）([^。；：]{2,165})；（二）([^。；：]{2,165})[；。]')
UNSAFE=re.compile(r'[\\/#*|\x00-\x1f"<>]|任选|选择其中|下列之一|以下之一|情形之一|其中之一|条件之一|行为之一|至少一|二者之一|统一解释|之一[，：]|（[一二三四五六七八九十0-9]+）')
NEED=re.compile(r'(?:应当|必须|须)(?:[^，。；：]{0,52})(?:履行|符合|遵守|提交|具备|遵循|执行|载明|包括|提供|报送|登记|开展|做好|注明|审查|检查|说明|列明|明确|公示|记载|公布|落实|承担|采取|包含|记明|告知|查明|记录|标明|公开|建立|核实)(?:下列|以下|如下|这些)?(?:[一-龥]{0,13})$')
BAN=re.compile(r'(?:禁止|不得有|严禁)[^，。；：]{0,32}(?:下列|以下)[^，。；：]{0,8}行为$')
LIST=re.compile(r'(?:包括|包含|分为|主要是|包括下列内容|包括以下内容|含有|主要职责是|主要职责|职责是|工作职责|具体职责|职责包括|职权是|主要职权|下列职责|以下职责|下列职权|以下职权|下列权利|以下权利|下列义务|以下义务|主要内容是|主要内容|范围是|范围包括|具体内容是|包括下列(?:[一-龥]{1,8})|包括以下(?:[一-龥]{1,8}))$')
K={'must':'列举前两项分别核对','ban':'列举前两项禁止核对','member':'列举前两项归类核对'}
KINDS=set(K.values())
def parse(q):
    m=HEAD.fullmatch(q)
    if not m:return
    pre,a,b=m.groups()
    if UNSAFE.search(pre+a+b) or a==b or pre.count('，')>4:return
    if any(t.count(o)!=t.count(c) for t in (pre,a,b) for o,c in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    if re.search(r'可以|不必|不应|无须|不包括|不包含|不需|毋须|无需|免于|不予|例外|不适用|外的|不属于|不用|不得不|违反|不履行|有权选择|根据需要|分别按照|选择|是否|决定是否|不符合|不具备|或者是',pre):return
    if BAN.search(pre):mode='ban'
    elif re.search(r'不得|禁止|严禁',pre):return
    elif NEED.search(pre) and not re.search(r'提出|选择|酌情|[^履]行使|按需|视情况|之一|适当|程序|有权|决定|规定下列|作出下列|予以|分别|对应|处理|可以|任意',pre):
        if re.search('之一|或者$|或$|必要时|可不',a+b):return
        mode='must'
    elif LIST.search(pre):mode='member'
    else:return
    return K[mode],pre,a,b,mode

def select(text):
    if '（二）' not in text or '（一）' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1150 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for m in re.finditer(r'(?:^|[。；])('+HEAD.pattern+r')',x):
        q=m[1]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:4]))]

INTRO='''import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

'''

def render_clause(tag,kind,quote):
    label,pre,a,b,mode=parse(quote)
    assert kind==label
    pos,neg={'ban':('.prohibited','.clear'),'member':('.listed','.noMatch'),
             'must':('.fulfilled','.missing')}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", .{mode}, "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence) (i : Position) :
    review check_{tag} e i = {pos} ↔
    e.applies check_{tag} i (words check_{tag} i) = .yes ∧
    e.fact check_{tag} i (words check_{tag} i) = .yes :=
  positive_iff check_{tag} e i
example : tests check_{tag} =
    [{pos}, {neg}, {neg}, {pos}, .pending, {pos}, {pos}, .pending,
     .outside, {neg}, {neg}, .outside, .pending, {neg}, {neg}, .pending] := by rfl'''

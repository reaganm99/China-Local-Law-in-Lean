"""明示成对的立法或工作原则，分开核对两端和原文指定的关系。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from assigned_offices import options

KINDS={'并重原则与两端核对','协同原则与两端核对'}
LINKS={'相结合':'combine','相协调':'coordinate','相统一':'unify','并重':'equalWeight',
       '相配合':'cooperate','相衔接':'connect','相适应':'adapt','相融合':'integrate',
       '相一致':'consistent','有机结合':'organic','相促进':'promote','互相促进':'promote',
       '相互促进':'promote','相互结合':'combine','相辅相成':'complement','紧密结合':'close'}
INTRODUCE=['坚持','遵循','贯彻','实行','按照','本着','遵守','遵照']
RULE=re.compile(r'([^。；：]{0,96}?)'+options(INTRODUCE)+r'([^，。；：]{4,132}?)(的原则|原则|的方针|方针)?[，。；]')
PAIR=re.compile(r'([^、，。；：]{2,32}?)(与|和|同)([^、，。；：]{2,32}?)'+options(LINKS))
BLOCK=re.compile('不得|不应|不再|没有|不能|不需要|在于|未按照|未按|不符|以下|违反|是否|不坚持|不遵循|不是|不遵守|或者|不与|无须|无需|应避免|应防止|禁止|所称|防止|杜绝|下列|不予|例外|之一|另有|除外|执行的|要求其|建议|检查|督促|[{};:/]|法律责任|军人|民兵|军事|安检|生物|武器|治安|安全防范|安全检查|军用|网络安全|刑事|医疗|医学|防疫|监控|毒品|传染|应急|涉密|武装|警务|消防|侦查|执法设备|药品|农业技术|试剂|生物|疫苗|[（(][一二三四五六七八九十0-9]+[）)]')
BAD_SIDE=re.compile('以及|或者|相结|结合|相配合|相统一|协调|并重|相协调|相关联|相衔接|相适应|融合|一致|相辅|下列|同一|共同|[与和、，/]|^在|^以|^从|^的|^但|^对|^和|^要|^将|^按|^同|^及|^且|^其|^由|^依照|等$|以及$|同$|[，的也与和及又、应将把]$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or STOP.search(q) or BLOCK.search(q):return
    lead,verb,series,tail=m.groups('')
    if lead.endswith(('如','除','不','在','按照','或者','与','并非','反对','违背','推行','是否','要求','原则上','可以','有权','未','应避免')):return
    if not tail and verb in ('本着','遵照','按照'):return
    items=series.split('、')
    if not all(items) or len(items)>10:return
    if any(t.count(a)!=t.count(b) for t in items+[lead] for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    for j,item in enumerate(items):
        z=PAIR.fullmatch(item)
        if not z:continue
        a,connector,b,link=z.groups()
        if a==b or BAD_SIDE.search(a) or BAD_SIDE.search(b):continue
        if a.endswith(('协','共','认','联','合','趋','一','赞','相','不')) and connector=='同':continue
        if connector=='同' and re.search('为|等|合|共|相|协|认',a+b):continue
        if re.search('[同]|《|》|[0-9]|与|和',a+b):continue
        if re.search('强化|落实|发展的|坚持|遵守|按照|实行|必须|应当|的原则|这种|原则上|确定|保障其|做到|贯彻|并且|本着|其中|实行|相辅相成|把|鼓励|促进其',a+b):continue
        label='并重原则与两端核对' if link=='并重' else '协同原则与两端核对'
        return label,lead,verb,series,tail,j,a,connector,b,link

def select(text):
    if not any(p in text for p in LINKS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for s in re.findall('[^。；]+[。；]',x):
        m=RULE.match(s)
        if not m or x.count(m[0])!=1:continue
        q=m[0];info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:5]))+[info[5]+1]+list(map(len,info[6:]))]

INTRO='''import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

'''

def render_clause(tag,kind,quote):
    label,lead,verb,series,tail,j,a,connector,b,link=parse(quote)
    assert label==kind
    typ=LINKS[link]
    types=['combine','coordinate','unify','equalWeight','cooperate','connect','adapt','integrate',
           'consistent','organic','promote','complement','close']
    probes=', '.join('.matched' if t==typ else '.mismatch' for t in types)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+verb}", "{a}", "{b}", .{typ}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, {probes}] := by rfl'''

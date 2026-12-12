"""只核对“由甲或者乙……”明列的两个承办候选。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from assigned_offices import ROLES,STEPS,STOP,options

W=r'[^。，；：由、]{0,39}?'
OFF=options(ROLES)
ACT=options([*STEPS,'给予','进行','予以','按照','依照','根据','依据','报批','审定','责成','会同','统一','撤职','处分','依法','另行','责令','审议','委托','负责','按'])
RULE=re.compile(r'([^。；：由]{0,116})由('+W+OFF+r')(或者|或)('+W+OFF+r')('+ACT+r'[^。，；：]{0,90})[，；。]')
K={'机关承办候选逐项核对','会议承办候选逐项核对'}
KINDS=K
FORBID=re.compile(r'应当|必须|不得|可以|或者|或|以及|确定|批准|建议|原因|提交|提名|依照|按照|经办|组织的|召集|征询|委托|报|申请|交付|依照|通知|处理|授予|召开|推荐|拟订|认定|研究|出席|确定|其他|会同|责成|督促|选派|提出|人员|承担|指定|分管|讨论|指派|委派|有管辖权的其他|担任|组成|作出|授权|有关的|决定|并|人提出|反映|查处|签发|要求|审核|审议|指示|机关的|主管的|交给|同意|责令|负责|组织实施|管理的|设立|联系|向|签署|接受|行政处分的|派驻|查明|调查|约定|邀请|代为|转交|受理|确认|依法')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or STOP.search(q):return
    context,a,r1,join,b,r2,action,head=m.groups()
    if a==b or any(FORBID.search(t) for t in (a,b)):return
    if context.endswith(('通过','自','原','未','以','除','不','是','可','其他','不必','需经','决定','规定','未能','是否','包括')):return
    if re.search('是否|拒绝|未经|可以不|不能|不予|不应|不由|不必|无需|选择|免于|另行规定|不再|决定|要求|认为|拟由|违反.*的除外',context):return
    if any(t.count(l)!=t.count(r) for t in (context,a,b,action) for l,r in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if any(w in action for w in ('应当','不得','或者','可以','负责的','负责人','应由','的机关','同意后','批准后','通过后','组织的','执行的','确定的','指定的','规定的','作出的','提出的','决定的','认定的','发布的','制定的','选举的','或者由','有关部门的','的单位','以及','之一','按照下列')):return
    if action.endswith(('时','后','内','之前','前','和','或者','期间','的','为','条件','情形','方式','进行','经费')):return
    if action.startswith(('组织者','组织机构','召集人','授予的','批准的','负责同志','指定','委托','管理人','责令其在规定期限内')):return
    if head in ('依法','依照','按照','按','根据','依据','统一','予以','另行','给予','会同','组织','负责','提请','申请','报经','报送','进行','责令','提出') and (len(action)<len(head)+2 or action.endswith(('根据','依法','办法','规定','程序','权限','分工','职责','有关部门','标准'))):return
    if a.startswith(('或者','和','及','与','以','请','按','依据','根据','在','具有下列','经下列')) or b.startswith(('由','是','属于','应','视为','交')):return
    if any(len(x)>31 or x.count('政府')>1 or x.count('部门')>1 for x in (a,b)):return
    return ('会议承办候选逐项核对' if r1=='会议' or r2=='会议' else '机关承办候选逐项核对'),context,a,join,b,action

def select(text):
    if '由' not in text or '或' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1000 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

'''

def render_clause(tag,kind,quote):
    label,ctx,a,join,b,action=parse(quote)
    assert label==kind and a!=b
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", "{a}", "{b}", "{action}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .found ↔ (e check_{tag}).applicable = .yes ∧
      (documented check_{tag} e check_{tag}.first ∨ documented check_{tag} e check_{tag}.second) :=
  found_iff check_{tag} e
example : tests check_{tag} =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl'''

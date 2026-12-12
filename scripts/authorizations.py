"""把许可或权利的完整分句与另列的条件、方式和依据分别核对。"""
import re
from conditional import SKIP,FILTER,AVOID,STOP,ACTOR,BAD_PREFIX
from branches import EXTRA
from permissions import LIMIT
from measures import BAD
from catalogues import BAD as HAZARDS
KINDS={'行使条件与依据','行使条件与方式','行使条件与完整事项','许可条件与依据','许可条件与方式','许可条件与完整事项'}
SENTENCE=re.compile(r'([^。；：！？]{0,125}?)(可以|有权)([^。；：！？]{4,144})[。；]')
BASIS=re.compile(r'^((?:根据|按照|依照|依据|结合)[^，。；：！？]{2,62}(?:情况|需要|实际|需求|状况|要求|特点|规定|程序|条件|政策|权限|分工|标准|依据|职责|计划|方案|规划|水平|结果|意见|建议|能力|进度|规模|数量|变化|安排|任务|原则))，(.{3,})')
WAY=re.compile(r'^((?:通过|以|采取|采用)[^，。；：！？]{2,68}(?:方式|手段|形式|渠道|途径|措施|办法))，(.{3,})')
REJECT=re.compile(r'其他情形|前条|参照|不受|申请人应|可以不|有权机关|有权部门|有权单位|有权机构|享有权|所有权|经营权|占有权|持有权|如有|属于下列|之一|罚款|处以|没收|处罚|说明理由|予以处分|不再|情形的除外|应予|应由|应在|另行|允许|不得|无需|无须|但|不属于|视为|追究|从其规定|[;:!?【】①②③④⑤⑥⑦⑧⑨⑩]|另有|免除|免予|不适用|无需|并处|处以|未予|^本条')
BAD_ACTION=re.compile(r'^(?:机关|部门|单位|组织的|人|的|性|不|按其|由其|免|无|视为|认为|认定为|和|、|或者|或|，|自行决定是否|另|确定为|享有权|并|对其|其他|按照其|在其|向其)|，(?:也可|仍可|其余|同时还|并由|但|由|并应|应当|应由|可以|应及时|属于|否则|如|需经|须|除|经批准)|以后$|以下$|之后$|之日起$|为主$|以及$|前$|的$|时$|为$|和$|期间$|，$|，并且|其中|[：；]|包括下列')
ACTOR2=re.compile(r'.*(?:市民|志愿者|农民|协会|工会|交易双方|权利人|开发区|管委会|街道办事处|人民政府|行政部门|委员会|常委会组成人员|代表团|主席团|人民检察院|法院|人大代表|选民|公民|股东|理事|社员|利害关系人|相关方|居民委员会|申请单位|学校|学生|法人|用工单位|从业人员|监督机构|居住人|住户|董事会|代表会议|会议|小组|经营主体|经营户|双方当事人|基层群众性自治组织)$')
EXCLUDE=re.compile(r'^(?:请求|经|由|对于|依|按|向|从|在|与|当|对|如|为|因|根据|其|除|有下列|其他的|受到|委托|属于|未经|通知|报经|要求|支持|鼓励|建议|申请办理|确认|已|各级人民政府应|提请|按照|所称|到|报请)|是指|认定|设立|受理|作为|有关规定|尚未|依照|承诺|领取|依法|认为|需要|未经|确定|主管部门指定|经(?:县|市|省|人民|本级|上级|有关|同级|自治|批准|同意|主管)|书面|按照|涉及|负责|给予|违反|提出申请')
def parse(q):
    m=SENTENCE.fullmatch(q)
    if not m or LIMIT.search(q) or REJECT.search(q) or BAD.search(q):
        return
    prefix,verb,body=m.groups()
    if STOP.search(prefix+body) or BAD_ACTION.search(body) or body.count('，')>3 or prefix.count('，')>1:
        return
    cond,comma,actor=prefix.rpartition('，')
    if cond and (len(cond)<3 or BAD_PREFIX.match(cond) or not cond.endswith(('的','时','后','期间','之前','需要','情况下','情形','以内','过程中','范围内','期限内','必要','届满','之日起','同意','批准','决定','需要时','要求','之内','规定','情况','条件','协商一致','之日','前'))):
        return
    if not actor and not cond:return
    if actor and (len(actor)>65 or BAD_PREFIX.match(actor) or EXCLUDE.search(actor) or not (ACTOR.fullmatch(actor) or ACTOR2.fullmatch(actor))):
        return
    basis=BASIS.fullmatch(body)
    way=WAY.fullmatch(body)
    form='依据' if basis else '方式' if way else '完整事项'
    how,act=(basis or way).groups() if basis or way else ('',body)
    if BAD_ACTION.search(act) or len(act)<4 or '，，' in act or re.search(r'，(?:并报|并提请|并按|并将|并由|并应|报经|并依法|应|须|直接|不再|不得|也可以|可以|不得|所需|并按照|必要时|期限|人民政府|有关部门|费用)',act):
        return
    if any(t.count(a)!=t.count(b) for t in (cond,actor,how,act) for a,b in [('（','）'),('《','》'),('(',')')]):return
    typ=('行使' if verb=='有权' else '许可')+'条件与'+form
    return typ,cond,actor,verb,how,act
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('有权' in x or '可以' in x) or not x.endswith('。') or len(x)>1050:return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,HAZARDS)):return
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        data=parse(q)
        if data:
            typ,cond,actor,verb,how,act=data
            return [typ,q,[len(cond),len(actor),len(how),len(act)]]

INTRO = '''import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

'''


def render_clause(tag,kind,quote):
    typ,cond,actor,word,how,act=parse(quote)
    mode,result=('right','.entitled') if word=='有权' else ('may','.allowed')
    form='basis' if typ.endswith('依据') else 'method' if typ.endswith('方式') else 'none'
    mod='.'+form+(f' "{how}"' if how else '')
    def option(t):
        return f'some "{t}"' if t else 'none'
    extra=', '.join('.outside' if flag else result for flag in (cond,form=='basis',form=='method'))
    last='.pending' if cond or how else result
    return f'''def check_{tag} : Rule := ⟨.{mode}, {option(cond)}, {option(actor)}, {mod}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = {result} ↔ established check_{tag} e :=
  established_iff check_{tag} e
example : tests check_{tag} =
    [{result}, .outside, .outside, {extra}, {last}, .pending, .outside] := by rfl'''

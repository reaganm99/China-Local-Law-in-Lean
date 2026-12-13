"""以“并”明确连接的两项行为分别取证。未据连词补充先后时序。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS,BAD
from conditional import AVOID
from stated_aims import STOP
from occasion_rules import RISK

KINDS={'明示并列义务同案核对','重复规范词并列义务核对'}
PAIR=re.compile('([^。；：]{0,103}?)(应当|必须)([^。；：，]{3,109}?)(，并且|，并应当|，并|并应当|并且|并)([^。；：，]{3,113})[。，；]')
BLOCK=re.compile('必须|应当|不得|禁止|严禁|有权|可以|无须|不必|免于|不予|不适用|除非|另行|之一|给予处分|违法|未按照|未按|不符合|建议|督促其|要求其|告知其|是否|所称|同时具备|或者由|应由|违反|下列|前款|前项|有权|但|否则|另有|仍未|依次|规定如下|移交.*办理的|不得|属于|视为|并且|以上|罚款|上报后|追究|应予|尚未|减免|责令|另有|达到下列|分别由|有下列|下述|采取以下|批准后|之日起|本条例第|参照本|由下列')
BADEND=re.compile('下列|须经|应由|[，、与后前并者按及在的由和让须需向当于将应为或把且]$|(?:如下|及时|采取|进行|同时|依法|之后|情形|规定的|日起|通过|程序|限期|期限内|期间|指导下|基础上|范围内|有关|按照|规定|依照|根据|结合|实施的|采用|方式|等形式|条件|办法|结合|状态下|包括|形成|涉及|以前|分别|接受|属于|有关规定|提出|建立|编制|拟订|组织|同意后|委托|情况的|相关|法律|坚持|采取措施|符合|从事|应经|满足|确保|报请|准备|报告的|确定|严格|决定的|履行|书面|需要|说明的|期间内|以内|等方面|履行后|组织实施的|予以|期限届满|具备|情况时|之一|作出|定期|从其|和其他|原则|进行的|规范的|的要求|之后|日内|月内|年内|小时内|同时实施的|规定的时间)$')
BADSTART=re.compile('^(?:并|且|或者|和|以及|及|由|还应|对于下列|有以下|将下列|有下列|下列|由其|由有关|采取下列|经批准|可以|不得|应|、|而|其他规定|且由|受委托|将其交由|经.*同意后|责成|允许|履行以下|经下列|要求其|接受其|申请人|单位应|其职责|担任|对下列|需要|自愿|组织者|需经|由该|经.*批准后|未按|且须|继续由|对此另有|包括|除)')
def parse(q):
    m=PAIR.fullmatch(q)
    if not m or STOP.search(q) or RISK.search(q):return
    lead,op,a,join,b=m.groups()
    if BLOCK.search(lead) or BLOCK.search(a) or BLOCK.search(b):return
    if re.search('^(?:但|否则|另|以及|或|除|对违反|同时由|由于|为此|具体为|申请人认为|有下列|（[一二三四五六七八九十]+）)|要求|建议|通知其|督促|引导|鼓励|支持|提醒|责成|期望|以为|提出|认为|告知|是否|[及和按应由须以或不未可需将与、]$',lead):return
    if re.search('蚕种|遇险|集会|示威|安全防护|警戒|安防|有机结合|治安|消毒|卫生许可|疏散|警报|射击|值守|医养',q):return
    if b.startswith(('可','须经','迅速将','将其交由')) or re.search('经同意|根据情况|视情况|必要时|当事人同意',b):return
    if a==b or '合并' in q or '归并' in q or '兼并' in q or '并' in a+b or '除外' in q:return
    if any(BADSTART.search(v) or BADEND.search(v) for v in (a,b)):return
    if any(v.count(l)!=v.count(r) for l,r in [('（','）'),('(',')'),('《','》')] for v in (lead,a,b)):return
    if a.startswith(('建议','同意','督促','引导','鼓励','要求','支持','授权','允许','责令','委托','动员','推荐','指导','保证','确保','促使','协助','拒绝','通知其','依法督促','具备','依法要求')):return
    if re.search('等方式|以及|或者|同意后|不再|经.*同意，|由其|委托|要求.{2,10}提出|负责督促|以便|具备|方可|报请.*批准|接受委托|规定期限内，|必须|实施前|施行前|限制|才可',a+b):return
    if not join.startswith('，') and not re.match('保存|保管|留存|登记|公开|公示|实施|公布|发布|报告|报送|报请|书面|及时|组织实施|落实|执行|制作|提供|向|将|予以|通报|通知|告知|接受|建立|保留|依法|报|说明|进行|按照|采取|在|发放|送达|提交|签署|承担|办理|履行|出具|提交|签订|抄送|记载|征求|安排|收集|移交|记录|听取|加强|定期|传达|妥善|完成|做好|审查|出示|支付|返还|退还|送交|核实|登记|反馈|审议|制定|对|补充|签字',b):return
    if a[-1] in '时内' and not a.endswith('时间'):return
    if b.startswith(('有','承担的','有关','依法由','经','能','依其','无','在其职责范围内由','由此','处以','不','未经','应当')):return
    return ('重复规范词并列义务核对' if join.endswith('应当') else '明示并列义务同案核对'),lead,op,a,join,b

def select(text):
    if '并' not in text or ('应当' not in text and '必须' not in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PAIR.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

'''

def render_clause(tag,kind,quote):
    label,lead,op,a,join,b=parse(quote)
    assert kind==label and a!=b
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+op}", "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .both ↔ e.scope = .yes ∧ e.record check_{tag}.first = .yes ∧
    e.record check_{tag}.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_{tag} e
example : tests check_{tag} =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl'''

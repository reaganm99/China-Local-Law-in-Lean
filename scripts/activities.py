"""从原文区分工作的加强、组织、具体开展和明示的周期要求。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX,ACTOR,BAD_ACTOR
from branches import EXTRA
from restrictions import BLOCK
from measures import BAD

ACTIONS={'加强':'加强工作','开展':'开展活动','组织开展':'组织开展活动','组织实施':'组织实施事项',
         '组织':'组织活动','实施':'实施事项'}
KINDS=set(ACTIONS.values())
RULE=re.compile(r'([^。；：，！？]{2,66}?)(应当|必须)('+'|'.join(sorted(ACTIONS,key=len,reverse=True))+r')([^。；：，！？]{3,90})[。；，]')
SKIP_ACTOR=re.compile('加强|开展|承担|组织实施|要求|支持|报告|会同|督促|协调|责成|所在地的其他|规定|批准|协助|其他事项|指导|指定|^其|^为|^当|^有|^被|^凡|^由|依法|设立|^各有关的|^[（(]|^到|^如果|^通过|^适用|^依|^属|^申请|^拟')
SKIP_OBJECT=re.compile(r'^([、和的与及等或以并不]|组织开展|开展|实施|其|有关部门|本条|上述|领导，|配合|指导|协助|好|完成|及时|单位|负责|机构|者|者的|协调开展|或者)|应予|分为|另行|并将|并向|并对|并按照|并由|并依法|并且|以下|第[一二三四五六七八九十百]+条|各自职责|定期|^实施|^落实|^参照|^给予|^制定|^制定实施|^经|^进行|^按|^采取|^予以|^相关人员|^动员|^成立|[和及为与的或将、]$|期间$|以后$|之前$|之后$|之日起$|组织领导和|方式$|形式$|手段$|责任$|活动时$|工作时$')
EVENT=re.compile(r'活动|工作|评估|评审|培训|调查|宣传|演练|教学|教育|检查|学习|协商|论证|听证|评议|审查|验收|普查|考试|编制|制定|修订|建设|保护|会议|治理|清理|服务|监督|管理|研究|交流|协调|实施|修复|咨询|评价|考核|认定|竞赛|行动|救助|帮扶|认定|恢复|改造|整治|审议|维护|指导|评选|整理|展示|总结|公布|示范|规划|计划|方案|制度|政策|措施|项目|工程')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):
        return
    actor,word,act,obj=m.groups()
    if not ACTOR.fullmatch(actor) or BAD_PREFIX.match(actor) or BAD_ACTOR.search(actor) or SKIP_ACTOR.search(actor):
        return
    if STOP.search(actor+obj) or SKIP_OBJECT.search(obj):
        return
    if act in ('组织','实施') and (not EVENT.search(obj) or obj.startswith(('和','实施','开展','协调','领导'))):
        return
    if any(t.count(a)!=t.count(b) for t in (actor,obj) for a,b in [('（','）'),('《','》'),('(',')')]):
        return
    return ACTIONS[act],actor,act,obj

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or not ('应当' in x or '必须' in x):
        return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,BLOCK)):
        return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part):
            continue
        data=parse(m[0])
        if data:
            label,actor,act,obj=data
            return [label,m[0],[len(actor),len(act),len(obj)]]

INTRO = '''import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

'''
MODES={'加强':'strengthen','组织':'organize','开展':'conduct','实施':'implement',
       '组织开展':'organizeConduct','组织实施':'organizeImplement'}


def render_clause(tag,kind,quote):
    label,actor,act,obj=parse(quote)
    mode=MODES[act]
    cases=', '.join('.met' if mode==v else '.missing' for v in ('organize','conduct','implement'))
    last='.pending' if mode=='strengthen' else '.met'
    return f'''def check_{tag} : Rule := ⟨"{actor}", .{mode}, "{obj}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missing ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [.met, .missing, {cases}, {last}, .outside, .pending] := by rfl'''

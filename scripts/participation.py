"""按引文区分履行方式、分工及明示的后续动作。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from measures import BAD
from catalogues import BAD as SENSITIVE
ROLES={
    '加强':'加强工作力度核对','加大':'加强工作力度核对','强化':'加强工作力度核对','改进':'加强工作力度核对',
    '组织':'组织职责核对','统筹':'统筹职责核对','协调':'协调职责核对','统筹协调':'统筹协调职责核对',
    '协助':'协助职责核对','配合':'配合职责核对','支持':'支持职责核对','指导':'指导职责核对',
    '推进':'推进职责核对','推动':'推动职责核对','促进':'促进职责核对','引导':'引导职责核对','鼓励':'鼓励职责核对',
    '派人':'派员职责核对','派员':'派员职责核对','派代表':'派员职责核对','派出代表':'派员职责核对',
    '听取':'听取职责核对','征求':'征求职责核对','邀请':'邀请职责核对','督促':'督促职责核对',
    '会同':'会同职责核对','会同有关部门':'会同职责核对','协同':'协同职责核对','参加':'参加职责核对',
    '指导和帮助':'指导帮助职责核对','鼓励和支持':'鼓励支持职责核对','鼓励、支持':'鼓励支持职责核对',
    '组织开展':'组织开展职责核对','组织实施':'组织实施职责核对','统筹推进':'统筹推进职责核对',
    '听取和审议':'听取审议职责核对','组织协调':'组织协调职责核对','指导和监督':'指导监督职责核对'}
KINDS=set(ROLES.values())
GROUPS={
 'strengthen':'加强 加大 强化 改进',
 'coordination':'组织 统筹 协调 统筹协调 会同 会同有关部门 协同',
 'assistance':'协助 配合 支持 指导',
 'promotion':'推进 推动 促进 引导 鼓励',
 'delegation':'派人 派员 派代表 派出代表',
 'procedure':'听取 征求 邀请 督促 参加',
 'combined':'指导和帮助 鼓励和支持 鼓励、支持 组织开展 组织实施 统筹推进 听取和审议 组织协调 指导和监督'}
MODES={v:m for m,s in GROUPS.items() for v in s.split()}
assert MODES.keys()==ROLES.keys()
RULE=re.compile(r'([^。；：！？]{0,100}?)(应当|必须)('+'|'.join(sorted(ROLES,key=len,reverse=True))+r')([^，。；：！？]{2,114})[，。；]')
FRAG=re.compile(r'^(?:和|及|与|并|[了的、等或将]|负责的|同时|为|除|参与的|按照其|根据其|对其$|有关部门$|相关部门$|其他部门$|以下|其余|上述|依照|其他有关部门$|有关部门和单位$|具备条件的$|应予|由|以外|人员$|机构$|领导$|单位$|工作$)|[，、与或及的为将等向和]$|为主$|以后$|之日起|之前$|期间$|情况下$|后$|前$|一致的|以上$|以内$|有下列|以下事项|工作时$|规定的其他|从其|责令|未能|前款|各自职责|采取以下|第[一二三四五六七八九十]+条')
REJECT=re.compile('未按|义务人未|未能|免于|追究|督促其|章程规定|应予|要求其|规范性文件规定|未依法|责令|已有|^按照前|^除|违反|申请认定为|强制要求|非经|要求有关|劝阻|宣传.*要求|认定为|本项|依据前|处以|以下人员|以下单位|其他情形')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or any(o.search(q) for o in (BAD,BLOCK,SENSITIVE)):return
    lead,word,verb,task=m.groups()
    if STOP.search(lead+task) or BAD_PREFIX.match(lead) or REJECT.search(lead) or lead.count('，')>2 or FRAG.search(task):return
    if len(task)<4 and not (verb in ('派人','派员','参加','配合','听取','征求') and task in ('检查','调查','列席','审议','会议','意见','出席','听证','答复')):return
    if any(t.count(i)!=t.count(j) for t in (lead,task) for i,j in [('（','）'),('《','》'),('(',')')]):return
    if ',' in q or re.search('^(?:和|也|只|再|从|等|在)(?:$|[，、])|之日|临时机构$|职能部门$|等单位$|以及相关部门$|相关单位$|领导机构$|村民委员会$|行政机关$|人民政府$|有关部门$|等部门$|有关单位$|主管部门$|^(?:各|相关|有关|其他|同级|上级).{0,26}(?:组织|专家|单位|人员|部门|代表)$',task):return
    if MODES[verb]=='combined' and task.startswith(('和','与','、','负责','会同','实施的','协调的')):return
    if verb in ('组织','组织协调','统筹','协调','会同有关部门') and task.startswith(('领导和','领导、','领导的','领导下','工作机构','者','的','部门','协调的','工作经费','实施的','开展的')):return
    if verb.startswith('会同'):
        if not re.search('办理|实施|牵头|建立|制定|编制|调整|开展|组织|确定|公布|履行|作出|拟定|审查|提出|落实|处理|检查|做好|定期|认定|进行|规划|划定|协商|拟订|监督|推进|加强|研究|指导|审核|评估|调查|制定|宣传|编写|发布|清理|统计|协调|统一|负责|设置',task):return
        if task.endswith(('部门','机关','组织','机构','政府','人员','单位','委员会','代表','专家','企业','管理局','部门和单位')):return
    if MODES[verb]=='delegation' and not re.search('到会|列席|出席|参加|听取|说明|接受|回答|答复|参加|到场|办理|参与|处理|调查',task):return
    if verb=='统筹协调' and task.startswith(('能力','机制','制度','工作机制')):return
    if task.startswith(('的','、','和','与','以及','并','鼓励','支持和','后','其中','向社会公开的')):return
    if re.search('^(?:配合|会同|邀请|派人|协助|督促|组织|参加|统筹|加强|听取|征求)$',task):return
    if re.search('法律法规另有|可以|依法查处|违规|^提出的|^建立的|^具备的',task):return
    return ROLES[verb],lead,verb,task

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(o.search(x) for o in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall('[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part) or BLOCK.search(part):continue
        data=parse(m[0])
        if data:return [data[0],m[0],list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

'''

def render_clause(tag,kind,quote):
    label,lead,verb,task=parse(quote)
    assert kind==label
    mode=MODES[verb]
    checks=', '.join('.met' if m==mode else '.pending' for m in GROUPS)
    more='.incomplete, .pending' if mode in ('delegation','combined','strengthen') else '.met, .met'
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{mode}, "{verb}", "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [{checks}, {more}, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl'''

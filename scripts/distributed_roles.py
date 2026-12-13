"""按各自职责办理同一事项的多方，分别核实分工清单、主体和任务。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={'separate':'按分工核对各方职责与具体任务','coordinated':'按分工核对职责与协同记录','support':'按分工核对职责与配合记录'}
KINDS=set(LABEL.values())
REMIT=re.compile('，?(?:应当|应)?(?:按照|在|根据|依据|依照|依|按)(?:其)?(?:各自(?:的)?(?:职责|职能)(?:范围内|分工|权限)?|职责分工|职责范围内)(?:，)?')
WORK=re.compile('(?:分别|共同|协同|协助|配合|协调|积极|依法|做好|负责|履行|承担|开展|参与|组织|加强|实施|落实|完成|推进|办理|提供)')
DROP=re.compile('所属|下列|上述|前款|下款|第.{1,6}条|不履行|未履行|不得|禁止|没有|未能|本条|可以|有权|有下列|之一|除外|违反|追究|依法给予|情节|有以下|免于|不予|拒不|但|另有|不适用|不需要|处罚|处分|依申请|不应|未经|案情|，由|的，由|的，应|的，依|的，在|[:：；;“”]|公安|办案|侦查|保密|国家安全|病毒|重大事故|传染|病原|养殖|药品|病害|农药|网络安全|攻击|军事|战时|防空|治安|疫|毒|爆|病虫|血液|基因|菌|警|执勤|消防|安检|抢险|隐患|有害生物|监控|实验|战备|医疗|应急|卫生|危险|武装|作战|反恐|枪|操作规程|生物|病种|灭火|种质')
# 在同一张机构名录中只作主体名称使用。有关职责的实质表述逐字另查。
OFFICE_IN_LIST=re.compile(r'(?<=、)(?:公安|卫生健康|卫生行政|卫生计生|卫生|应急管理|应急|消防救援)(?=、|等(?:有关)?部门)')
def parse(q):
    if not 14<=len(q)<=180 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA,STOP)):return
    z=list(REMIT.finditer(q))
    if len(z)!=1:return
    mark=z[0]
    actors=q[:mark.start()]
    task=q[mark.end():-1]
    if any(p.search(OFFICE_IN_LIST.sub('部门',actors)+mark[0]+task) for p in (HAZARDS,BAD,UNSAFE,DROP)):return
    if not 3<=len(actors)<=117 or not 5<=len(task)<=90:return
    if '，' in actors+task or ',' in actors+task or not WORK.match(task):return
    if actors.startswith(('在','对于','对','由','依据','依照','按照','根据','凡','若','或者','和','及','并','除','负责','由其','为','其应','经','有关工作','以下','以上','本条例','本办法','因','关于')):return
    if not actors.endswith(('部门','单位','机构','街道办事处','人民政府','委员会','工会','组织','团体','机关','中心','有关方面','行政管理部门','办事机构','管理机构','群众团体')):return
    if not re.search('部门|单位|、|等|组织|和|及|各',actors):return
    if actors.startswith(('相关的','所涉','承担','其他工作','是指','为做好','属于','由其')) or '职责' in actors:return
    if re.search('应当|负责|授权|委托|配合|协助|会同|或者|组织实施|以及其他具有|组织开展|协调|负责的|监督的|从事|协同|支持|包括|履行|实施|所称|指导|主管的|涉及|参与|明确|设立|确定|指派|成立|建立|提供|制定|申请|政府组织|向其|要求|需要|开展|领导|参加|督促|落实|指定|委派|组建|召集|交办|依法',actors):return
    if not all(s.count('（')==s.count('）') and s.count('《')==s.count('》') for s in (actors,task)):return
    if task.endswith(('的','时','后','前','期间','与','和','以及','及','等','之一')):return
    if re.search('应当|必须|或者|不按|不负责|以外|以上|各自职责|职责分工|并由|无权|除非|尚未|不符合|共同承担责任|未按照|分别由',task):return
    coop=re.match('(?:分别|积极|依法)?(?:共同|协同|联合|协作)',task)
    support=re.match('(?:分别|积极|依法)?(?:配合|协助)',task)
    if coop and support:return
    mode='support' if support else 'coordinated' if coop else 'separate'
    if mode=='separate' and re.search('协助|配合|协同|联合|共同|协作',task):return
    return LABEL[mode],mode,actors,mark[0],task
def select(text):
    if not any(x in text for x in ('各自','职责范围','职责分工')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http','�',chr(96)*3)):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA)):return
    for s in x[:-1].split('。'):
        if not REMIT.search(s):continue
        q=s+'。'
        r=parse(q)
        if not r or x.count(q)!=1:continue
        if any(p.search(x.replace(q,'')) for p in (HAZARDS,BAD,UNSAFE,DROP)):continue
        return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.DistributedRoles

/- 同一事项的分工记录。核实适用范围与完整的主体清单后，逐一配对主体和其职责范围内的具体任务。
主体名称中的“等”不能解释成封闭名单。前提、管辖、例外和每方的实际分工由外部材料确定。
要求协同或配合时，另核对应的协同或配合记录。未能确认记录齐备时不推断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistributedRoles

'''

def render_clause(tag,kind,quote):
    typ,mode,bodies,remit,task=parse(quote)
    assert typ==kind and quote==bodies+remit+task+'。'
    vals=', '.join(str(mode!=k).lower() for k in ('coordinated','support'))
    return f'''def check_{tag} : Rule :=
  ⟨"{bodies}", "{remit}", "{task}", .{mode}⟩
theorem rule_{tag} (e : Record) :
    confirmed check_{tag} e = true ↔ e.sameCase = true ∧
      e.scope check_{tag}.bodies check_{tag}.work = true ∧ e.completeList = true ∧
      e.assignments ≠ [] ∧ ∀ a ∈ e.assignments, part check_{tag} e a = true :=
  confirmed_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, false, false, {vals}, true] := by rfl'''

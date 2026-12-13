"""核对会同办理时的首列机构、协同机构及共同办理环节。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from assigned_offices import ROLES,STEPS,options
from conditional import AVOID
from stated_aims import STOP

KINDS={'会同机构与办理环节','可选会同办理环节'}
BODIES={**ROLES,**dict.fromkeys(['主管部门','行政主管部门','行政管理部门','有关部门','相关部门','管理部门','人民政府','人民政府有关部门','有关单位','其他有关部门','相关单位','部门和单位','部门、单位','部门、机构','有关方面','工作机构','管理机构','管理委员会','有关组织','有关部门和单位','部门等','单位等','总工会','工会','市辖区人民政府','人民政府及其有关部门'])}
PHASES={**STEPS,**dict.fromkeys('建立 采取 加强 形成 指导 推进 研究 编定 完善 健全 会商 制作 推动 协助 拟制 规划 编订 制定实施 审定 划分 制定 组织编制 统一制定 组织制定 提出 统筹 提供 报 进行 对 共同制定 协商确定 作出 发布'.split())}
PATTERN=re.compile(r'([^。；：]{1,91}?)(应当|可以|必须)?会同([^，：；。]{0,55}?'+options(BODIES)+r')(共同|及时|统一|定期|另行|分别|依法|适时|联合|具体|按照规定)?'+options(PHASES)+r'([^。；：，]{0,70})[。；，]')
REJECT=re.compile(r'应当|必须|可以|有权|不得|严禁|不予|不必|不再|无需|下列|之一|不具备|以上情形|禁止|不得|不适用|例外|另有|按下列|除外|前款|前述|本条第|指派|已经|未按|其余|违法|构成|处罚|拘留|民兵|军事|军人|暴力|网络安全|公安|刑事|治安|医药|医疗|传染|安全检查|安全防范|消防|应急|侦查|武器|危险品|药品|疾病|检疫|防疫|血液|安保|公检法|警察|强制措施|刑罚|治安|防卫|侦察|病原|农业技术|生物|遗传|育种|警戒|军事|突发事件|安防|抢险|依法查处|警务|剧毒|[^。]会同|[/\[\]{}]|（[一二三四五六七八九十0-9]+）')
def parse(q):
    m=PATTERN.fullmatch(q)
    if not m or STOP.search(q):return
    lead,mode,partners,role,adv,action,tail=m.groups('')
    if REJECT.search(lead+partners+tail) or '会同' in lead+partners+tail:return
    if not lead.endswith(tuple(BODIES)) or not partners:return
    if re.search('或者|联合|其他[^有]|分别|经批准|批准的|委托|及其|有关法律|由其|组织的|配合|授权|未经|协助|督促|协调|指定|规定的|要求|负责的|管理的|做好|各自职责|指定的|监督检查|提交|认为|未|由.+由|^但|^除|^如果|^被|^经|^按',lead):return
    if re.search('由|或者|按照|联合|依法|进行|组织制定|指导|提出|批准|研究|根据|协助|实施|对本|拟订|报请|设立|负责|确定|有关工作的|负责|公布|委托|被|以|定期|^对|^在|^按|^为|^经|^向|^与|^等|^制订|^和|^及|^、|^主管机关$',partners):return
    if not tail and not lead.startswith(('由','对','其','本','具体')) and '由' not in lead:return
    if action in ('对','报','进行','开展','建立','负责','指导','采取','加强') and len(tail)<3:return
    if re.search('^(?:的|应当|有关规定|人员|机构|等部门|等单位|行政部门|和有关部门|、|的部门)|(?:的|由|和|及|或|在|内|后|时|前|下列|根据|以及|按照|有关|包括|以|在|依照|或者|等|范围内|下|之前|期间|提供的|依法|未|为|基础上)$',tail):return
    if tail and action in ('报','对') and not re.search('管理|审核|工作|评估|审查|办理|进行|开展|实施|组织|批准|检查|报告|审批|监督|核定|核准',tail):return
    if any(t.count(a)!=t.count(b) for t in (lead,partners,tail) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    return ('可选会同办理环节' if mode=='可以' else '会同机构与办理环节'),lead,mode,partners,adv,action,tail

def select(text):
    if '会同' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PATTERN.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

'''

def render_clause(tag,kind,quote):
    label,lead,mode,partners,adv,action,tail=parse(quote)
    assert label==kind
    flag='true' if mode=='可以' else 'false'
    tests='.unused, .pending' if mode=='可以' else '.missing, .matched'
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+mode}", "{partners}", "{adv+action+tail}", {flag}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, {tests}] := by rfl'''

"""按明示机关、组织或单位核对管辖范围和行为记录。"""
import re
from conditional_routes import safe,clean,DROP,EXCEPTION
OPS={'负责':'responsible','主管':'responsible','应当':'duty','必须':'duty','可以':'permission','不得':'prohibition','有权':'entitlement'}
LABEL={k:'机构身份与'+v+'记录' for k,v in zip(['responsible','duty','permission','prohibition','entitlement'],['职责','应办事项','可选事项','禁止事项','权利行使'])}
KINDS=set(LABEL.values())
ANS={'responsible':('carriedOut','absent'),'duty':('carriedOut','absent'),'permission':('used','unused'),'entitlement':('used','unused'),'prohibition':('detected','notSeen')}
HEAD=re.compile('([^，。；：]{1,66}?(?:政府|部门|机关|机构|委员会|办事处|大会|主席团|代表团|组织|单位|企业|法院|检察院|管理局|社会团体|人民团体|办公室|理事会|管理处|联合会|协会|工会|学校|服务中心|办事机构|街道办|合作社|公司|村委会|居委会|人大常委会|常委会|人民政协|管理人|经营者|经营单位|服务机构|管理单位|事业单位|用人单位|建设单位|基层组织|代表小组|会议|议事机构|服务组织|公用事业单位|负责人|单位负责人|经营主体|服务企业|大会主席团|执法人员|行政人员))('+ '|'.join(OPS)+')(.{2,225})。')
def parse(q):
    m=HEAD.fullmatch(q)
    if not m or not safe(q) or DROP.search(q) or EXCEPTION.search(q):return
    who,op,what=m.groups()
    if re.search('^(?:接受|由|向|将|经|对|从|报|为|因|按照|涉及|在|自|根据|如果|与|有关规定|除|未经|或者|如|并|禁止|属于|经由|关于|此外)|应当|可以|不得|必须|有权|未按|未依法|对其|所称|是否|认为|要求|责令|督促|提请|领导|委托其|指定其|建议|不履行|并由',who):return
    if re.search('对|向|负责制|工作实行|由|负责(?!人)|对于|不得|组织并|实行|提出|还需|适用|履行|不履行|实行|接受|报请|执行|行使|按照|承担|依法|按照|有权|申请|控制|进行|，|批评|采用|参加|办理|使用|未经|选举产生|出席',who):return
    if any(who.count(a)!=who.count(b) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if what.startswith(('制','的','人','机关','单位','部门','机构','，','、','不','同志','范围','责任','或者','有权')) or what.endswith(('的','等','或','和','及','除外','期间','后','时')):return
    if re.search('应当|可以|不得|必须|有权(?!人|证)|严禁|禁止|，由|，经|，如|，若|，对[^，]{1,15}的，|另有规定|另有约定|无需|免于|不必|不再|未按|的，',what):return
    mode=OPS[op]
    return LABEL[mode],mode,who,op,what
def select(text):
    if not any(w in text for w in OPS):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

# 独立表述的机关工作。将完整事项与适用条件合读，不把倡导性规定升格为强制义务。
PUBLIC_LABEL='明示公共机构与工作事项核对'
PUBLIC_KINDS={PUBLIC_LABEL}
KINDS.update(PUBLIC_KINDS)
PUBLIC_ACTOR=re.compile(
    r'(.{1,62}?(?:人民政府|政府|人民法院|人民检察院|机关|部门|管理机构|工作机构|办事机构|办事处|代表大会|委员会|'
    r'代表团|主席团|常委会|街道办|管理局|办公室|服务中心|村委会|居委会|基层群众性自治组织|人民团体|行政机构))'
    r'((?:负责(?!人|的|制|机构|部门|单位)|主管(?!部门|单位|机关|机构|人员)|统筹|协调|组织(?:实施|开展|制定|编制|领导|召开)|'
    r'加强|监督|指导|建立|健全|采取|实行|公布|编制|开展|制定|实施|推进|推动|执行|履行|决定|审议|办理|落实|'
    r'完善|制定|审查|促进|保障|支持|鼓励|依法|按(?:照|各自)|在各自|依照|根据|依据|分别|共同|会同|承担|行使|对|向).{2,200})。')
PUBLIC_DROP=re.compile(
    r'^[在为向由因依对从于以受按凡如经当将除把自随就]|^根据|^依据|^涉及|^其他|^(?:各级|县级以上)?有关规定|^取得|'
    r'^[（(]|应当|必须|不得|可以|有权|严禁|禁止|组织.*对|属于|依据|按照|依照|报请|确定|通知|负责|支持|指导|要求|'
    r'批准|提交|提出|办理|通过|受理|认为|授权|委托|经由|设立|履行|行使|执行|条例|办法|规定|负责|同意|除外|'
    r'其他.*的|不履行|未.*的|申请|违反|造成人员|给予|许可|督促|指定|决定|鼓励|建设|制定|组织开展|开展|安排|组织实施|'
    r'报送|推动|协助|实施|向|对|自.*起|由|建议|的，|、由|以及由|委派|建立|觉得|[，,。；：<>《》]+')
PUBLIC_TASK=re.compile(
    r'办理|审议|答复|制定|公布|落实|审批|负责|依法|协调|指导|编制|工作|管理|规划|监督|制定|决定|实施|宣传|组织|促进|进行|保护|'
    r'治理|支持|鼓励|健全|建立|推动|推进|执行|服务|保障|加强|维护|改进|完善|建设|教育|培训|审查|公布|预算|协商|调查|制度|措施|开展|'
    r'登记|评价|检查|评估|公开|审计|引导|听取|审议|表决|报告|规章|方案|协调|制定|审核|备案|纠正|处理|补偿|补贴|安排|咨询|承担|行使|履行')
def public_parse(q):
    from scoped_acts import ADMIN_BLOCK, balanced
    if re.search(r'技防|征兵|防范|军|部队|枪|值守|消防器材|急救技术|施救|救治|应急救援|安全检查|信息安全|安保|监视|执勤|巡逻|手术|用血|采血|危险货物|干扰|边防|技术防范|现场处置|疏散|查验|紧急救援|解救|操作规范|设备操作|监测设备|特种设备|医学|医疗技术|预警信号|强制隔离|战备|装备|血站|急救操作|处置方法|紧急处置|配方|诊断|疾病|疫情',q):return
    if len(q)>270 or ADMIN_BLOCK.search(q) or re.search(r'[\[\]{}|#*_<>\x00-\x1f]|\.mark|PAGE|http|/-|-/|�|[；：]',q):return
    m=PUBLIC_ACTOR.fullmatch(q)
    if not m:return
    who,work=m.groups()
    if re.search('报告|审议|会议|意见|统一组织|听取|工作.*的|人员.*的|参加|统筹|提供|担任|履行|建议|具体|确定|提出|依法|定期|授权|受委托|任命|会议|联系|受理|领导.*的|为.*部门|落实|督促|遵循|报送|违反|人民政府对|按职责|涉及|征求|各自|出席|需要|法规|行政执法人员|报批|决定|作出|每年|其他.*的|管理局要求|部门组织|负责人|每次',who):return
    if PUBLIC_DROP.search(who) or not balanced(who) or not balanced(work) or not PUBLIC_TASK.search(work):return
    if re.search('本条例|^党委领导|领导、|国家有关规定|主管的|责任的|在本|作为|以上各|^原|^本级有关.*的|^统一|^参加|^组织|担任|实行|开展|管理.*工作由',who):return
    if re.search(r'应当|不得|必须|应予|严禁|禁止|有权|可以|不能|不予|适用|不受|应予|无需|不再|免于|不履行|未履行|未按照|不按照|未在|另行|应在|除.*外|之一的|不限于|须经|经批准|的，|，由|，其他|，其|，未|，另|，应|，可|，则|，具体|，若|，如|，不|，报请|，经|，以及|，市|，县|，省|，乡|，各|，并由|，负责|，属于|，涉及|，对其|，按照规定给予|，分别由|，依法追究|有关规定为|^(?:对|向).{1,35}(?:提出的|报送的|制定的|作出的|发布的|审议的|通过的)|在.*前，|擅自|犯罪|处罚|处理决定|责令|强制|追究|不符合|拒绝|删除|拒不|作出处分|无权|视为|撤销|以外|另有',work):return
    if re.search('，[^，。]{1,40}(?:政府|部门|法院|检察院|机关|委员会|单位|组织|负责机构)(?:对|应|负责|可以|依|按照|根据|决定|组织|向|报|履行|监督|加强)|^对.{1,80}，.{1,45}对|，分别|具体办法|工作由|事项由|，报.*批准后|经批准后',work):return
    if work.endswith(('的','的行为','者','情形','之前','期间','时候','时','后','除外','方可','前','之一','除外的')):return
    if work.startswith(('负责的','决定的','负责本条','决定是否','对其','向其','组织实施的','实行的','负责制','建立的','对外公布的','制定的','根据其','按照其')):return
    return PUBLIC_LABEL,'responsible',who,'',work

def public_select(parts):
    for part in parts:
        q=part.split('　',1)[1]
        r=public_parse(q)
        if r:return [r[0],q,[len(r[2]),len(r[4])]]

INTRO='''import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
def render_clause(tag,kind,quote):
    typ,mode,who,op,what=public_parse(quote) if kind in PUBLIC_KINDS else parse(quote)
    assert typ==kind and quote==who+op+what+'。'
    yes,no=ANS[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{what}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = finding check_{tag}.role true ↔ e.sameCase = true ∧
    e.identity check_{tag}.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_{tag}.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_{tag}.office check_{tag}.remit = .yes :=
  seen_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .{no}, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl'''

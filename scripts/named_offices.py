"""按地方条文明示的经办主体，核对授权范围和实际办理。"""
import re
from consequence_checks import ordinary,source,balanced
LABEL={'approval':'指定主体作出批准的核对','decision':'指定主体作出决定的核对','coordination':'指定主体共同办理的核对','routine':'指定主体实际经办的核对'}
KINDS=set(LABEL.values())
OFFICE=re.compile('人民政府|委员会|联合会|大会|主席团|常务会议|办公会议|主任会议|成员会议|人大常委会|代表团|代表小组|办事处|理事会|人民法院|检察院|管理局|事务局|办公室|自治机关|执行机关|财政局|财政|工会|协会|合作社|服务中心|有关部门|管理人|负责人|申请人|业主|当事人|经营者|经营单位|使用人|经营人|建设单位|管理单位|机构|部门|机关|企业|事业单位|有关单位|组织|学校|公司|人民团体|村委会|居委会|用人单位|单位|公司|所有权人|产权人|所有人|服务人|权利人|街道|法人|联席会议|业主大会|政府|代表会议|村民会议')
START=re.compile(
    '负责|统一|按照|依据|根据|依法|直接|委托|定期|按|分别|协调|办理|组织|共同|落实|承担|依照|监督|作出|确定|确认|公布|规定|核定|认定|审查|实施|检查|收取|管理|决定|予以|提出|通知|会同|批准|制定|履行|提供|支付|开展|听取|编制|代为|审议|主管|执行|向|对|在|以'
    '|安排|报|依|协商|协助|领导|给予|解决|出具|公告|核发|采取|受理|登记|召开|主持|设立|建立|审定|选举|任免|发放|核准|审理|批复|聘任|推荐|选派|授权|派出|推选|建设|保障|分配|调解|审核|发给|考核|提请|报告|调查|指导|聘请|分级|审计|集中|保管|另行|处理|出资|及'
    '时|作|统计|编报|缴纳|汇总|按时|召集|列入|选定|选聘|筹集|指定|代表|签订|进行|投资|实行|办公|公开|签发|提交|核实|协同|牵头|综合|解释|验收|选任|负担|担任|提名|设置|纳入')
BLOCK=re.compile('但|除外|另有|另作|有权|应当|可以|必须|不得|严禁|禁止|无权|不应|不予|无须|不再|不受|不需|未能|未按|未经|未依法|不履行|不符合|不负责|无偿|不属于|未履行|取消|不承担|除非|如果|不服|依前|前款|前项|以上各项|所称|前条|上述|关涉|以下情形|情形之一|本款|本条第|所列|下列|以下简称|是指|其中|违反|处分|责令|处理决定|行政处罚|职权范围之外|不包括|非由|除由|不由|未经|拒绝|对其|追究|刑事|犯罪|罚款|没收|赔偿|作出行政|处罚|违法|由此|因由|由于|自由|理由|事由|[：:；;]')
def parse(q):
    if not ordinary(q) or BLOCK.search(q) or q.count('由')>1:return
    start=''
    offset=0
    if '由' in q:
        i=q.index('由')
        start=q[:i+1]
        offset=i+1
        if start.endswith(('是由','交由','组成由','或者由','改由','本应由','并由','报由','若由','均由','应由','可由','需由','为由','须由','由谁','授权由')):return
        if len(start)>122:return
    body=q[offset:-1]
    if body.startswith(('此','于','上列','各自','对','以下','原则上','在','由','经','以','依','为','根据','属于','设立','向','本法','接受','通过','任何','如果','未','按照','为此','负责','涉及','加强','并','另','召开','从事','申请设立','受','有下','采用','本条例所','某','所称','属于')):return
    for m in OFFICE.finditer(body):
        who,action=body[:m.end()],body[m.end():]
        if not OFFICE.fullmatch(m[0]) or m[0] in ('办公室','中心') and action.startswith('主任'):continue
        if action.startswith(('代表','管理部门','办公厅','监督管理机构','对外开放','主管部门','组织及','负责制','办公室','对其所在','管理条例','组织机构','组织和','管理的','组织，','委员会','组织的','决定按','决定作为','决定不列入','决定改作','听取和审议专项工作报告的','管理办法','组织成员')):continue
        if re.search('适用本|依照本[条规法].*执行|是.*机构|适用于|的议案，|的年度计划|的监督工作|的行为，|的工作，|是指|须经|的活动，|的情形，|的事项，|的办法，|的程序，|的范围，|的组织，|的人员，|的报告，|的内容，|的意见，|根据.*需要的|，.*为准|应由|应报|还应|按照.*办理的|适用.*规定',action):continue
        if not 2<=len(who)<=64 or not 2<=len(action)<=135 or '，' in who:continue
        if not START.match(action) or action.startswith(('负责的','负责人','代表大会','代表团','代表会议','办公机构','办公室','机关','负责本单位的','管理机构','工作机构','管理部门','负责人员','负责同志','负责领导','负责人','组织的','组织和','主管部门','监督机构','监督管理部门','指定的','批准的','设立的','任命的','按照规定的条件的','授权的','委托的','机关的','领导的','组织部门','负责制','决定的','决定是否','确认的','管理的','管理单位','统一的','规定的','组织、','有关部门','管理委员会','主管机关','管理办公室','组织或','或','以及','会同有关部门的','组织机构','组织应','组织及','组织或者','委托其他','组织参与的','授权组织','决定或者','组织负责','组织在','组织可以','组织不得','按照有关规定由')):continue
        if not offset and not action.startswith(('负责','主管','牵头','会同','统一','组织','共同','依照','按照','依法','制定','审议','监督','行使','决定','实施','协调','根据','承担','开展','对','在','向','领导','管理','建立','听取','召集','主持','设立','提出','编制')):continue
        if re.search('以|向|对|由|如果|时|随着|应当|承担|履行|交给|经批准|涉及|报请|确定|提交|提供|代表选举|经.*批准|所属的|委托|管辖的|负责(?!人)|主管的|管理的|执行|任职|成立|按照|批准|受理|依据|根据|进行|建设.*的建设|享有|领导|选择|出席|参加|当选|指派|担任|参与|指定|审议|调查|授权|受委托|决定|本条|规定|法律|主要是|个别|工作由|报告|适用|会同|联合|组织开展|组织实施|，|；|：',who):continue
        if re.search('的，|，由|，县|，市|，省|，区|，在|，依法由|，有关|，该|，其|，其他|，应|，本|，对|，向|，除|，另|，若|，或|，如|，同时|，各|，原|，未|，依|，待|，则|前，|后，|时，|经.*后|决定是否|负责制|领导下|，需要|，报|，同级|决定的|规定的除外|建设的项目|的职责是|的职能是|的主要职责|的行为|的人员|是本|为本|是指|其他职责由',action):continue
        if action.endswith(('的','后','前','时','或者','期间','之一','以上','以下','中','为止','或者','除','以前','以后','同时','内的','进行的')):continue
        if not all(map(balanced,[start,who,action])):continue
        if action.startswith(('决定','作出决定','审议决定','表决决定','讨论决定')):mode='decision'
        elif action in ('批准','予以批准','审核批准','审查批准','审批通过'):mode='approval'
        elif action.startswith(('会同','共同','协同')):mode='coordination'
        else:mode='routine'
        return LABEL[mode],mode,start,who,action
def select(text):
    if not OFFICE.search(text):return
    x=source(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

'''
def render_clause(tag,kind,quote):
    typ,mode,start,who,action=parse(quote)
    assert typ==kind and start+who+action+'。'==quote
    extra=', '.join(str(mode!=m).lower() for m in ('decision','approval','coordination'))
    return f'''def check_{tag} : Rule :=
  ⟨"{start if len(start)>1 else who}", "{who}", "{action}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    completed check_{tag} e = true ↔ e.sameMatter = true ∧ e.conditions check_{tag}.scope = .yes ∧
    e.identity check_{tag}.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_{tag}.office check_{tag}.task = .yes ∧
    e.recorded check_{tag}.office check_{tag}.task = .yes ∧ routeCheck check_{tag}.route e = .yes :=
  completed_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, false, {extra}] := by rfl'''

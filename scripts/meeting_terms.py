"""每届名义年数与两次会议划定的时间段。"""
import re
from alternatives import SKIP,FILTER,EXTRA,BAD,HAZARDS
from conditional import AVOID
KINDS={'每届会议任期起止核对'}
RULE=re.compile(r'([乡民族镇、人民代表大会]{2,43}?)每届任期(五)年，从(?:本届|每届)([本级乡民族镇、]{0,35}人民代表大会)举行第一次会议开始，到下(?:一)?届\3举行第一次会议为止。')
def parse(q):
    office,_,body=RULE.fullmatch(q).groups()
    return '每届会议任期起止核对',office,5,body
def select(text):
    if '每届任期五年' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    m=RULE.match(x)
    if not m or x.count(m[0])!=1:return
    label,office,years,body=parse(m[0])
    return [label,m[0],[len(office),years,len(body)]]
# 只翻译地方会议条文逐项明写的门槛。各案分别定义输入，避免混同表决与程序资格。
CHAMBER_INTRO='''import Std

/- 仅按本条指定的机关、会议、主体和程序判断下列局部条件。身份、适用条文、例外及事实由外部确认。
重新提出不保证列入议程。同等效力只比较相应解释与所解释法规的效力层级。
自动节选，待人工复核。 -/

namespace LocalLaw.Supplement

'''
CHAMBER_CASES=[
 (r'[^，。；]{0,43}法规解释(?:同|与)[^，。；]{0,16}法规具有同等效力。','地方解释的效力层级','本条授权的解释与对应法规适用时，核对所记录效力层级是否一致。','authorized matchingLaw sameRank'),
 (r'[^，。；]{0,45}(?:组成人员|代表|委员)在[^，。；]{1,52}会议上(?:的)?发言(?:和|、|或者|与)表决，?不受法律追究。','代表发言表决范围','仅指相应代表或组成人员在指定会议上的发言或表决。','eligibleMember inSpecifiedMeeting speechOrVote'),
 (r'[^。；]{0,55}表决未(?:获得|获)?通过的[^。；，]{1,30}案，(?:如果)?提案人认为必须制定[^。；，]{1,21}，可以按(?:照)?[^。；，]{0,30}程序重新提出(?:，[^。；]{1,55})?[。；]','未通过议案重新提出','核对表决未通过、提案人认为必须制定及按规定程序再提的条件。后续议程决定另核。','failedVote proposerFindsNecessary prescribedProcedure'),
 (r'[^。；]{0,50}(?:质询案|议案|法规案|决议草案)[^。；]{0,55}(?:答复|表决)(?:之前|以前|前)，[^。；]{0,34}要求撤回的，经[^。；]{0,32}同意，[^。；]{0,25}即行终止。','撤回后终止审议或质询','只核对本条所列阶段内的撤回请求与有权主体同意。','beforeCutoff properMover withdrawalRequested authorizedAssent'),
 (r'交付表决的议案，有修正案的，先表决修正案。','修正案优先表决','对交付表决且有修正案的议案，核对两次表决的先后次序。','submitted hasAmendment amendmentVotedFirst'),
 (r'[^，。；]{1,36}人民代表大会每届任期五年。','地方会议名义任期','仅核对本条指定的人民代表大会及名义任期五年，不推算具体起止日。','specifiedCongress fiveYears'),
]
CHAMBER_KINDS={z[1] for z in CHAMBER_CASES}
KINDS.update(CHAMBER_KINDS)
def chamber_select(text):
    from duty_evidence import review_segment
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[。；]',x):
        if x.count(q)!=1 or not review_segment(q):continue
        for pat,kind,_,fields in CHAMBER_CASES:
            if re.fullmatch(pat,q):return [kind,q,[len(fields.split()),len(q)]]

def chamber_output(tag,kind,quote):
    pat,_,note,names=next(z for z in CHAMBER_CASES if z[1]==kind)
    assert re.fullmatch(pat,quote)
    fields=names.split()
    ty=' '.join(fields)
    args=' '.join('true' for _ in fields)
    checks=' && '.join(fields)
    claim=' ∧ '.join(f'{field} = true' for field in fields)
    if kind=='地方会议名义任期':
        return f'''-- {note}
def check_{tag} (specifiedCongress : Bool) (years : Nat) : Bool :=
  specifiedCongress && years == 5
theorem rule_{tag} (c : Bool) (n : Nat) :
    check_{tag} c n = true ↔ c = true ∧ n = 5 := by simp [check_{tag}]
example : check_{tag} true 5 = true := rfl
example : check_{tag} true 4 = false := rfl
example : check_{tag} false 5 = false := rfl'''
    misses='\n'.join('example : check_'+tag+' '+' '.join('false' if i==j else 'true' for j in range(len(fields)))+' = false := rfl' for i in range(len(fields)))
    return f'''-- {note}
def check_{tag} ({ty} : Bool) : Bool :=
  {checks}
theorem rule_{tag} ({ty} : Bool) :
    check_{tag} {ty} = true ↔ {claim} := by
  simp [check_{tag}, and_assoc]
example : check_{tag} {args} = true := rfl
{misses}'''

BALLOT_KINDS={'投出票数与投票人数的上界','单张选票人选与应选名额的上界','过半数参选条件','过半数赞成条件','明示任期相同时段核对'}
KINDS.update(BALLOT_KINDS)
BALLOT_INTRO='''import LocalLaw.MeetingTerms

/- 仅判断原文明确的数量关系或任期对应条件。票数与名额须先确定同次选举、同一代表类别和原文指定的分母；
正好一半不算过半数，达到应选名额并未超额。不得单独据此认定选举、选票有效或自动当选。
任期比较使用同一时间尺度的合法起止点，事先核实届次、主体、起算规则和例外，不等于个人实际任职期间。 -/
namespace LocalLaw.Supplement

'''
def ballot_parse(q):
    from scoped_acts import claim_safe
    if not claim_safe(q) or re.search('除外|另有|但|可否|是否|或者.*过半数.*或者|超过半数.*或者|不超过|可以.*过半数',q):return
    if '多于' in q and '有效' in q and re.search('无效|作废',q):
        if re.search('等于或(?:者)?少于投票人数',q) and '多于投票人数' in q and re.search('所投.*票数|投出的选票|投票总数',q):
            return '投出票数与投票人数的上界','ballots','voters'
        if re.search('选票.*所选.*人数',q) and re.search('多于(?:规定的?)?应选(?:的)?(?:代表)?(?:的)?(?:人数|名额)',q) and re.search('等于或(?:者)?少于(?:规定的?)?应选',q):
            return '单张选票人选与应选名额的上界','choices','seats'
    if q.count('过半数')==1 and '或者' not in q and '过半数以上' not in q and '不足' not in q:
        if re.search('过半数(?:参加)?投票，选举有效',q):return '过半数参选条件','voters','electorate'
        if re.search('过半数的?赞成票|过半数赞成通过|过半数的?选票',q) and re.search('当选|通过',q):return '过半数赞成条件','ayes','baseCount'
    if re.search('任期(?:同|与)[^，。；;]{2,68}任期相同',q):return '明示任期相同时段核对','served','reference'
def ballot_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not re.search('多于|过半数|任期相同',q) or x.count(q)!=1:continue
        z=ballot_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]
def ballot_render(tag,kind,quote):
    label,a,b=ballot_parse(quote)
    assert label==kind
    if a=='served':
        return f'''def check_{tag} (start finish refStart refFinish : Nat) : Bool :=
  decide (start = refStart ∧ finish = refFinish)
theorem rule_{tag} (s t l r : Nat) : check_{tag} s t l r = true ↔ s = l ∧ t = r := by
  simp [check_{tag}]
example : check_{tag} 2 7 2 7 = true := rfl
example : check_{tag} 3 8 2 7 = false := rfl
example : check_{tag} 2 6 2 7 = false := rfl'''
    majority='过半数' in kind
    test=f'2 * {a} > {b}' if majority else f'{a} ≤ {b}'
    negative=f'{a} * 2 ≤ {b}' if majority else f'{b} < {a}'
    examples=[(4,8,False),(5,8,True),(4,7,True),(3,7,False)] if majority else [(4,5,True),(5,5,True),(6,5,False)]
    return f'''def check_{tag} ({a} {b} : Nat) : Bool := decide ({test})
theorem rule_{tag} ({a} {b} : Nat) : check_{tag} {a} {b} = true ↔ ¬ ({negative}) := by
  simp only [check_{tag}, decide_eq_true_eq]
  omega
'''+ '\n'.join(f'example : check_{tag} {x} {y} = {str(z).lower()} := rfl' for x,y,z in examples)

APPOINT_KINDS={'提请或提名与具体人事事项','组织构成及任职来源','投票表决方式与适用事项','审议与决定的明示主体'}
KINDS.update(APPOINT_KINDS)
APPOINT_INTRO='''import LocalLaw.MeetingTerms

/- 只对照同一事项明确记载的程序、作出行为的人或组织、动作及其对象。提名或提请核对所列事项与后续办理的对应关系；
组织构成须依原文核实全部组成要求，选举和表决方式须核实所列选择及语境。其他程序、身份、例外及权限外部核实。
这里判断相应记录是否齐备，不断言已经任命、选举有效、审议通过或决定生效。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

'''
APPOINT_VERB=re.compile(r'(?:批准任免|决定任免|决定任命|任免|任命|选举|批准免去|决定免去|免去|撤销|批准撤销|撤换|撤职|补选|推选|决定撤销|批准任命|决定撤职|决定撤换|决定)')
APPOINT_WHO=re.compile('(?:委员会|常委会|政府|代表大会|会议|代表团|审判长|院长|检察长|主席|主任|主席团|省长|市长|区长|县长|州长|组长|秘书长|街道办事处|会员大会|理事会|负责人|工会|行政机关|选民|选举单位|代表|居民|成员|干部|职工|村民|代表会议|党委|党组织|团体|组织|法人|人民法院|人民检察院|监察委员会|人员|工作机构|村民会议|部门|群众|代表小组|委员|理事|社员|业主|人大|主席团|当地居民|村民小组|代表小组会议|主任会议|办公会议|工作小组|代表资格审查委员会|其他人选|业主大会|成员大会|单位|有关方面|出资人|负责人|职工代表大会|法定代表人)$')
def appoint_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('除外|但|原则上|一般|不予|不得|免于|不经|否则|是否|另有|另行|经批准后|无需|除.*外|未能|未经|不再|以外的|不适用|有权要求|有争议|无效|终止|自动|撤销其.*资格|不履行|未通过|无记名方式以外|因故|或者由|所称|是指|非经|不服|认为|暂停|不受|未获得|没有通过|有下列|根据需要|可以不|未当选|未获|不能|例外|方可|始得|构成犯罪|不符合',q):return
    # 提名、提请在原条明确联系到任免事项。将议案本身的通过保留为外部事实。
    m=re.fullmatch(r'((?:[^，]{1,90}，)?)(?:根据|按照|依照|经)([^，]{2,74}?)(?:的)?(提名|提请|推荐|建议)，((?:依法)?[^，]{3,185})(?:，.*)?[。；;]',q)
    if m:
        prefix,actor,op,step=m.groups()
        match=APPOINT_VERB.match(step.removeprefix('依法'))
        if match and APPOINT_WHO.search(actor) and all(balanced(s) for s in (prefix,actor,step)) and not re.search('^.*(?:由|或者|，)|任职资格|任免的|申请|审议的|批准后|的提请|的提名|应当|接受|推荐的|(?:[和及的与或前后时]|须经|应由|决定是否|并报|职责|有关规定|应当|工作中|有关部门)$',step):
            return '提请或提名与具体人事事项',prefix.rstrip('，'),actor,op,step
    for m in re.finditer('采用|采取|实行|进行',q):
        context=q[:m.start()].rstrip('，')
        method=q[m.end():-1].split('，')[0]
        if not context or not balanced(context) or not balanced(method):continue
        if not re.search('表决|投票|选举|选票|罢免|补选|选任|任免|选出|票决|通过.*名单|人事案',context):continue
        if re.search('可以|应否|只能选择|不宜|无须|不能|，除|投票结果|是否|应当通过|适用|可$|不$|应当由$|须经$|[与或及和、]$',context):continue
        if not re.fullmatch(r'(?:无记名|记名|举手|表决器|电子表决|投票|书面|按键|票决|逐人|分别|逐项|逐个|集中|单项|合并|一人一票|差额|等额)[^，]{0,86}(?:方式|表决|投票|选举|投票方式进行|表决方式进行|投票表决|表决方式|投票制|票决制|选举制|形式|表决器|方式进行)',method) or re.search('的，|无法|确有|不便|同意|结果|委员|故障|提名|出席|过半数|决定|或者其他事项',method):continue
        return '投票表决方式与适用事项',context,context,m[0],method
    if q.count('由')!=1 or re.search('自由|理由|提出的|认为|应当由|可以|须由|由.*报请|交由|经由|属于|并由|先由|分别由|提请.*由|.*[的由]决定的|根据.*需要|由其.*委托|有关部门确定的|批准设立|应由|委托.*由|由.*指定的|由.*决定是否|建议由|主要由|授权.*决定|或者.*提请|经.*同意|报.*批准后',q):return
    subject,body=q[:-1].split('由')
    head=subject.rstrip('，')
    step=body.split('，')[0]
    if not 2<=len(head)<=177 or not balanced(head) or not balanced(step) or re.search('(?:[按向与和或及未将要在把需为须由]|出席|成员中|设立的|选举产生的|本应|直接|推选的|同意|决定|委托|移交|应当|提交|可以|确定|允许|不再|另行|经|再|交|一律|统筹|然后|具体|通常|分别|提议|主动|对其|根据|立法权|依法|审议时)$|不得|未按|指定的|建议.*的|名额的|，但|提名的|任免的|决定是否|未批准的',head):return
    m=re.fullmatch(r'(.{2,166}?)(依法|直接|分别|共同|统一|间接|集体|以无记名投票方式|从代表中|从本级人民代表大会代表中|在代表中)?(选举产生|选出|选举和罢免|选举或者罢免|推选产生|选举|罢免|任免|任命|决定任命|决定任免|补选|任免或罢免|推举|推荐|组成|担任|指定|推选|提名|提请任免|审议|审查批准|审查和批准|审议决定|讨论决定|审议通过|审查|表决|批准|决定|提出|召集和主持|主持|召集|讨论通过|批准任免|选举或者推选产生|从中推选)',step)
    if not m:return
    who,adv,op=m.groups('')
    if not balanced(who) or re.search('^(?:于|此|其|下列|以上|其余|有关方面)|[，]|交由|报请|授权|选举的|选出.*的|承担|负责|根据|委托|报.*审|举行|提交|报送|申报|采用|具体办法|提请|送交|召集人|推荐的|确定的|决定的|规定的|提名的|提交.*审议|应当|报经|[^、]主持.*[的，]|通知|召开|批准的|审查的|^代表人数|(?:[的和及应或与在依或、由]|先行|确定|提议|指定|授权|委托|之中|参加|依照|根据|按照|依法|首先|开展|决定|负责|审议|协商|同意|选举|推荐|选任|交付|通过|报经|审查|提出)$',who):return
    if not APPOINT_WHO.search(who):return
    if op in ('批准','决定','提出','审议','审查','表决','审查批准','审查和批准','审议决定','讨论决定','审议通过','召集和主持','主持','召集','讨论通过'):
        mode='审议与决定的明示主体'
    else:mode='组织构成及任职来源'
    return mode,head,who,adv+op,head

def appoint_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not re.search('由|采用|实行|提请|提名|推荐|建议|采取|进行',q) or x.count(q)!=1:continue
        z=appoint_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

def appoint_render(tag,kind,quote):
    label,ctx,who,verb,item=appoint_parse(quote)
    assert label==kind and who in quote and verb in quote and item in quote
    scope=ctx or '本条共同前提及权限'
    return f'''def check_{tag} (applicable : String → Bool) (verified : String → String → String → Bool)
    (sameMatter exceptionFound : Bool) : Bool :=
  sameMatter && applicable "{scope}" && !exceptionFound && verified "{who}" "{verb}" "{item}"
theorem rule_{tag} (s : String → Bool) (r : String → String → String → Bool) (linked exempt : Bool) :
    check_{tag} s r linked exempt = true ↔ linked = true ∧ s "{scope}" = true ∧ exempt = false ∧
    r "{who}" "{verb}" "{item}" = true := by
  simp [check_{tag}, and_assoc]
example : check_{tag} (fun _ => true) (fun _ _ _ => true) true false = true := rfl
example : check_{tag} (fun _ => true) (fun _ _ _ => true) false false = false := rfl
example : check_{tag} (fun _ => false) (fun _ _ _ => true) true false = false := rfl
example : check_{tag} (fun _ => true) (fun _ _ _ => false) true false = false := rfl
example : check_{tag} (fun _ => true) (fun _ _ _ => true) true true = false := rfl'''

PROCEDURE_TAGS={'经':'经指定机关办理的程序前提','未经':'未经批准等前提的核验','报':'报请办理环节与受文机关','提请':'提请议决的对象和环节','向':'向特定机关报告或申请','报请':'报请议决环节与受文机关','提交':'提交审议的机关和环节','报经':'报经批准等前提核验','由':'明示办理机关与程序步骤','':'机关与会议行为对应'}
PROCEDURE_KINDS=set(PROCEDURE_TAGS.values())
KINDS.update(PROCEDURE_KINDS)
PROCEDURE_INTRO='''import Std

/- 仅核对同版本、同一事项中，所引机关和程序行为的对应关系。节选可止于表决、批准等动词。
提交和报请以提交记录为准，不能替代通过或批准。经、未经两类仅检查指明的程序前提。
未提供记录不等于已确认没有进行。其余条件、例外、地域、会议届次和后续法律效果另核。 -/
namespace LocalLaw.Supplement

'''
PROC_BODY=(r'人民代表大会常务委员会|人民代表大会主席团|人民代表大会专门委员会|人民代表大会|人大常委会|人大主席团|'
           r'常务委员会主任会议|常委会主任会议|常务委员会|主任会议|大会主席团|主席团会议|主席团|常委会|专门委员会|'
           r'人大代表|代表大会代表|人民代表大会代表|常务委员会组成人员|常务委员会工作机构|代表团|'
           r'人民政府|主管部门|行政主管部门|管理委员会|管理机构|行政管理部门|监督管理部门|行政部门|'
           r'主管机关|登记机关|审批机关|人民法院|人民检察院|主管机构|主管单位|政府有关部门|自治州人民政府')
PROC_WORDS=(r'审议通过|审议决定|听取和审议|听取并审议|讨论决定|听取和讨论|审核同意|审查批准|审查同意|审核批准|'
            r'审议批准|表决通过|选举产生|提出申请|作出决定|作出决议|审议表决|讨论通过|审议和批准|组织实施|'
            r'审核|决定|听取|选举|任命|审议|受理|办理|制定|确定|批准|召集|通过|公布|审查|讨论|表决|备案|核准|'
            r'报告|监督|同意|撤销|设立|审定|任免|编制|建立|免职|授予|委托|确认|登记|审理|解释|印发|签发|公告|'
            r'行使|核定|发布|指定|制订|颁发|提名|推荐|提出|颁布|申请|登记备案|备案审查|审查备案|审议修改|提请|签署|评议')
PROC_HEAD=re.compile(r'(未经|报经|提请|报请|提交|报|向|经|由|)([一-龥、（）、()]{0,38}?(?:'+PROC_BODY+r'))(会议|依法|每年|分别|集体|共同|应当|可以|必须|有权|负责|全体会议|统一|另行|及时|进行)?('+PROC_WORDS+r')')
PROC_DIRECT=re.compile(r'^(?:(?:本|各|上|下|同|县|市|省|地|区|乡镇|乡|镇|村|州|本市|本省|本区|自治州|自治区|本自治州|本自治区|设区的市|市辖区|本级|同级|上级|下级|县级以上|本届|新一届|上一级|区县|县级|地方|常务委员会|有关|相关|大会|街道|市级|地方各级|市、县|各级|本行政区域|县级以上地方|乡（镇）|市和区|省、市、县|经济特区|省、自治区、直辖市|乡、民族乡、镇|省和设区的市|(?:省|自治区|各|市)级以上|县（市、区）|乡、镇|本级地方|市、县（市、区）|市、区|本级各|各专门|常委会)级?)?(?:'+PROC_BODY+r')$')
PROC_BAD=re.compile('武|火工|军|防空|警|爆|防范|战备|动员|卫戍|公安|应急防护|刑事|监控|枪|生物|检疫|防疫|病毒|实验|兽|疫|保密|反恐|制毒|安防|侦查|病虫|检测|传染|麻醉|药|医疗|卫生检验|放射|危险|种苗|安检|战时|应急操作|安全检查|血|毒|治安|作战')
def proc_parse(q):
    from local_referrals import basis_safe
    m=PROC_HEAD.fullmatch(q)
    if not m or not basis_safe(q) or PROC_BAD.search(q):return
    link,org,mode,step=m.groups()
    if not basis_safe(org) or re.search('有权|其中|主体|出席|申请|规定|审批的|^由|基因|实验室|辐射|特种设备安全|动物保护|应当|通过|审议|提出|备案|同意|决定|批准|经办|会同|指定|命令|交付|作出|编制|按照|根据|必须|有关的|关于|提名|代表团团长|办理|应由|设立|由|代表大会会议|选举|委托|组织.*实施|或者|受理|要求|确认|职责|以外|审查|审定|依法|有关部门的|所属|授权|登记的|各自|处理|向|之前|立法|报送|审理|采取|发表|编制|提交|审议|确定|制定|提请|不是|但|派驻|登记管理的|报经|监督下|核准|批准的|所在的|建议|名单|^按照|^的|^并|^对|^有权|实际|推荐|依法|牵头|实施|履行|以.*名义|本条例|审批权|批准后|审计|有关机关和|组织的|按|组成的|[^区市县州]的',org):return
    if not PROC_DIRECT.fullmatch(org):
        if not link or len(org)>32 or not re.search('部门|机构|委员会|机关|人民政府|人民法院|检察院|单位',org):return
        if re.search('^一|^两|^三|次|货主|在(?!地)|非|应|要|再|由|于|组织|受|须|已经|向|并|同时|设在|领导|协助|进行|安排|其他|提交|超过|可以|有下列|在.*内|和其|申报|有批准|送|各级.*以上|请|与|具有|后的|行使|通知|职责|代表.*代表|听取|报告|执法人员|范围|认定|许可|有关地方|经|本.*制定|报|执行|领域|出具|行文|讨论|会后|获得',org):return
    if link in ('经','未经','报经') and step not in ('审核','批准','同意','确认','核准','审议通过','表决通过','审查批准','审议批准','审核同意','讨论通过','选举','任命','审查同意','决定','审议决定','登记','审核批准','审议','审查','核定','通过','讨论','讨论决定'):return
    if link=='向' and step not in ('报告','申请','提出申请','备案','提请','提出'):return
    if link in ('报','提交','报请','提请') and step not in ('审批','审议','讨论','通过','表决','审查','批准','决定','审查批准','讨论决定','备案','审议批准','核准','审议决定','同意','审核','审定','确认','核定','审议通过','任命','任免','登记','选举','免职'):return
    if link not in ('','由') and mode and mode!='会议' and mode!='全体会议':return
    return PROCEDURE_TAGS[link],link,org,mode or '',step
def proc_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for line in re.split('[，,。；;：:]',x):
        for m in re.finditer('未经|报经|提请|报请|提交|报|向|经|由|^',line):
            z=PROC_HEAD.match(line,m.start())
            if not z or x.count(z[0])!=1:continue
            pre=line[:z.start()];post=line[z.end():]
            if pre and not z[1]:continue
            if z[4]=='通过' and z[1] not in ('经','报经','未经','提请','报请','提交'):continue
            if (z[4] in ('监督','审议','报告','批准','同意','决定') and re.match('^(?:下|权|书|机关|或者|与否|前置|法|制度|的方式)',post)):continue
            if z[1] in ('报','经','由','向') and pre.endswith(('提','转','信','请','交','关于','以','申请','本应','确定','要求','告诉','反','需征','进行','建议','提供','避免','被','监督','确认')):continue
            if pre and re.search('不|是否|须由|无须|免于|除|无需|否|不得|免予|未经|尚未|未能|没有|拒绝|缺少|应否|不予|已经|不必|应当知道|审查.*的|否定|未$|免$|(?:交|受|自|借|案|理|事|所|但|只有|限|会同|由|仅|负责|送|委托|原|选举|行政|呈|需要|未作|征求|依照|属于|自由|因|规定|告知|自|是|不经|根据|应|向)$',pre):continue
            if re.match('^(?:人|部门|机关|文件名称|职能|事项|工作机构|会议|规则|权限|权|书|或者|之日|后生效的|委托的|情况|范围|委员|对象|机构|中心|人选|工作委员会|法|制度|单位|结果|标准|办法|名额|程序|期限|实施细则|机关|管理部门|手续|组成|级别|方案的|权力|公报|通知书|结果的|材料|方式|条例|与否|数据|文件的|意见的|期间|议案的|法定)',post):continue
            if not z[1] and re.search('的(?:情况|立法|事项|机关|文件|决定|报告|规定|结果|规则|意见|程序|内容|要求|人员|办法|对象|制度|相关|代表|方案|条件)|^的|依据.*规定|^实施的',post):continue
            v=proc_parse(z[0])
            if v:return [v[0],z[0],list(map(len,v[1:]))]
def proc_render(tag,kind,quote):
    typ,link,org,mode,step=proc_parse(quote)
    assert typ==kind and link+org+mode+step==quote
    absent=link=='未经'
    needed='false' if absent else 'true'
    wrong='true' if absent else 'false'
    act=({'报':'报送','提请':'提请','提交':'提交','报请':'报请'}.get(link,'')+mode+step)
    return f'''def check_{tag} (authority phase : String) (sameMatter scope : Bool) (onRecord : Option Bool) : Bool :=
  authority == "{org}" && phase == "{act}" && sameMatter && scope && onRecord == some {needed}
theorem rule_{tag} (who act : String) (same scope : Bool) (status : Option Bool) :
    check_{tag} who act same scope status = true ↔ who = "{org}" ∧ act = "{act}" ∧
      same = true ∧ scope = true ∧ status = some {needed} := by
  simp [check_{tag}, and_assoc]
example : check_{tag} "{org}" "{act}" true true (some {needed}) = true := by decide
example : check_{tag} "{org}" "{act}" true true (some {wrong}) = false := by decide
example : check_{tag} "{org}" "{act}" true true none = false := by decide
example : check_{tag} "另一机关" "{act}" true true (some {needed}) = false := by decide
example : check_{tag} "{org}" "另一环节" true true (some {needed}) = false := by decide'''

LOCAL_LIMITS={
    '一次选举单一投票权':r'(?:每一选民(?:或者代表)?(?:只能参加一个选区的选举，)?在一次选举中只有一个投票权。|在一次选举中，每一选民或者代表只有一个投票权，)',
    '单一选区登记限制':r'每一选民只能在一个选区进行选民登记。',
    '补选后选区名额上限':r'补选县级和乡(?:级|\(镇\)|（镇）)人民代表大会代表，一个选区(?:在|经)补选代表后，代表不应超过三名。',
    '乡镇首会两个月期限':r'(?:乡、民族乡、镇|乡镇)人民代表大会每届第一次会议，?在本届人民代表大会代表选(?:出|举完成)后的两个月内举行。',
    '本地婚假增加日数':r'依法办理结婚登记的夫妻，除享受国家规定的婚假外，增加假期七日。',
    '三类体育活动举办频率':r'市综合性运动会每四年至少举办一次，县（市）、区运动会每两年至少举办一次，街道、乡（镇）单项体育比赛每年至少举办一次。'}
LOCAL_LIMIT_KINDS=set(LOCAL_LIMITS)
KINDS.update(LOCAL_LIMIT_KINDS)
LIMIT_INTRO='''import Std

/- 选举中按同一主体和同一次选举核对投票权数量，不将其等同于投票次数。资格、实际登记及其他条件另核。
首会以选出或完成选举后的起算日和两个月届满日作为外部日历输入，不能把两个月换算成固定天数。
婚假输入为国家规定天数，体育活动次数按本条相应周期统计。 -/
namespace LocalLaw.Supplement

'''
def local_limit_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.split('[；;]',body):
        for item in re.findall(r'[^。]+。',q):
            for kind,pat in LOCAL_LIMITS.items():
                m=re.match(pat,item)
                if m and body.count(m[0])==1:return [kind,m[0],[len(m[0])]]
def local_limit_render(tag,kind,q):
    assert re.fullmatch(LOCAL_LIMITS[kind],q)
    if kind=='本地婚假增加日数':
        return f'''def localDays_{tag} (lawfulMarriage : Bool) (baseDays : Nat) : Option Nat :=
  if lawfulMarriage then some (baseDays + 7) else none
theorem rule_{tag} (ok : Bool) (n : Nat) :
    localDays_{tag} ok n = some (n+7) ↔ ok = true := by simp [localDays_{tag}]
example : localDays_{tag} true 4 = some 11 := rfl
example : localDays_{tag} false 4 = none := rfl'''
    if kind=='乡镇首会两个月期限':
        return f'''def onTime_{tag} (firstMeeting : Bool) (firstDay twoMonthEnd held : Nat) : Prop :=
  firstMeeting = true ∧ firstDay ≤ held ∧ held ≤ twoMonthEnd
theorem rule_{tag} (a b : Nat) (h : a ≤ b) : onTime_{tag} true a b b :=
  ⟨rfl, h, Nat.le_refl b⟩
example : onTime_{tag} true 10 70 10 := ⟨rfl, Nat.le_refl _, by decide⟩
example : ¬ onTime_{tag} true 10 70 71 := by simp [onTime_{tag}]
example : ¬ onTime_{tag} true 10 70 9 := by simp [onTime_{tag}]'''
    if kind=='三类体育活动举办频率':
        return f'''def frequency_{tag} (cityFourYears countyTwoYears localYear : Nat) : Bool :=
  decide (1 ≤ cityFourYears ∧ 1 ≤ countyTwoYears ∧ 1 ≤ localYear)
theorem rule_{tag} (a b c : Nat) :
    frequency_{tag} a b c = true ↔ 1 ≤ a ∧ 1 ≤ b ∧ 1 ≤ c := by simp [frequency_{tag}]
example : frequency_{tag} 1 1 1 = true := rfl
example : frequency_{tag} 3 0 1 = false := rfl
example : frequency_{tag} 1 2 0 = false := rfl'''
    target,measure,cmp,limit={
        '单一选区登记限制':('oneVoter','registrationDistricts','≤',1),
        '一次选举单一投票权':('qualifiedInThisElection','votingRights','=',1),
        '补选后选区名额上限':('coveredByElection','totalRepresentativesAfter','≤',3)}[kind]
    return f'''def limit_{tag} ({target} : Bool) ({measure} : Nat) : Bool :=
  {target} && decide ({measure} {cmp} {limit})
theorem rule_{tag} (covered : Bool) (n : Nat) :
    limit_{tag} covered n = true ↔ covered = true ∧ n {cmp} {limit} := by simp [limit_{tag}]
example : limit_{tag} true {limit} = true := rfl
example : limit_{tag} true {limit+1} = false := rfl
example : limit_{tag} false {limit} = false := rfl'''

CIVIC_LABELS={'day':'地方活动日的日期和历法','month':'地方活动月的月份和历法','week':'指定日期所在周的归属','span':'按起止月日核对年度区间'}
CIVIC_KINDS=set(CIVIC_LABELS.values())
KINDS.update(CIVIC_KINDS)
CIVIC_INTRO='''import Std

/- 限于所引地方条款的活动日、活动月、所在周和年度区间。输入须为适用地区、同一活动及对应历法下的真实日期。
   公历和农历不得混用，不作历法换算。所在周使用同一年同一周序口径下的周标识。
   区间两端按原文所列自然日计入，跨年项目以起始年为准。其他资格、任务及例外另核。 -/
namespace LocalLaw.Supplement

'''
CIVIC_N=r'[0-9０-９一二三四五六七八九十]{1,3}'
CIVIC_RE=re.compile(r'(每年的?)(农历)?('+CIVIC_N+r')月(?:(初九|'+CIVIC_N+r'日))?(?:(?:至|－)(次年)?(?:('+CIVIC_N+r')月)?('+CIVIC_N+r')日)?(?:（重阳节）|重阳节|["“](?:中华慈善日|世界红十字日)["”]|世界读书日|世界传统医药日同时)?(所在的?周)?为([一-龥·“”"]{2,30})')
def civic_number(token):
    if token=='初九':return 9
    if token.isdecimal():return int(token)
    tab='零一二三四五六七八九'
    if '十' not in token:return tab.index(token)
    a,b=token.split('十')
    return (tab.index(a) if a else 1)*10+tab.index(b or '零')
def civic_parts(q):
    from consequence_checks import SKIP,EXTRA,FILTER
    if any(rx.search(q) for rx in (SKIP,EXTRA,FILTER)):return
    m=CIVIC_RE.fullmatch(q)
    if not m or not m[9].strip('“”"').endswith(('宣传日','活动日','宣传月','消防日','消防安全月','健身日','健身月','志愿者日','服务月','年节','老人节','敬老日','敬老月','阅读月','活动月','宣传周','慈善周','博爱周','读书周','阅读周','爱鸟周','植树节','结息年度','防火期','禁渔期')):return
    month=civic_number(m[3]);day=civic_number(m[4].removesuffix('日')) if m[4] else 0
    if not 1<=month<=12 or not 0<=day<=31:return
    if m[8] and not day:return
    if m[7]:
        last=civic_number(m[6] or m[3]);final=civic_number(m[7])
        if not day or (month*100+day>last*100+final)!=('次年' in q):return
        return 'span',[month,day,last,final,int('次年' in q)]
    return ('week' if m[8] else 'day' if day else 'month'),[month,day,int(bool(m[2]))]
def civic_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in CIVIC_RE.finditer(x):
        q=m[0]
        if x.count(q)!=1 or (m.start() and x[m.start()-1] not in '，。；为定'):continue
        if m.end()!=len(x) and x[m.end()] not in '，。；;':continue
        z=civic_parts(q)
        if z:return [CIVIC_LABELS[z[0]],q,z[1]]
def civic_render(tag,kind,quote):
    key,v=civic_parts(quote)
    assert kind==CIVIC_LABELS[key]
    m,d,t=v[:3]
    if key=='week':
        return f'''def eventWeek_{tag} (sameYear : Bool) (weekOf : Nat → Nat → Nat) (candidate : Nat) : Bool :=
  sameYear && decide (candidate = weekOf {m} {d})
theorem rule_{tag} (y : Bool) (w : Nat → Nat → Nat) (n : Nat) :
    eventWeek_{tag} y w n = true ↔ y = true ∧ n = w {m} {d} := by simp [eventWeek_{tag}]
example : eventWeek_{tag} true (fun a b => a * 100 + b) {m*100+d} = true := rfl
example : eventWeek_{tag} false (fun _ _ => 10) 10 = false := rfl
example : eventWeek_{tag} true (fun _ _ => 10) 11 = false := rfl'''
    if key=='span':
        a=m*100+d;b=t*100+v[3];y=v[4]
        return f'''def annualPeriod_{tag} (startYear y m d : Nat) : Bool :=
  decide (startYear * 10000 + {a} ≤ y * 10000 + m * 100 + d ∧
    y * 10000 + m * 100 + d ≤ (startYear + {y}) * 10000 + {b})
theorem rule_{tag} (sy y m d : Nat) :
    annualPeriod_{tag} sy y m d = true ↔
    sy * 10000 + {a} ≤ y * 10000 + m * 100 + d ∧ y * 10000 + m * 100 + d ≤ (sy + {y}) * 10000 + {b} := by
  simp [annualPeriod_{tag}]
example : annualPeriod_{tag} 2020 2020 {m} {d} = true := by decide
example : annualPeriod_{tag} 2020 {2020+y} {t} {v[3]} = true := by decide
example : annualPeriod_{tag} 2020 2019 12 31 = false := by decide
example : annualPeriod_{tag} 2020 {2021+y} 1 1 = false := by decide'''
    lunar='true' if t else 'false'
    other='false' if t else 'true'
    slot=' day' if d else ''
    cond=f' ∧ day = {d}' if d else ''
    date=f' {d}' if d else ''
    return f'''def observed_{tag} (lunar : Bool) (month{slot} : Nat) : Bool :=
  decide (lunar = {lunar} ∧ month = {m}{cond})
theorem rule_{tag} (b : Bool) (month{slot} : Nat) :
    observed_{tag} b month{slot} = true ↔ b = {lunar} ∧ month = {m}{cond} := by
  simp [observed_{tag}]
example : observed_{tag} {lunar} {m}{date} = true := by decide
example : observed_{tag} {other} {m}{date} = false := by decide
example : observed_{tag} {lunar} {m%12+1}{date} = false := by decide'''

CIVICS_MIX=re.compile(r'(?:经常性?教育|集中性?教育|普及教育|重点教育|理论教育|行为教育|养成教育|实践教育|课堂教学|课外活动)(?:与|和|同)(?:经常性?教育|集中性?教育|普及教育|重点教育|理论教育|行为教育|养成教育|实践教育|课堂教学|课外活动)相结合')
CIVICS_MAIN=re.compile(r'(?:接受国防教育是公民(?:依法享有的权利和应尽的义务|享有的权利和应尽的义务|的权利和义务)|全民参与、长期坚持、讲求实效|(?:国防)?教育分为(?:普及教育和重点教育|重点教育和普及教育|普及教育、重点教育|重点教育、普及教育))')
CIVICS_PLEDGE=re.compile(r'我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐(?:美丽)?的社会主义现代化(?:强国|国家)(?:而努力奋斗|而奋斗|努力奋斗)[！!。]')
CIVICS_CORE_KINDS={'地方宣誓条款的承诺次序','公民教育的权利及义务并存','教育方式结合与方针要素','教育类别的明示区分'}
KINDS.update(CIVICS_CORE_KINDS)
CIVICS_CORE_INTRO='''import Std

/- 对地方宣誓条款按标点切分，核对各段及次序。只处理档案条文中列出的誓词，仪式、时间及人员另核。
   公民教育中有序对依次表示权利和义务，两者可以同时存在。方式结合须同时核实两种方式及二者结合的事实；一般方针各要素分别检验。
   分类只核对条文列出的教育类别。具体教学内容、义务承担及实际效果不在本分支。 -/
namespace LocalLaw.Supplement

'''
def civics_core_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '誓词' in src:
        x=CIVICS_PLEDGE.search(src)
        if x and src.count(x[0])==1:return ['地方宣誓条款的承诺次序',x[0],[len(x[0])]]
    for m in CIVICS_MIX.finditer(src):
        q=m[0];rest=src[m.end():]
        while rest.startswith(('、','，')):
            tail=CIVICS_MIX.match(rest[1:])
            if not tail:break
            q+=rest[0]+tail[0];rest=rest[1+tail.end():]
        if src.count(q)!=1 or any(z.search(q) for z in (SKIP,FILTER,EXTRA)):continue
        if any(len(set(re.split('和|同|与',z[:-3])))!=2 for z in CIVICS_MIX.findall(q)):continue
        return ['教育方式结合与方针要素',q,[len(CIVICS_MIX.findall(q))]]
    for m in CIVICS_MAIN.finditer(src):
        q=m[0]
        if src.count(q)!=1 or any(z.search(q) for z in (SKIP,FILTER,EXTRA)):continue
        if '权利' in q:return ['公民教育的权利及义务并存',q,[2]]
        if '分为' in q:return ['教育类别的明示区分',q,[2]]
        return ['教育方式结合与方针要素',q,[3]]
def civics_core_render(tag,kind,quote):
    if kind=='地方宣誓条款的承诺次序':
        seq='['+', '.join('"'+w+'"' for w in re.split(r'[：，、]',quote[:-1]))+']'
        return f'''def orderedPledge_{tag} : List String := {seq}
def pledge_{tag} (parts : List String) : Bool := decide (parts = orderedPledge_{tag})
theorem rule_{tag} (xs : List String) :
    pledge_{tag} xs = true ↔ xs = orderedPledge_{tag} := by simp [pledge_{tag}]
example : pledge_{tag} {seq} = true := by decide
example : pledge_{tag} orderedPledge_{tag}.reverse = false := by decide
example : pledge_{tag} orderedPledge_{tag}.tail = false := by decide'''
    if '分为' in quote:
        return f'''def educationKind_{tag} (category : String) : Bool := decide (category ∈ ["普及教育", "重点教育"])
theorem rule_{tag} (s : String) :
    educationKind_{tag} s = true ↔ s = "普及教育" ∨ s = "重点教育" := by simp [educationKind_{tag}]
example : educationKind_{tag} "重点教育" = true := by decide
example : educationKind_{tag} "教学地点" = false := by decide'''
    if '权利' in quote:
        return f'''def dualStatus_{tag} (citizen : Bool) : Option (Bool × Bool) :=
  if citizen then some (true, true) else none
theorem rule_{tag} (c right duty : Bool) :
    dualStatus_{tag} c = some (right, duty) ↔ c = true ∧ right = true ∧ duty = true := by
  cases c <;> cases right <;> cases duty <;> decide
example : dualStatus_{tag} true = some (true, true) := by decide
example : dualStatus_{tag} true ≠ some (true, false) := by decide
example : dualStatus_{tag} false = none := by decide'''
    names=[]
    for m in CIVICS_MIX.findall(quote):
        names.extend(re.split('和|同|与',m[:-3])+[m])
    if not names:names=quote.split('、')
    prop=' ∧ '.join(f'has "{x}" = some true' for x in names)
    return f'''def combinedStudy_{tag} (has : String → Option Bool) : Bool := decide ({prop})
theorem rule_{tag} (has : String → Option Bool) :
    combinedStudy_{tag} has = true ↔ {prop} := by simp [combinedStudy_{tag}]
example : combinedStudy_{tag} (fun _ => some true) = true := by decide
example : combinedStudy_{tag} (fun n => some (n != "{names[-1]}")) = false := by decide
example : combinedStudy_{tag} (fun _ => none) = false := by decide'''

CITY_CASE_TEXT={
 '乡、镇的人民代表大会代表出缺时，由原选区补选。':'乡镇代表出缺的补选选区',
 '志愿者向志愿者组织提出申请，经志愿者组织批准，成为注册志愿者。':'志愿者申请及组织批准',
 '志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、医疗卫生、科技推广、环境保护、抢险救灾、青少年服务、治安防范、法律援助、社区服务、大型社会公益活动的服务等社会公益服务。':'志愿服务的明列公益类别',
 '志愿者组织和志愿者与志愿服务对象之间是自愿、平等和互相尊重的服务与被服务关系。':'志愿服务双方的关系及原则',
 '志愿服务经费由政府支持、社会捐赠、基金收益和其他合法收入组成。':'志愿服务的经费来源'}
CITY_CASE_KINDS=set(CITY_CASE_TEXT.values())
KINDS.update(CITY_CASE_KINDS)
CITY_CASE_INTRO='''import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

'''
def city_case_select(text):
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if q in CITY_CASE_TEXT:return [CITY_CASE_TEXT[q],q,[len(q)]]
def city_case_render(tag,kind,quote):
    assert CITY_CASE_TEXT[quote]==kind
    if kind=='乡镇代表出缺的补选选区':
        return f'''def byElection_{tag} (townOrTownship vacant : Bool) (original : Nat) : Option Nat :=
  if townOrTownship && vacant then some original else none
theorem rule_{tag} (old candidate : Nat) :
    byElection_{tag} true true old = some candidate ↔ old = candidate := by simp [byElection_{tag}]
example : byElection_{tag} true true 8 = some 8 := by decide
example : byElection_{tag} true true 8 ≠ some 9 := by decide
example : byElection_{tag} true false 8 = none := by decide'''
    if kind=='志愿者申请及组织批准':
        return f'''def registered_{tag} (volunteer appliedTo approvedBy : Nat)
    (application approval : Nat → Nat → Bool) : Bool :=
  decide (appliedTo = approvedBy ∧ application volunteer appliedTo = true ∧ approval volunteer approvedBy = true)
theorem rule_{tag} (v a b : Nat) (x y : Nat → Nat → Bool) (h : a ≠ b) :
    registered_{tag} v a b x y = false := by simp [registered_{tag}, h]
example : registered_{tag} 1 7 7 (fun _ _ => true) (fun _ _ => true) = true := by decide
example : registered_{tag} 1 7 7 (fun _ _ => true) (fun _ _ => false) = false := by decide
example : registered_{tag} 1 7 7 (fun _ _ => false) (fun _ _ => true) = false := by decide'''
    if kind=='志愿服务的明列公益类别':
        opts=quote.split('包括',1)[1].split('等社会公益服务')[0].split('、')
        assert len(opts)==13
        seq='['+', '.join('"'+x+'"' for x in opts)+']'
        return f'''def listedService_{tag} (s : String) : Bool := decide (s ∈ {seq})
theorem rule_{tag} (s : String) :
    listedService_{tag} s = true ↔ s ∈ {seq} := by simp [listedService_{tag}]
example : listedService_{tag} "帮老助幼" = true := by decide
example : listedService_{tag} "大型社会公益活动的服务" = true := by decide
example : listedService_{tag} "未列项目" = false := by decide'''
    if kind=='志愿服务双方的关系及原则':
        return f'''def voluntaryRelation_{tag} (provider : String) (recipient voluntary equal mutualRespect : Bool) : Bool :=
  decide (provider ∈ ["志愿者组织", "志愿者"] ∧ recipient = true ∧ voluntary = true ∧ equal = true ∧ mutualRespect = true)
theorem rule_{tag} (p : String) (r v e : Bool) :
    voluntaryRelation_{tag} p r v e false = false := by simp [voluntaryRelation_{tag}]
example : voluntaryRelation_{tag} "志愿者" true true true true = true := by decide
example : voluntaryRelation_{tag} "志愿者组织" true false true true = false := by decide
example : voluntaryRelation_{tag} "志愿者" true true false true = false := by decide'''
    return f'''inductive Funding_{tag} where
  | government | socialDonation | fundProceeds | other (lawful : Option Bool)
def incomeSource_{tag} : Funding_{tag} → Bool
  | .government | .socialDonation | .fundProceeds => true
  | .other legal => decide (legal = some true)
theorem rule_{tag} (status : Option Bool) :
    incomeSource_{tag} (.other status) = true ↔ status = some true := by simp [incomeSource_{tag}]
example : incomeSource_{tag} .socialDonation = true := by decide
example : incomeSource_{tag} (.other (some true)) = true := by decide
example : incomeSource_{tag} (.other (some false)) = false := by decide
example : incomeSource_{tag} (.other none) = false := by decide'''

BALLOT_TEXT=re.compile(r'(?:依照法律被剥夺政治权利的人，?没有选举权和被选举权|(?:精神病患者|精神障碍患者)不能行使选举权利的，经选举委员会确认，不列入选民名单|经人民检察院或者人民法院决定，在被羁押期间，?停止行使选举权利|年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权。依照法律被剥夺政治权利的人除外。)')
BALLOT_DETAIL_KINDS={'剥夺政治权利与两项选举权能','选民登记所需的独立确认','停止行使选举权利的决定来源和时间','村民选举的年龄门槛与例外'}
KINDS.update(BALLOT_DETAIL_KINDS)
BALLOT_DETAIL_INTRO='''import Std

/- 地方条文的局部翻译。只核对本条明列条件，不对个人作法律或医学判断。
   确认权利状态、不能行使权利及主管机关决定均取自外部查证。未明不等同否定，不能只看诊断名称或仅凭羁押作结论。
   涉及村民年龄时以原条所定截止日的实足周岁为准。二元组第一项为选举权，第二项为被选举权。
   羁押期间的分支以原条限定的案件、对象及程序阶段均满足为前提，不推及其他羁押情形。 -/
namespace LocalLaw.Supplement

'''
def ballot_detail_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in BALLOT_TEXT.finditer(src):
        q=m[0]
        if src.count(q)!=1 or (m.start()>0 and src[m.start()-1] not in '，。；：、'):continue
        if q.startswith('年满'):label='村民选举的年龄门槛与例外'
        elif q.startswith('经人民'):label='停止行使选举权利的决定来源和时间'
        elif q.startswith('依照法律'):label='剥夺政治权利与两项选举权能'
        else:label='选民登记所需的独立确认'
        return [label,q,[len(q)]]
def ballot_detail_render(tag,kind,quote):
    if quote.startswith('年满'):
        return f'''def villageBallot_{tag} (villager : Bool) (age : Nat) (deprived : Option Bool) : Bool :=
  decide (villager = true ∧ 18 ≤ age ∧ deprived = some false)
theorem rule_{tag} (v : Bool) (a : Nat) (d : Option Bool) :
    villageBallot_{tag} v a d = true ↔ v = true ∧ 18 ≤ a ∧ d = some false := by simp [villageBallot_{tag}]
example : villageBallot_{tag} true 18 (some false) = true := by decide
example : villageBallot_{tag} true 17 (some false) = false := by decide
example : villageBallot_{tag} true 18 (some true) = false := by decide
example : villageBallot_{tag} true 20 none = false := by decide'''
    if quote.startswith('经人民'):
        return f'''def suspension_{tag} (coveredCase duringCustody procuratorDecision courtDecision : Bool) : Bool :=
  coveredCase && duringCustody && (procuratorDecision || courtDecision)
theorem rule_{tag} (a p c : Bool) : suspension_{tag} a false p c = false := by simp [suspension_{tag}]
example : suspension_{tag} true true true false = true := by decide
example : suspension_{tag} true true false true = true := by decide
example : suspension_{tag} true true false false = false := by decide
example : suspension_{tag} false true true true = false := by decide'''
    if quote.startswith('依照法律'):
        return f'''def rightsLoss_{tag} (legallyDeprived : Option Bool) : Option (Bool × Bool) :=
  if legallyDeprived = some true then some (false, false) else none
theorem rule_{tag} (d : Option Bool) :
    rightsLoss_{tag} d = some (false, false) ↔ d = some true := by simp [rightsLoss_{tag}]
example : rightsLoss_{tag} (some true) = some (false, false) := by decide
example : rightsLoss_{tag} (some false) = none := by decide
example : rightsLoss_{tag} none = none := by decide'''
    return f'''def registerExclusion_{tag} (specifiedPerson unable commissionConfirmed : Bool) : Bool :=
  specifiedPerson && unable && commissionConfirmed
theorem rule_{tag} (s u : Bool) :
    registerExclusion_{tag} s u false = false := by simp [registerExclusion_{tag}]
example : registerExclusion_{tag} true true true = true := by decide
example : registerExclusion_{tag} true false true = false := by decide
example : registerExclusion_{tag} true false false = false := by decide'''

COUNCIL_TEST_KINDS={'协商代表人数与双方席次','首席代表变动与合同稳定性','履行情况报告的年度最低次数','协商会议主持的次序','选区代表名额的上下限','选民名单调整的依据和确认'}
KINDS.update(COUNCIL_TEST_KINDS)
COUNCIL_TEST_INTRO='''import Std

/- 按个别地方条款列明的前提核对。代表人数只指本次协商两方或本选区的代表，
   不作全体总人数推断。协商一方用 true、另一方用 false 区分。合同效力只核首席代表
   变动本身能否作为变更或解除的理由，其他独立事由另核。报告次数只计同一年度双方首席代表
   就该合同履行情况向指定大会作出的报告。选举事项限同一登记周期与对应地方的对象，
   资格限制、外部证明、实际行使能力和选举委员会确认须分别核实，不推断个人状况。 -/
namespace LocalLaw.Supplement

'''
COUNCIL_PATTERNS=[
    ('协商代表人数与双方席次',r'协商代表每方(?:为3—10|3至10)名，双方人数对等，并各自确定(?:一名)?首席代表。'),
    ('首席代表变动与合同稳定性',r'集体合同(?:在有效期限内，)?不因双方首席代表的变动而变更[和或、]解除。'),
    ('履行情况报告的年度最低次数',r'签订集体合同的双方首席代表每年至少向职工代表大会或者职工大会报告一次集体合同的履行情况。'),
    ('协商会议主持的次序',r'协商会议由协商双方首席代表轮流主持，首次会议由提出协商要约一方的首席代表主持。'),
    ('选区代表名额的上下限',r'每一选区选(?:举)?(?:一名?至三|1至3)名代表'),
    ('选民名单调整的依据和确认',r'(?:根据医疗机构证明，经选举委员会确认不能行使选举权利的精神病患者及智障人员等不列入选民名单|无法行使选举权和被选举权的精神病患者，经选举委员会确认，不列入选民名单|精神病患者不能行使选举权利?的，经选举委员会(?:依法)?确认，不列入选民名单|经选举委员会确认，不能行使选举权利的精神病患者不列入选民名单|依照法律被剥夺政治权利的人，不予登记|对死亡和依照法律被剥夺政治权利的人，从选民名单上除名)。')]
def council_test_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,expr in COUNCIL_PATTERNS:
        m=re.search(expr,src)
        if m and src.count(m[0])==1:return [label,m[0],[len(m[0])]]
def council_test_render(tag,kind,quote):
    if kind=='协商代表人数与双方席次':
        if '一名' in quote:
            decl='(leftLeads rightLeads : Nat)'
            cond='leftLeads = 1 ∧ rightLeads = 1'
            good='1 1';bad='1 2'
        else:
            decl='(leftNamed rightNamed : Bool)'
            cond='leftNamed = true ∧ rightNamed = true'
            good='true true';bad='true false'
        return f'''def delegations_{tag} (left right : Nat) {decl} : Bool :=
  decide (3 ≤ left ∧ left ≤ 10 ∧ left = right ∧ {cond})
theorem rule_{tag} (x y : Nat) (unequal : x ≠ y) :
    delegations_{tag} x y {good} = false := by simp [delegations_{tag}, unequal]
example : delegations_{tag} 3 3 {good} = true := by decide
example : delegations_{tag} 10 10 {good} = true := by decide
example : delegations_{tag} 3 4 {good} = false := by decide
example : delegations_{tag} 11 11 {good} = false := by decide
example : delegations_{tag} 2 2 {good} = false := by decide
example : delegations_{tag} 5 5 {bad} = false := by decide'''
    if kind=='首席代表变动与合同稳定性':
        return f'''-- 两项分别为因该项变动而变更、解除。合同在有效期内，且仅审查这一理由。
def leadChange_{tag} (changed amendedForChange terminatedForChange : Bool) : Option Bool :=
  if changed then some (!(amendedForChange || terminatedForChange)) else none
theorem rule_{tag} (a t : Bool) :
    leadChange_{tag} true a t = some true ↔ a = false ∧ t = false := by cases a <;> cases t <;> decide
example : leadChange_{tag} true false false = some true := by decide
example : leadChange_{tag} true true false = some false := by decide
example : leadChange_{tag} true false true = some false := by decide
example : leadChange_{tag} false false false = none := by decide'''
    if kind=='履行情况报告的年度最低次数':
        return f'''def reports_{tag} (delegates allWorkers : Nat) : Bool := decide (1 ≤ delegates ∨ 1 ≤ allWorkers)
theorem rule_{tag} (x y : Nat) : reports_{tag} x y = false ↔ x = 0 ∧ y = 0 := by
  simp [reports_{tag}]
  <;> omega
example : reports_{tag} 0 1 = true := by decide
example : reports_{tag} 1 0 = true := by decide
example : reports_{tag} 0 0 = false := by decide'''
    if kind=='协商会议主持的次序':
        return f'''-- 从首次会议开始按零基序号计算，主持者须是该方首席代表。
def nextChair_{tag} (offerSide : Bool) (index : Nat) : Bool :=
  if index % 2 = 0 then offerSide else !offerSide
theorem rule_{tag} (offer : Bool) : nextChair_{tag} offer 0 = offer := by simp [nextChair_{tag}]
example : nextChair_{tag} true 1 = false := by decide
example : nextChair_{tag} false 1 = true := by decide
example : nextChair_{tag} false 2 = false := by decide'''
    if kind=='选区代表名额的上下限':
        return f'''def districtSeats_{tag} (seats : Nat) : Bool := decide (1 ≤ seats ∧ seats ≤ 3)
theorem rule_{tag} (n : Nat) :
    districtSeats_{tag} n = true ↔ n = 1 ∨ n = 2 ∨ n = 3 := by simp [districtSeats_{tag}] <;> omega
example : districtSeats_{tag} 0 = false := by decide
example : districtSeats_{tag} 1 = true := by decide
example : districtSeats_{tag} 3 = true := by decide
example : districtSeats_{tag} 4 = false := by decide'''
    if '剥夺政治权利' in quote:
        if quote.startswith('对死亡'):
            return f'''def removeFromList_{tag} (listed deathConfirmed lawfullyDeprived : Bool) : Bool :=
  listed && (deathConfirmed || lawfullyDeprived)
theorem rule_{tag} (d p : Bool) : removeFromList_{tag} false d p = false := rfl
example : removeFromList_{tag} true true false = true := by decide
example : removeFromList_{tag} true false true = true := by decide
example : removeFromList_{tag} true false false = false := by decide'''
        return f'''def omitFromRegister_{tag} (inRegistration : Bool) (lawfullyDeprived : Option Bool) : Bool :=
  decide (inRegistration = true ∧ lawfullyDeprived = some true)
theorem rule_{tag} (r : Bool) : omitFromRegister_{tag} r none = false := by simp [omitFromRegister_{tag}]
example : omitFromRegister_{tag} true (some true) = true := by decide
example : omitFromRegister_{tag} false (some true) = false := by decide
example : omitFromRegister_{tag} true none = false := by decide'''
    proof='医疗机构证明' in quote
    decl=' evidence' if proof else ''
    cond=' && evidence' if proof else ''
    arg=' true' if proof else ''
    extra=f'\nexample : notListed_{tag} true true true false = false := by decide' if proof else ''
    return f'''def notListed_{tag} (covered unable confirmed{decl} : Bool) : Bool :=
  covered && unable && confirmed{cond}
theorem rule_{tag} (c u : Bool) : notListed_{tag} c u false{arg} = false := by simp [notListed_{tag}]
example : notListed_{tag} true true true{arg} = true := by decide
example : notListed_{tag} true false true{arg} = false := by decide
example : notListed_{tag} true true false{arg} = false := by decide{extra}'''

LOCAL_RANGE_KINDS={'地方条文的数额用语与边界','职工总人数对应的代表区间','按本地档案区分退休待遇的条件','集体合同的有效期限和续签时点','社区与村民的年龄及其他条件','同等条件下的购买优先次序','教育经费扣除及超额结转'}
KINDS.update(LOCAL_RANGE_KINDS)
LOCAL_RANGE_INTRO='''import Std

/- 仅按所列地方档案片段核对。年龄按原条指定日的实足周岁，缴费按完整累计月数，
   合同期限按整月计算。日历月边界、在册状态、参保身份等由调用者核实。
   数额以同一最小货币单位输入。只表示原文分支，未命中时不推断其他权利，
   不作现行待遇、税额、任职或个人法律资格判断。 -/
namespace LocalLaw.Supplement

'''
LOCAL_RANGE_TEXT={
    '地方条文的数额用语与边界':[
        '本条例所称的"以上"含本数在内，"以下"不含本数在内。',
        '本实施办法有关数额表述的"以上"、"以下"均含本数。'],
    '职工总人数对应的代表区间':[
        '职工人数100人以上不足1000人的单位，职工代表人数30人以上200人以下；职工人数1000人以上不足5000人的单位，职工代表人数200人以上300人以下；职工人数5000人以上不足10000人的单位，职工代表人数300人以上400人以下；职工人数10000人以上的单位，职工代表人数400人以上500人以下。'],
    '按本地档案区分退休待遇的条件':[
        '本条例实施后参加工作、个人缴费年限累计满十五年的职工和城镇个体劳动者（以下简称参保人员），退休后按月发给基本养老金，直至死亡。',
        '本条例实施后参加工作、个人缴费年限累计不满十五年的参保人员，退休后不享受基础养老金，其个人账户储存额部分一次性支付给本人，同时终止基本养老保险关系。',
        '本条例实施前参加工作、实施后退休且个人缴费年限和视同缴费年限累计满十五年的参保人员，在发给基础养老金和个人账户养老金基础上，再按月发给过渡性养老金，过渡性养老金从社会统筹基金中解决。'],
    '集体合同的有效期限和续签时点':[
        '集体合同期限为一至三年，专项集体合同的期限为一年。',
        '集体合同期限为一至三年。集体合同期限届满或者双方约定的终止条件出现，集体合同即行终止。',
        '集体合同期满前三个月内，任何一方均可向对方提出重新订立的要求。',
        '集体合同期限为一至三年。'],
    '社区与村民的年龄及其他条件':[
        '居民会议由本居住地区全体18周岁以上的居民组成，居民代表会议由每户或联户派代表组成。',
        '年满十八周岁的村民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。',
        '享受最低生活保障待遇的老年人、分散供养的“五保”老年人以及七十周岁以上的老年人不承担公益事业筹资义务。'],
    '同等条件下的购买优先次序':['出售房地产的，房地产的其他共有人、房屋承租人在同等条件下有优先购买的权利，共有人有优先于承租人购买的权利。'],
    '教育经费扣除及超额结转':['企业发生的职工教育经费支出，除国家另有规定外，不超过工资薪金总额2.5%的部分，准予扣除；超过部分，准予在以后纳税年度结转扣除。']}
def local_range_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for kind,quotes in LOCAL_RANGE_TEXT.items():
        for i,q in enumerate(quotes):
            if src.startswith(q) or ('五保' in q and src.endswith(q)) or ('三个月' in q and src.endswith(q)):
                return [kind,q,[i,len(q)]]
def local_range_render(tag,kind,quote):
    pos=LOCAL_RANGE_TEXT[kind].index(quote)
    if kind=='地方条文的数额用语与边界':
        op,eq=('<','false') if pos==0 else ('≤','true')
        return f'''def quotedLimit_{tag} (above : Bool) (v n : Nat) : Bool :=
  if above then decide (n ≤ v) else decide (v {op} n)
theorem rule_{tag} (n : Nat) :
    quotedLimit_{tag} true n n = true ∧ quotedLimit_{tag} false n n = {eq} := by simp [quotedLimit_{tag}]
example : quotedLimit_{tag} true 3 3 = true := by decide
example : quotedLimit_{tag} false 3 3 = {eq} := by decide
example : quotedLimit_{tag} false 4 3 = false := by decide'''
    if kind=='职工总人数对应的代表区间':
        return f'''def staffRange_{tag} (staff : Nat) : Option (Nat × Nat) :=
  if staff < 100 then none else if staff < 1000 then some (30,200) else
  if staff < 5000 then some (200,300) else if staff < 10000 then some (300,400) else some (400,500)
def staffCheck_{tag} (staff delegates : Nat) : Option Bool :=
  (staffRange_{tag} staff).map (fun p => decide (p.1 ≤ delegates ∧ delegates ≤ p.2))
theorem rule_{tag} (n : Nat) (h : n < 100) : staffCheck_{tag} n 0 = none := by simp [staffCheck_{tag}, staffRange_{tag}, h]
example : staffCheck_{tag} 99 30 = none := by decide
example : staffCheck_{tag} 100 30 = some true := by decide
example : staffCheck_{tag} 999 201 = some false := by decide
example : staffCheck_{tag} 1000 200 = some true := by decide
example : staffCheck_{tag} 4999 301 = some false := by decide
example : staffCheck_{tag} 5000 400 = some true := by decide
example : staffCheck_{tag} 10000 399 = some false := by decide
example : staffCheck_{tag} 10000 500 = some true := by decide'''
    if kind=='教育经费扣除及超额结转':
        return f'''-- 两项分别为可扣除部分和可结转部分，以原单位的四十分之一表示，保留分数，不另作舍入。
def educationCarry_{tag} (nationalOverride : Bool) (wages spent : Nat) : Option (Nat × Nat) :=
  if nationalOverride then none else some (min wages (40*spent), 40*spent - wages)
theorem rule_{tag} (w s : Nat) (h : 40*s ≤ w) :
    educationCarry_{tag} false w s = some (40*s, 0) := by simp [educationCarry_{tag}, Nat.min_eq_right h, Nat.sub_eq_zero_of_le h]
example : educationCarry_{tag} false 4000 100 = some (4000,0) := by decide
example : educationCarry_{tag} false 4000 101 = some (4000,40) := by decide
example : educationCarry_{tag} true 4000 100 = none := by decide'''
    if kind=='同等条件下的购买优先次序':
        return f'''-- 仅比较提出购买且分别满足同等条件的两类主体，不决定房产最终归属。
def preferBuyer_{tag} (sale equalOwner equalTenant : Bool) : Option String :=
  if !sale then none else if equalOwner then some "其他共有人" else if equalTenant then some "承租人" else none
theorem rule_{tag} (t : Bool) : preferBuyer_{tag} true true t = some "其他共有人" := by simp [preferBuyer_{tag}]
example : preferBuyer_{tag} true true true = some "其他共有人" := by decide
example : preferBuyer_{tag} true false true = some "承租人" := by decide
example : preferBuyer_{tag} true false false = none := by decide'''
    if kind=='按本地档案区分退休待遇的条件':
        if pos==2:
            return f'''-- 两类月份按原条口径事先去重。只核过渡性养老金的附加分支。
def transitionPension_{tag} (insured joinedBefore retiredAfter : Bool) (paid credited : Nat) : Bool :=
  insured && joinedBefore && retiredAfter && decide (180 ≤ paid + credited)
theorem rule_{tag} (x y : Nat) : transitionPension_{tag} true true true x y = true ↔ 180 ≤ x+y := by simp [transitionPension_{tag}]
example : transitionPension_{tag} true true true 120 60 = true := by decide
example : transitionPension_{tag} true true true 120 59 = false := by decide
example : transitionPension_{tag} true false true 180 0 = false := by decide'''
        key,op,lo,hi=('monthlyBasic','180 ≤ months',180,179) if pos==0 else ('oneTimeAccountPayout','months < 180',179,180)
        return f'''-- 仅核所引待遇分支的入口。按月待遇限仍在世的参保人，结算分支不计算余额。
def {key}_{tag} (covered startedAfter retired : Bool) (months : Nat) : Bool :=
  covered && startedAfter && retired && decide ({op})
theorem rule_{tag} (n : Nat) (a b : Bool) : {key}_{tag} a false b n = false := by simp [{key}_{tag}]
example : {key}_{tag} true true true {lo} = true := by decide
example : {key}_{tag} true true true {hi} = false := by decide
example : {key}_{tag} true true false {lo} = false := by decide'''
    if kind=='集体合同的有效期限和续签时点':
        if pos==0:
            return f'''def termByKind_{tag} (special : Bool) (months : Nat) : Bool :=
  if special then decide (months = 12) else decide (12 ≤ months ∧ months ≤ 36)
theorem rule_{tag} (m : Nat) : termByKind_{tag} true m = true ↔ m = 12 := by simp [termByKind_{tag}]
example : termByKind_{tag} true 12 = true := by decide
example : termByKind_{tag} true 36 = false := by decide
example : termByKind_{tag} false 36 = true := by decide
example : termByKind_{tag} false 37 = false := by decide'''
        if pos==2:
            return f'''-- 窗口首日按到期日前三个月的日历规则另行给定。
def newTerms_{tag} (party : Bool) (first today expiry : Nat) : Bool :=
  decide (party = true ∧ first ≤ today ∧ today < expiry)
theorem rule_{tag} (a b : Nat) : newTerms_{tag} true a b b = false := by simp [newTerms_{tag}]
example : newTerms_{tag} true 1 1 92 = true := by decide
example : newTerms_{tag} true 1 92 92 = false := by decide
example : newTerms_{tag} false 1 2 92 = false := by decide'''
        end='' if pos==3 else f'''
def terminated_{tag} (expired agreedTrigger : Bool) : Bool := expired || agreedTrigger
example : terminated_{tag} false true = true := by decide
example : terminated_{tag} false false = false := by decide'''
        return f'''def termMonths_{tag} (m : Nat) : Bool := decide (12 ≤ m ∧ m ≤ 36)
theorem rule_{tag} (m : Nat) : termMonths_{tag} m = true ↔ 12 ≤ m ∧ m ≤ 36 := by simp [termMonths_{tag}]
example : termMonths_{tag} 12 = true := by decide
example : termMonths_{tag} 36 = true := by decide
example : termMonths_{tag} 37 = false := by decide{end}'''
    if pos==2:
        return f'''def exemptFromRaising_{tag} (older minimumSupport dispersedFiveGuarantees : Bool) (age : Nat) : Bool :=
  older && (minimumSupport || dispersedFiveGuarantees || decide (70 ≤ age))
theorem rule_{tag} (n : Nat) : exemptFromRaising_{tag} true false false n = true ↔ 70 ≤ n := by simp [exemptFromRaising_{tag}]
example : exemptFromRaising_{tag} true false false 70 = true := by decide
example : exemptFromRaising_{tag} true false false 69 = false := by decide
example : exemptFromRaising_{tag} true true false 69 = true := by decide'''
    if pos==1:
        return f'''-- 以正式选举日为截止日。核对同一村民两项选举权的共同条件。
def villageRights_{tag} (villager : Bool) (age : Nat) (deprived : Option Bool) : Bool :=
  decide (villager = true ∧ 18 ≤ age ∧ deprived = some false)
theorem rule_{tag} (n : Nat) : villageRights_{tag} true n (some true) = false := by simp [villageRights_{tag}]
example : villageRights_{tag} true 18 (some false) = true := by decide
example : villageRights_{tag} true 17 (some false) = false := by decide
example : villageRights_{tag} true 18 none = false := by decide'''
    return f'''-- 核对居民会议成员，不向居民代表会议移用年龄条件。
def residentMeeting_{tag} (resident : Bool) (age : Nat) : Bool := resident && decide (18 ≤ age)
theorem rule_{tag} (a : Nat) : residentMeeting_{tag} true a = true ↔ 18 ≤ a := by simp [residentMeeting_{tag}]
example : residentMeeting_{tag} true 18 = true := by decide
example : residentMeeting_{tag} true 17 = false := by decide
example : residentMeeting_{tag} false 20 = false := by decide'''

CIVIC_TRIGGER_KINDS=set(["适用地域与法定责任主体","行政申请、例外和通知","违法事由与价格例外","地方事项的权利保障与职责"])
KINDS.update(CIVIC_TRIGGER_KINDS)
CIVIC_TRIGGER_INTRO='''import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

'''
CIVIC_TRIGGER_RECORDS=[
    ("适用地域与法定责任主体", "凡在本自治区行政区域内的公共道路和露天公共场所举行集会、游行、示威，必须遵守《中华人民共和国集会游行示威法》和本办法。", "publicVenue", "inRegion coveredActivity publicRoad publicOpenSpace", "inRegion && coveredActivity && (publicRoad || publicOpenSpace)", "1110", "1100 0111 1011", "只核本款所列地点和活动是否同时落入两项遵守要求。"),
    ("适用地域与法定责任主体", "公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。", "protectedExercise", "citizen exercisingRight localGovernment", "citizen && exercisingRight && localGovernment", "111", "110 011 101", "所核的是政府依法保障义务的主体及公民行使权利这一前提。"),
    ("适用地域与法定责任主体", "公民在行使集会、游行、示威的权利的时候，必须遵守宪法和法律，", "dualCompliance", "constitutional statutory", "constitutional && statutory", "11", "10 01", "限于本款的公民行使权利情形。只核前两项遵守要求。"),
    ("行政申请、例外和通知", "举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。但依照《中华人民共和国集会游行示威法》有关规定不需申请的除外。", "applicationBranch", "covered exempt filedWithAuthority permissionGranted", "covered && !exempt && filedWithAuthority && permissionGranted", "1011", "1111 1001 1010", "只核常规申请分支。外部已确认免申请时退出该分支，不判为违法。"),
    ("行政申请、例外和通知", "主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人。不许可的，应当说明理由。", "writtenReply", "received timely written toOrganizer permitted explained", "received && timely && written && toOrganizer && (permitted || explained)", "111101", "111100 110111 101111", "按普通程序已决定的申请。时限由外部按所列日期核实，拒绝决定另需说明理由，未译逾期与送达例外。"),
    ("行政申请、例外和通知", "申请举行集会、游行、示威要求解决具体问题的，主管机关接到申请书后，可以通知有关机关或者单位同申请集会、游行、示威的负责人协商解决问题，并可以将申请举行的时间推迟五日。", "mayConsult", "specificIssue received competentAuthority", "specificIssue && received && competentAuthority", "111", "011 101 110", "仅核启动协商通知的权限条件。协商不是必经程序，本项不计算推迟期限。"),
    ("行政申请、例外和通知", "集会、游行、示威的负责人在提出申请后接到主管机关通知前，可以撤回申请；", "withdrawal", "organizer submitted notified", "organizer && submitted && !notified", "110", "111 100 010", "只核负责人在本条规定时间段内撤回申请的权利。"),
    ("适用地域与法定责任主体", "对于依法举行的集会、游行、示威，主管机关应当派出人民警察维护交通秩序和社会秩序，保障集会、游行、示威的顺利进行。", "dualOrder", "trafficOrder socialOrder", "trafficOrder && socialOrder", "11", "10 01", "在活动依法举行、主体已经确定的前提下，只核法定职责同时覆盖两类秩序。"),
    ("适用地域与法定责任主体", "集会、游行、示威的负责人必须负责维持集会、游行、示威的秩序，保证集会、游行、示威按照主管机关许可的事项进行。", "organizerDuties", "maintainsOrder withinPermit", "maintainsOrder && withinPermit", "11", "10 01", "已核实主体为负责人且存在许可，分别核对秩序责任和许可范围。"),
    ("适用地域与法定责任主体", "举行集会、游行、示威违反《中华人民共和国集会游行示威法》和本办法的，依法追究集会、游行、示威负责人和直接责任人的法律责任。", "accountableRole", "breachEstablished leader directlyResponsible", "breachEstablished && (leader || directlyResponsible)", "101", "100 011", "仅核已认定违反所引规定后列举的两类对象，具体责任另核。"),
    ("行政申请、例外和通知", "外国人未经主管机关批准，不得参加中国公民在本自治区行政区域内举行的集会、游行、示威。", "attendanceBan", "foreignPerson heldByCitizens inRegion approved", "foreignPerson && heldByCitizens && inRegion && !approved", "1110", "1111 1100 0110", "只核参加所列活动的禁止条件，批准状态必须已核实。"),
    ("适用地域与法定责任主体", "本办法具体应用中的问题，由自治区人民政府负责解释。", "interpretation", "specificApplication regionalGovernment", "specificApplication && regionalGovernment", "11", "10 01", "解释事项限定为本办法的具体应用，核对解释机关身份。"),
    ("违法事由与价格例外", "对以营利为目的，聚众赌博或者以赌博为业的，依法追究刑事责任。", "profitGambling", "forProfit gathersGamblers occupational", "forProfit && (gathersGamblers || occupational)", "110", "100 011", "仅核地方条款列出的营利目的与两项行为之一，不作刑事定性。"),
    ("违法事由与价格例外", "经营者不得以排挤竞争对手或者独占市场为目的，在依法降价处理鲜活商品、季节性商品、积压商品或者因清偿债务、转产、拆迁、歇业等原因降价销售商品外，以低于成本的价格倾销。", "belowCost", "operator exclusion monopoly lawfulClearance listedOtherReason belowCostDumping", "operator && (exclusion || monopoly) && !lawfulClearance && !listedOtherReason && belowCostDumping", "110001", "110101 101011 100001 110000", "两类降价例外均按原文和具体事实先行核实，只判断本项禁止条件。"),
    ("违法事由与价格例外", "经营者以排挤竞争对手为目的，低于成本价格销售商品的，监督检查部门应责令其改正。", "mustOrderCorrection", "competentInspector operator purposeOfExclusion belowCostSale", "competentInspector && operator && purposeOfExclusion && belowCostSale", "1111", "1110 1101 0111", "只判断所引地方条款责令改正的职责触发条件。"),
    ("地方事项的权利保障与职责", "依法设置、使用无线电台和研制、生产、进口、销售、维修无线电发射设备的，其合法权益依法予以保护。", "legitimateInterest", "listedStationActivity listedEquipmentActivity lawfulActivity legitimateRight", "(listedStationActivity || listedEquipmentActivity) && lawfulActivity && legitimateRight", "0111", "0101 1001 0011", "针对条文明列的合法活动核对权益保护范围，不涉及设备操作。"),
    ("地方事项的权利保障与职责", "无线电管理机构应当及时依法查处。", "timelyReview", "competentAgency timely handledAccordingToLaw", "competentAgency && timely && handledAccordingToLaw", "111", "110 101", "以本条规定的干扰情形和相应报告已经核实为前提，仅核承办机关及办理要求。"),
    ("地方事项的权利保障与职责", "所收集的个人图像、身份识别信息只能用于维护公共安全的目的；取得个人授权的除外。", "purposeLimit", "coveredData authorized publicSafetyPurpose", "coveredData && !authorized && !publicSafetyPurpose", "100", "101 110 000", "只核所列信息使用超出目的且未授权的情形，授权的内容和有效性另行核实。"),
    ("地方事项的权利保障与职责", "确需使用的，应当报省保密部门审核同意，", "priorReview", "necessityEstablished submittedToProvince approval", "necessityEstablished && submittedToProvince && approval", "111", "101 110", "只核确有需要分支中的报审机关及审核同意，其他条件不在本项内。"),
    ("地方事项的权利保障与职责", "符合国土空间规划，并与产业布局、旅游发展、生态保护需要相适应，", "planningFit", "spatialPlan industry tourism ecology", "spatialPlan && industry && tourism && ecology", "1111", "1110 1101 1011 0111", "农村公路规划只核对国土空间规划及三项衔接要求。"),
    ("地方事项的权利保障与职责", "电费、燃气费按照居民生活用电、用气价格执行。", "residentialPricing", "commonProperty coveredUse electricity gas", "commonProperty && coveredUse && (electricity || gas)", "1110", "1100 0111 1011", "只核本款共用部位或设施、指定用途下居民价格的适用范围。水费另核。"),
]
def civic_trigger_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,name,fields,expr,yes,no,note in CIVIC_TRIGGER_RECORDS:
        if src.count(q)!=1 or any(r.search(q) for r in (SKIP,FILTER,EXTRA)):continue
        pos=src.index(q)
        if pos and src[pos-1] not in '。；，：、）〕':continue
        return [label,q,[len(fields.split()),len(q)]]
def civic_trigger_render(tag,kind,quote):
    ((label,q,name,fields,expr,yes,no,note),)=[x for x in CIVIC_TRIGGER_RECORDS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    def case(bits):
        return func+' '+' '.join('true' if bit=='1' else 'false' for bit in bits)
    bad=no.split()
    checks=[case(yes)+' = true']+[case(bits)+' = false' for bits in bad]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} ({fields} : Bool) : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[1]} := by decide
{tests}'''

BARGAIN_KINDS={'工资协商与集体合同的适用分支','协商代表的任期起止或授权期限','补选、选区与表决期间','明示费用与负担人'}
KINDS.update(BARGAIN_KINDS)
BARGAIN_INTRO='''import Std

/- 以下只翻译节选的明示条件。同一事项各时间点按先后顺序编号，任期终点只核对原条所指的
   事件，不另推当日的截止时刻。合同整年按十二个月计。协商是否平等、是否依法及是否有
   特别约定均由外部核实。“通常期限”只检查一般规则，例外留待另核。 -/
namespace LocalLaw.Supplement

'''
BARGAIN_TABLE=[
    ('明示费用与负担人',r'犬只的狂犬病强制免疫费用由养犬人承担。'),
    ('补选、选区与表决期间',r'(?:补选(?:出缺)?代表时，代表候选人的名额同应选代表的名额相等|补选的?代表(?:的任期，|，其任期)到本届人民代表大会届满为止|县乡两级人大代表资格被终止后出缺的代表名额，由原选区进行补选|乡、民族乡、镇人民代表大会代表在任期内因故出缺，由原选区补选|乡、民族乡、镇人民代表大会代表任期从每届人民代表大会举行第一次会议开始，到下一届人民代表大会举行第一次会议为止。补选代表的任期，从其代表资格被确认开始，到下一届人民代表大会举行第一次会议为止|每一选区可划分若干选民小组，推选正、副组长各一人，负责组织选举活动|乡镇每届人民代表大会第一次会议通过的代表资格审查委员会，行使职权至本届人民代表大会任期届满为止)。'),
    ('协商代表的任期起止或授权期限',r'协商代表(?:的任期，?自协商代表产生之日起至工资集体(?:协商)?合同履行期满之日止|履行(?:代表)?职责的期限，?由被代表方确定，但最长至集体合同(?:有效)?期满[为时]为?止)。'),
    ('工资协商与集体合同的适用分支',r'(?:工资专项集体合同有效期为一至三年|集体合同的期限为一至三年。专项集体合同的期限为一年|集体合同期限一般为一至三年，专项集体合同另有规定的除外|(?:工资)?集体合同(?:期限届满|期满)或(?:者)?(?:双方)?(?:约定的终止条件出现|出现约定的终止条件)，(?:该集体合同|工资集体合同|合同)即行终止|职工方和企业方均可提出工资集体协商要约|有两个以上（含两个）集体合同可以适用时，除集体合同有特别约定外，优先适用对劳动者更为有利的集体合同|本条例所称工资集体协商[，,](?:是)?指职工方[与和]企业方[^。；]{10,100}签订工资(?:专项)?集体合同的行为|(?:在)?集体合同有效期内，?企业法定代表人(?:或者双方协商代表)?的变更，不影响集体合同的效力|集体合同是企业职工一方与企业就[^。；]{4,56}通过平等协商订立的书面协议|企业和企业工会通过平等协商建立集体合同监督检查机构，负责对集体合同的履行情况进行监督检查|协商双方的首席代表在集体协商期间轮流主持协商会议并负责集体协商的组织协调工作)。')]
def bargain_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for kind,pattern in BARGAIN_TABLE:
        m=re.search(pattern,src)
        if m and (not m.start() or src[m.start()-1]=='。') and src.count(m[0])==1:
            return [kind,m[0],[len(m[0])]]
def bargain_render(tag,kind,quote):
    def render(name,args,body,good,bad,note):
        fn=name+'_'+tag
        checks=[fn+' '+item+' = '+val for tests,val in ((good,'true'),(bad,'false')) for item in tests]
        return (f'-- {note}\ndef {fn} {args} : Bool :=\n  {body}\n'
                +f'theorem rule_{tag} : {checks[0]} ∧ {checks[len(good)]} := by decide\n'
                +'\n'.join('example : '+check+' := by decide' for check in checks))
    if quote.startswith('犬只'):
        return render('feePayer','(coveredFee : Bool) (keeper billed : Nat)','coveredFee && keeper == billed',['true 3 3'],['true 3 2','false 3 3'],'只核本项费用的负担人。两个编号表示同一犬只的养犬人及被计费人，不涉及医疗操作。')
    if '候选人的名额' in quote:
        return render('equalSeats','(byElection : Bool) (candidates vacancies : Nat)','byElection && candidates == vacancies',['true 2 2'],['true 1 2','true 3 2','false 2 2'],'只核补选时的名额要求，其他选举方式另核。')
    if '补选代表的任期，从' in quote:
        return render('delegateTerm','(replacement : Bool) (first confirmed nextFirst proposedStart proposedEnd : Nat)',
            '(if replacement then confirmed else first) == proposedStart && nextFirst == proposedEnd',
            ['true 1 6 12 6 12','false 1 6 12 1 12'],['true 1 6 12 1 12','false 1 6 12 1 11'],'比较本届首次会议、补选资格确认、下届首次会议与拟定的两个任期端点。')
    if '原选区' in quote:
        return render('districtByElection','(specifiedVacancy : Bool) (original current : Nat)','specifiedVacancy && original == current',['true 5 5'],['true 5 4','false 5 5'],'以原文规定的出缺情形已经核实为前提，只核补选选区是否一致。')
    if '至本届' in quote or '到本届' in quote:
        return render('currentTermEnd','(applies : Bool) (currentExpiry givenEnd : Nat)','applies && currentExpiry == givenEnd',['true 11 11'],['true 11 12','false 11 11'],'只核本条特定身份对应本届届满这一终点，不把补选或任职日作为新一届的起点。')
    if '选民小组' in quote:
        return render('groupOfficers','(chair deputy : Nat)','chair == 1 && deputy == 1',['1 1'],['2 0','0 2','1 2'],'只对已经划分的小组核对正、副组长，不由合计两人推定各有一人。')
    if '被代表方确定' in quote:
        return render('delegatedTerm','(chosenByConstituency : Bool) (endDay expiry : Nat)','chosenByConstituency && decide (endDay ≤ expiry)',['true 3 5','true 5 5'],['false 3 5','true 6 5'],'同时核实期限由谁确定及其上限。')
    if '自协商代表产生之日' in quote:
        return render('negotiatorTerm','(chosen expiry proposedStart proposedEnd : Nat)','chosen == proposedStart && expiry == proposedEnd',['2 8 2 8'],['2 8 1 8','2 8 2 9'],'任期起于代表产生之日，终点为条文所指合同履行期满之日。')
    if '专项集体合同的期限为一年' in quote:
        return render('specialTerm','(special : Bool) (months : Nat)','if special then months == 12 else decide (12 ≤ months ∧ months ≤ 36)',['true 12','false 36'],['true 36','false 11','false 37'],'一般合同和专项合同期限分支分别检查。')
    if '一般为一至三年' in quote:
        return render('ordinaryWindow','(specialOverride : Bool) (months : Nat)','!specialOverride && decide (12 ≤ months ∧ months ≤ 36)',['false 12','false 36'],['true 24','false 11','false 37'],'只判断一般规则是否适用且满足。特别规定优先时不据此判断期限。')
    if '一至三年' in quote:
        return render('wageTerm','(months : Nat)','decide (12 ≤ months ∧ months ≤ 36)',['12','36'],['11','37'],'工资专项集体合同期限的两个端点均含本数。')
    if '即行终止' in quote:
        return render('agreementEnds','(expired agreedConditionOccurred : Bool)','expired || agreedConditionOccurred',['true false','false true'],['false false'],'到期及约定终止条件发生分别构成独立事由。')
    if '均可提出' in quote:
        return render('mayPropose','(employeeParty enterpriseParty : Bool)','employeeParty || enterpriseParty',['true false','false true'],['false false'],'任一方可以发出要约，无须两方共同提出。')
    if '优先适用' in quote:
        return render('preferredContract','(applicableCount : Nat) (specialAgreement moreFavourable : Bool)','decide (2 ≤ applicableCount) && !specialAgreement && moreFavourable',['2 false true'],['1 false true','2 true true','2 false false'],'优惠程度由外部按劳动者利益比较。仅核无特别约定的一般优先规则。')
    if '不影响' in quote:
        return render('contractContinuity','(effective coveredChange changedSolelyForThatReason : Bool)','effective && coveredChange && !changedSolelyForThatReason',['true true false'],['true true true','false true false'],'核实合同有效期间发生原文列举的变更且未仅以此改变合同效力。')
    if '书面协议' in quote:
        return render('collectiveAgreement','(employeeSide enterpriseSide coveredIssue equalNegotiation written : Bool)','employeeSide && enterpriseSide && coveredIssue && equalNegotiation && written',['true true true true true'],['true true true true false','true true true false true'],'核对签约双方、议题、平等协商和书面形式。')
    if '监督检查机构' in quote:
        return render('contractOversight','(enterprise union equalConsultation bodyCreated monitorsPerformance : Bool)','enterprise && union && equalConsultation && bodyCreated && monitorsPerformance',['true true true true true'],['true false true true true','true true true true false'],'核对企业与企业工会平等协商设立的机构及其履行监督职责。')
    if '轮流主持' in quote:
        return render('rotatingChair','(previousSide actualSide leadRepresentative : Bool)','previousSide != actualSide && leadRepresentative',['true false true','false true true'],['true true true','true false false'],'限非首次会议的两方轮流主持要求，不决定首场主持人。')
    if '本条例所称工资集体协商' not in quote:raise ValueError(quote)
    agree='协商一致' in quote
    return render('wageNegotiation','(employeeSide enterpriseSide wages lawfulDiscussion signed'+(' consensus' if agree else '')+' : Bool)',
        'employeeSide && enterpriseSide && wages && lawfulDiscussion && signed'+(' && consensus' if agree else ''),
        ['true true true true true'+(' true' if agree else '')],
        ['true true true true false'+(' true' if agree else ''),'false true true true true'+(' true' if agree else '')]+(['true true true true true false'] if agree else []),
        '核对双方、范围内的报酬议题、按原文要求的协商和指定合同的签订。明示协商一致时另核该前提。')

PAYMENT_TERM_KINDS={'退休人员缴费与待遇条件','按超出部分分档计算估价费','教育专项支出下限','补偿期间、支出承担与调换方式','学生待遇的比较对象和相同事项'}
KINDS.update(PAYMENT_TERM_KINDS)
PAYMENT_TERM_INTRO='''import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

'''
PAYMENT_CLAUSES=[
    ('退休人员缴费与待遇条件',r'参加基本医疗保险的退休人员，按下列办法享受基本医疗保险统筹基金支付待遇和个人账户待遇：（1）累计缴费年限，男性满三十年、女性满二十五年的，按照本条例规定标准足额享受基本医疗保险待遇；（2）累计缴费年限未达到前项规定的，每减少一年，其享受的基本医疗保险待遇标准相应降低百分之三。'),
    ('按超出部分分档计算估价费',r'估价费标准按照赃物的估价金额计收：一千元以下的，收三十元；超过一千元至十万元的，其超过部分按1％收费；超过十万元至五十万元的，其超过部分按0\.9％收费；超过五十万元至一百万元的，其超过部分按0\.7％收费；超过一百万元至五百万元的，其超过部分按0\.5％收费；超过五百万元的，其超过部分按0\.3％收费。'),
    ('教育专项支出下限',r'教师继续教育所需经费，按不低于在职教师工资总额的２％在年度教育事业费中专项列支。'),
    ('补偿期间、支出承担与调换方式',r'(?:停产停业期限的确定[:：]?\(?1\)采用产权调换方式补偿的，从签订征收补偿协议并交付被征收房屋之日起，到安置房屋交付的次月止；|女职工生育或者流产的医疗费用，按照生育保险规定的项目和标准从生育保险基金中支付；未参加生育保险或欠缴生育保险费的，由用人单位支付。|企业职工（代表）大会所需经费，在企业管理费中列支。|旁听人员食宿及交通费用自理。|旁听公民的交通、食宿等费用自理。)'),
    ('学生待遇的比较对象和相同事项',r'[^。；]{0,28}民办学校的(?:受教育者|学生)[^；。]{1,100}与同级同类公办学校[^；。]{0,30}同等的?权利。')]
def payment_term_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,pattern in PAYMENT_CLAUSES:
        m=re.match(pattern,src)
        if m and src.count(m[0])==1:
            return [label,m[0],[len(m[0])]]
def payment_term_render(tag,kind,quote):
    if kind=='按超出部分分档计算估价费':
        return f'''-- 输入为整元估价，返回千分之一元数。每档仅对落在该档内的金额计费。
def valuationFee_{tag} (yuan : Nat) : Nat :=
  30000 + (min yuan 100000 - 1000) * 10 + (min yuan 500000 - 100000) * 9 +
  (min yuan 1000000 - 500000) * 7 + (min yuan 5000000 - 1000000) * 5 +
  (yuan - 5000000) * 3
theorem rule_{tag} (x : Nat) (h : x ≤ 1000) :
    valuationFee_{tag} x = 30000 := by unfold valuationFee_{tag}; omega
example : valuationFee_{tag} 1000 = 30000 := by decide
example : valuationFee_{tag} 1001 = 30010 := by decide
example : valuationFee_{tag} 100000 = 1020000 := by decide
example : valuationFee_{tag} 100001 = 1020009 := by decide
example : valuationFee_{tag} 500001 = 4620007 := by decide
example : valuationFee_{tag} 1000001 = 8120005 := by decide
example : valuationFee_{tag} 5000001 = 28120003 := by decide
example : valuationFee_{tag} 100001 ≠ 100001 * 9 := by decide'''
    if kind=='退休人员缴费与待遇条件':
        return f'''-- 已参保退休人员的整年情形。补缴时由外部传入核定后的年数，不倒推补缴前的支付资格。
def insuranceReduction_{tag} (male : Bool) (creditedYears : Nat) : Nat :=
  3 * ((if male then 30 else 25) - creditedYears)
theorem rule_{tag} (m : Bool) (y : Nat) :
    insuranceReduction_{tag} m y = 0 ↔ (if m then 30 else 25) ≤ y := by
  cases m <;> simp [insuranceReduction_{tag}] <;> omega
example : insuranceReduction_{tag} true 30 = 0 := by decide
example : insuranceReduction_{tag} true 29 = 3 := by decide
example : insuranceReduction_{tag} false 24 = 3 := by decide
example : insuranceReduction_{tag} false 25 = 0 := by decide
example : insuranceReduction_{tag} true 25 ≠ 0 := by decide'''
    if kind=='教育专项支出下限':
        return f'''def continuingEducation_{tag} (annualEducationBudget earmarked : Bool) (activePayroll expenses : Nat) : Bool :=
  annualEducationBudget && earmarked && decide (2 * activePayroll ≤ 100 * expenses)
theorem rule_{tag} (p e : Nat) :
    continuingEducation_{tag} true true p e = true ↔ 2*p ≤ 100*e := by simp [continuingEducation_{tag}]
example : continuingEducation_{tag} true true 10000 200 = true := by decide
example : continuingEducation_{tag} true true 10001 200 = false := by decide
example : continuingEducation_{tag} true false 10000 201 = false := by decide'''
    if quote.startswith('女职工'):
        return f'''-- 仅核第一款的支付人，项目和标准另核。
def benefitPayer_{tag} (covered insured inArrears : Bool) : Option String :=
  if !covered then none else if !insured || inArrears then some "用人单位" else some "生育保险基金"
theorem rule_{tag} (insured : Bool) : benefitPayer_{tag} true insured true = some "用人单位" := by
  cases insured <;> decide
example : benefitPayer_{tag} true true false = some "生育保险基金" := by decide
example : benefitPayer_{tag} true false false = some "用人单位" := by decide
example : benefitPayer_{tag} false true false = none := by decide'''
    if quote.startswith('停产'):
        return f'''-- 仅核产权调换。起点按两事都已完成之日核对，终点按连续月份编号的次月核对。
def businessInterval_{tag} (swap : Bool) (signed delivered resettlementMonth firstDay lastMonth : Nat) : Bool :=
  swap && firstDay == max signed delivered && lastMonth == resettlementMonth + 1
theorem rule_{tag} (a b m : Nat) :
    businessInterval_{tag} true a b m (max a b) (m+1) = true := by simp [businessInterval_{tag}]
example : businessInterval_{tag} true 4 6 18 6 19 = true := by decide
example : businessInterval_{tag} true 4 6 18 4 19 = false := by decide
example : businessInterval_{tag} true 4 6 18 6 18 = false := by decide'''
    if quote.startswith('企业职工'):
        return f'''def congressExpense_{tag} (employeeMeeting representativeMeeting : Bool) (account : String) : Bool :=
  (employeeMeeting || representativeMeeting) && account == "企业管理费"
theorem rule_{tag} (s : String) : congressExpense_{tag} true false s = true ↔ s = "企业管理费" := by simp [congressExpense_{tag}]
example : congressExpense_{tag} false true "企业管理费" = true := by decide
example : congressExpense_{tag} true false "其他" = false := by decide
example : congressExpense_{tag} false false "企业管理费" = false := by decide'''
    if quote.startswith('旁听'):
        return f'''-- 只译明确点名的食宿、交通费用，其他费用未作排除。
def observerBill_{tag} (observer payer : Nat) (mealsLodging transport : Bool) : Bool :=
  observer == payer && (mealsLodging || transport)
theorem rule_{tag} (x y : Nat) : observerBill_{tag} x y false true = true ↔ x = y := by simp [observerBill_{tag}]
example : observerBill_{tag} 2 2 true false = true := by decide
example : observerBill_{tag} 2 1 true false = false := by decide
example : observerBill_{tag} 2 2 false false = false := by decide'''
    return f'''-- 学生须符合引文中的学校与就读条件，比较同一事项的权利标准。
def schoolParity_{tag} (eligiblePrivate publicPeer namedMatter : Bool)
    (level peerLevel category peerCategory right peerRight : Nat) : Bool :=
  eligiblePrivate && publicPeer && namedMatter && level == peerLevel &&
    category == peerCategory && right == peerRight
theorem rule_{tag} (x y a b : Nat) :
    schoolParity_{tag} true true true x x y y a b = true ↔ a = b := by simp [schoolParity_{tag}]
example : schoolParity_{tag} true true true 2 2 6 6 1 1 = true := by decide
example : schoolParity_{tag} true true true 2 3 6 6 1 1 = false := by decide
example : schoolParity_{tag} true true true 2 2 6 6 1 2 = false := by decide'''

PRICE_SCOPE_KINDS=set(["农村供电适用价类","农机通行费免缴范围","生育保险基金支付情形","灵活就业参保登记申请","参会占用工时待遇保障","履职占用工时待遇保障","基本养老保险缴费中断后权益","职工工伤免责协议的效力","最低生活保障给付条件","因灾临时生活救助条件","受灾人员救助情形","增加抚养费的请求权","隔代赡养的义务条件","农村义务性筹资筹劳费用豁免","维修资金来源对应所有权","邮政运邮车辆减缴条件","技术合同认定登记的保密义务主体","医疗保障基金与罚没款项归集","见义勇为荣誉待遇等级"])
KINDS.update(PRICE_SCOPE_KINDS)
PRICE_SCOPE_INTRO='''import Std

/- 核对各条明示的主体、行为和待遇条件，事实均针对同一当事人和同一笔事项。
   结果为假只表示本项条件或配对未成立，不排除其他规定。分类和事实由原文及具体材料确定。 -/
namespace LocalLaw.Supplement

'''
PRICE_SCOPE_RECORDS=[
    ("农村供电适用价类", "农村灌溉排水和农村供水的用电按照农业生产用电价格执行。", "farmRate", "ruralIrrigationDrainage ruralWaterSupply agriculturalRate", "(ruralIrrigationDrainage || ruralWaterSupply) && agriculturalRate", "101", "001 100 010", "核对属于两类农业用电之一且执行农业生产电价的记录。"),
    ("农机通行费免缴范围", "农民专业合作社运输鲜活农产品的车辆及跨区作业的农业机械，免缴车辆通行费。", "freePassage", "coopVehicle freshFarmTransport farmMachine crossRegion", "(coopVehicle && freshFarmTransport) || (farmMachine && crossRegion)", "1100", "1000 0010 0101", "只判定本条列明的两项免缴事由。运输主体与货物须匹配同一车辆。"),
    ("农机通行费免缴范围", "进行跨区作业的牧草收割机、运输牧草收割机的车辆，在本省范围内免交车辆通行费。", "provincialExemption", "inProvince harvester crossRegion carriesHarvester", "inProvince && ((harvester && crossRegion) || carriesHarvester)", "1110", "0110 0001 1100", "按省域限制核对收割机本机与运载车辆。跨区作业条件针对第一项。"),
    ("生育保险基金支付情形", "失业前参加生育保险并连续缴费的女职工，在领取失业救济金期间发生的符合规定的生育医疗费用，从生育保险基金中支付。", "fundPays", "femaleWorker insuredBeforeJobLoss paidContinuously duringRelief qualifyingBirthCare", "femaleWorker && insuredBeforeJobLoss && paidContinuously && duringRelief && qualifyingBirthCare", "11111", "11101 11011 11110 10111", "判定给定费用是否符合本条从生育保险基金支付的情形，连续缴费等事实由外部认定。"),
    ("灵活就业参保登记申请", "灵活就业人员持有效身份证件和相关资料到当地医疗保险经办机构申请办理职工基本医疗保险参保登记手续。", "enrollRequest", "flexibleWorker validID relevantDocuments localAgent employeePlanRequest", "flexibleWorker && validID && relevantDocuments && localAgent && employeePlanRequest", "11111", "10111 11011 11101 11110", "判定申请主体、材料、经办地和申请险种是否具备，申请结果另计。"),
    ("参会占用工时待遇保障", "职工代表因参加职工代表大会及其组织的活动而占用法定工作时间的，其工资福利等待遇不受影响。", "repBenefits", "delegate congress organizedActivity statutoryWorkTime", "delegate && (congress || organizedActivity) && statutoryWorkTime", "1101", "1001 0101 1010", "核对待遇不受影响的启动条件。工时须由该次会议或大会组织的活动占用。"),
    ("履职占用工时待遇保障", "职工代表因履行代表职权而占用工作时间的，其工资福利及其他待遇不受影响。", "repDutyBenefits", "employeeRepresentative exercisingMandate usesWorkTime", "employeeRepresentative && exercisingMandate && usesWorkTime", "111", "101 110 011", "核对工资福利等受到保障的情形。只计算履行代表职权所占的工作时间。"),
    ("基本养老保险缴费中断后权益", "职工、城镇个体劳动者缴纳基本养老保险费中断的，其个人账户继续保留，储存额继续计息。", "retainAndAccrue", "employee urbanSelfEmployed interrupted accountKept interestContinued", "(employee || urbanSelfEmployed) && interrupted && accountKept && interestContinued", "01111", "10110 01101 00111 10011", "核对适用人群、断缴事实和两项权益是否同时落实，未涵盖其他继续计息事由。"),
    ("职工工伤免责协议的效力", "用人单位不得与职工订立免除或者减轻其对职工因工伤亡依法应当承担责任的任何协议。用人单位违反以上规定与职工订立的协议无效。", "voidWorkAgreement", "employerEmployeeAgreement statutoryWorkLiability waiver reduction", "employerEmployeeAgreement && statutoryWorkLiability && (waiver || reduction)", "1110", "1100 0101 1010", "限同一用人单位与职工所订协议，判断本条无效事由。法定因工伤亡责任另核。"),
    ("最低生活保障给付条件", "对共同生活的家庭成员人均收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的宁夏户籍家庭，给予最低生活保障。", "ningxiaMinimum", "ningxiaRegistration perCapitaStrictlyBelow localAssetsPass", "ningxiaRegistration && perCapitaStrictlyBelow && localAssetsPass", "111", "110 101 011", "适用本条须同时满足地域、收入与财产条件。收入仅按共同生活成员核算，等于标准不算低于。"),
    ("因灾临时生活救助条件", "对遭受自然灾害侵害，自救能力弱、生活困难、急需救助的受灾人员，给予因灾临时生活困难救助。", "temporaryAid", "disasterVictim limitedSelfHelp hardship urgentNeed", "disasterVictim && limitedSelfHelp && hardship && urgentNeed", "1111", "0111 1011 1101 1110", "各条件由救助事实给出，只核对本条临时生活困难救助对象。"),
    ("受灾人员救助情形", "对因自然灾害使基本生活受到影响或者生命财产安全面临威胁的人员，给予受灾人员救助。", "disasterAid", "naturalDisaster subsistenceAffected lifeOrPropertyThreatened", "naturalDisaster && (subsistenceAffected || lifeOrPropertyThreatened)", "101", "011 100", "两项影响都按该自然灾害所致认定，任一项满足即可。"),
    ("增加抚养费的请求权", "夫妻离婚后子女随母亲生活的，女方可根据子女的生活、教育等实际需要，要求男方增加抚养费。", "increaseRequest", "divorced childWithMother actualNeeds", "divorced && childWithMother && actualNeeds", "111", "011 101 110", "女方以子女生活、教育等实际需要为据，可向男方提出增加请求。无自动增加的结论。"),
    ("隔代赡养的义务条件", "有负担能力的孙子女、外孙子女，对于子女已经死亡或者子女无力赡养的祖父母、外祖父母，有赡养的义务。", "grandchildDuty", "grandparentRelation ableToSupport childrenDeceased childrenUnable", "grandparentRelation && ableToSupport && (childrenDeceased || childrenUnable)", "1101", "1001 0101 1100", "亲属关系包括内外祖孙。祖辈子女是否死亡或无力赡养作为外部事实。"),
    ("农村义务性筹资筹劳费用豁免", "农村残疾人、残疾人家庭的未成年子女不承担义务性筹资筹劳费用。", "fundingExemption", "ruralDisabled childInDisabledFamily minor mandatoryContribution", "(ruralDisabled || (childInDisabledFamily && minor)) && mandatoryContribution", "0111", "0101 0011 1000", "本条不承担费用的情形仅及义务性筹资筹劳，未成年条件作用于子女。"),
    ("维修资金来源对应所有权", "业主缴存的维修资金属于全体业主所有；从公有住房售房款中提取的维修资金属于公有住房售房单位所有。", "repairFundTitle", "ownerDeposit extractedPublicSale allOwners publicSeller", "(ownerDeposit && allOwners) || (extractedPublicSale && publicSeller)", "1010", "1001 0110 0011", "核对单笔资金来源和主张的权属是否对应一项明示配对。款源及主张各自按单一类别提供。"),
    ("邮政运邮车辆减缴条件", "带有邮政专用标志的运邮车辆通过收费公路、桥梁时，减缴车辆通行费。", "postalToll", "postalMark carriesMail tollRoad bridge", "postalMark && carriesMail && (tollRoad || bridge)", "1110", "0110 1100 1001", "仅处理第一句的减缴情形，通行设施按本条收费路桥范围核实。其他证件不在本定义内。"),
    ("技术合同认定登记的保密义务主体", "技术合同认定登记机构及其工作人员对涉及国家秘密及约定了保密义务的技术合同，承担保密义务。", "contractActors", "registrationBody staffMember coveredContract", "(registrationBody || staffMember) && coveredContract", "101", "001 010 100", "仅判定负有保密义务的主体范围。该技术合同是否满足原文保密条件整体作为前提。"),
    ("医疗保障基金与罚没款项归集", "退回的基金退回原医疗保障基金财政专户；罚款、没收的违法所得依法上缴国库。", "fundDestination", "fundReturned fine confiscatedIncome originalAccount treasury", "(fundReturned && originalAccount) || ((fine || confiscatedIncome) && treasury)", "10010", "10001 01010 00110", "核对单笔资金的类型和应缴账户。款项及收款账户按各自的唯一分类输入。"),
    ("见义勇为荣誉待遇等级", "被授予省“见义勇为英雄”称号的人员享受省级劳动模范待遇，被授予省、市“见义勇为模范”称号的人员享受市级劳动模范待遇。", "honorLevel", "provinceHero provinceModel cityModel provinceBenefits cityBenefits", "(provinceHero && provinceBenefits) || ((provinceModel || cityModel) && cityBenefits)", "01001", "10001 01010 00110", "以单次授予的省英雄、省模范或市模范称号及相应待遇为输入，核对等级配对。"),
]
def price_scope_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,name,fields,expr,yes,no,note in PRICE_SCOPE_RECORDS:
        if src.count(q)!=1 or any(r.search(q) for r in (SKIP,FILTER,EXTRA)):continue
        pos=src.index(q)
        if pos and src[pos-1] not in '。；，：、）〕':continue
        return [label,q,[len(fields.split()),len(q)]]
def price_scope_render(tag,kind,quote):
    ((label,q,name,fields,expr,yes,no,note),)=[x for x in PRICE_SCOPE_RECORDS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    def case(bits):
        return func+' '+' '.join('true' if bit=='1' else 'false' for bit in bits)
    bad=no.split()
    checks=[case(yes)+' = true']+[case(bits)+' = false' for bits in bad]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} ({fields} : Bool) : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[1]} := by decide
{tests}'''

AREA_LIMIT_KINDS=set(["城镇个体劳动者的养老缴费比例","养老个人账户比例与来源","年度技术转让所得分段待遇","规划年限因规划类别而异","采矿许可年限与建设规模","年度绿化劳动的两种完成方式","年度绿化劳动的地域差异","集体合同届满前提出续订或重签","两种临时规划许可失效事由","农村宅基地处数与各区面积上限","选举资格年龄及政治权利例外","缴纳渔业资源增殖保护费","采矿权使用费不足一平方公里的计算","两类彩票留成的分别提取","公路用地以外的建筑控制区"])
KINDS.update(AREA_LIMIT_KINDS)
AREA_LIMIT_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
AREA_LIMIT_ROWS=[
    ["城镇个体劳动者的养老缴费比例","城镇个体劳动者按本人缴费基数的百分之二十五缴纳基本养老保险费。","pensionDue","(urbanSelfEmployed : Bool) (contributionBase payment : Nat)","urbanSelfEmployed && decide (100 * payment = 25 * contributionBase)","对个人缴纳的基本养老保险费精确交叉相乘，金额单位相同。",["true 1200 300"],["true 1200 301","false 1200 300"]],
    ["养老个人账户比例与来源","参保人员的基本养老保险个人账户按本人缴费工资的百分之八建立，由个人缴费形成。","personalAccount","(insured fundedByIndividual : Bool) (contributionWage credited : Nat)","insured && fundedByIndividual && decide (100 * credited = 8 * contributionWage)","仅核个人账户建立时的缴费工资比例与资金来源，金额同单位。",["true true 3000 240"],["true false 3000 240","true true 3000 239"]],
    ["年度技术转让所得分段待遇","在一个纳税年度内，企业技术转让所得不超过500万元的部分，免征企业所得税；超过500万元的部分，减半征收企业所得税。","transferParts","(annualYuan exemptPart halfRatePart : Nat)","exemptPart == min annualYuan 5000000 && halfRatePart == annualYuan - 5000000","按同一纳税年度企业技术转让所得整元数，核对免征部分与按减半征收处理的所得部分。两个分量均非税额。",["5000000 5000000 0","5000001 5000000 1","100 100 0"],["5000001 0 5000001","5000001 5000000 0"]],
    ["规划年限因规划类别而异","乡(镇)域规划期限为十年至十五年，集镇建设规划和村庄建设规划期限为五年至十年。","localPlan","(plan : String) (years : Nat)","(plan == \"乡(镇)域\" && decide (10 ≤ years ∧ years ≤ 15)) ||\n    ((plan == \"集镇建设\" || plan == \"村庄建设\") && decide (5 ≤ years ∧ years ≤ 10))","只核对三类规划的整年期限，两端均包含。",["\"乡(镇)域\" 15","\"集镇建设\" 5","\"村庄建设\" 10"],["\"集镇建设\" 11","\"乡(镇)域\" 9","\"乡(镇)域\" 16","\"村庄建设\" 4"]],
    ["采矿许可年限与建设规模","采石取土企业的采矿许可证有效期按照矿山建设规模，大型十年至三十年、中型五年至二十年、小型三年至十年。","miningYears","(scale : String) (years : Nat)","(scale == \"大型\" && decide (10 ≤ years ∧ years ≤ 30)) ||\n    (scale == \"中型\" && decide (5 ≤ years ∧ years ≤ 20)) ||\n    (scale == \"小型\" && decide (3 ≤ years ∧ years ≤ 10))","仅核采石取土企业的采矿证，规模已按建设标准认定。",["\"大型\" 30","\"中型\" 5","\"小型\" 3"],["\"小型\" 11","\"中型\" 21","\"大型\" 9","\"大型\" 31"]],
    ["年度绿化劳动的两种完成方式","履行义务植树的公民，除对十一岁至十七岁的青少年，可根据实际情况，就近安排参加力所能及的义务植树活动外，每人每年应植树不少于３棵，或者完成相当于两个劳动日的绿化工作量。","treeOrWork","(obligated : Bool) (age trees : Nat) (twoDayEquivalent : Bool)","obligated && !(decide (11 ≤ age ∧ age ≤ 17)) && (decide (3 ≤ trees) || twoDayEquivalent)","核对每人每年普通分支。十一至十七岁另行安排，未通过普通分支不代表未履行义务。",["true 18 3 false","true 22 0 true"],["true 17 3 true","true 11 3 false","true 20 2 false","false 20 3 true"]],
    ["年度绿化劳动的地域差异","凡是条件具备的地方，履行植树义务的公民，平原地区每人每年植树不少于三棵，山区、丘陵区、沙荒区每人每年植树不少于五棵；或者参加相应的育苗、整地、管护和其他绿化劳动。","regionalTrees","(feasible obligated : Bool) (area : String) (trees : Nat) (otherWork : Bool)","feasible && obligated && (otherWork || (area == \"平原\" && decide (3 ≤ trees)) ||\n    ((area == \"山区\" || area == \"丘陵区\" || area == \"沙荒区\") && decide (5 ≤ trees)))","按同一公民同一年度输入。其他方式须已认定属于相应的绿化劳动。",["true true \"平原\" 3 false","true true \"山区\" 5 false","true true \"丘陵区\" 0 true"],["true true \"沙荒区\" 4 false","true true \"平原\" 2 false","false true \"平原\" 3 false"]],
    ["集体合同届满前提出续订或重签","集体合同期满或者双方约定的终止条件出现，集体合同即行终止。集体合同期满前3个月内，合同双方均可向对方提出重新签订或续订集体合同的要求。","collectiveContract","(expired agreedEnd : Bool) (remainingMonths : Nat) (party newOrRenew : Bool)","!expired && !agreedEnd && party && newOrRenew && decide (1 ≤ remainingMonths ∧ remainingMonths ≤ 3)","只核未终止的集体合同距届满尚余一至三整个月时，双方任一方向对方提出重新签订或续订的情形。不处理零头月份和已终止后的请求。",["false false 3 true true","false false 1 true true"],["false false 4 true true","false true 2 true true","false false 2 false true"]],
    ["两种临时规划许可失效事由","取得临时用地规划许可证后六个月内，未申请办理临时用地手续的，该许可证失效。取得临时建设工程规划许可证后六个月内，未开工建设的，该许可证失效。","temporaryLapse","(landPermit : Bool) (completedMonths : Nat) (appliedInTime startedInTime : Bool)","decide (6 ≤ completedMonths) && (if landPermit then !appliedInTime else !startedInTime)","真指临时用地规划许可，假指临时建设工程规划许可。自取得后已经过的整月数及六个月期内是否申请、开工均须核实。",["true 6 false true","false 6 true false"],["true 5 false false","true 6 true false","false 6 false true"]],
    ["农村宅基地处数与各区面积上限","农村村民每户只能有一处宅基地，城市郊区、平原每户不超过一百三十三平方米，川地、塬地每户不超过二百平方米，山地、丘陵地每户不超过二百六十七平方米。","housePlot","(count : Nat) (area : String) (squareMetres : Nat)","count == 1 && (((area == \"城市郊区\" || area == \"平原\") && decide (squareMetres ≤ 133)) ||\n    ((area == \"川地\" || area == \"塬地\") && decide (squareMetres ≤ 200)) ||\n    ((area == \"山地\" || area == \"丘陵地\") && decide (squareMetres ≤ 267)))","以已经有宅基地的农村村民户为前提，按一户一处和整平方米数核对面积上限。",["1 \"平原\" 133","1 \"川地\" 200","1 \"山地\" 267"],["2 \"山地\" 1","1 \"城市郊区\" 134","1 \"塬地\" 201","1 \"丘陵地\" 268"]],
    ["选举资格年龄及政治权利例外","年满十八周岁的中华人民共和国公民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况和居住期限，都有选举权和被选举权。依照法律被剥夺了政治权利的人没有选举权和被选举权。","voteAndStand","(citizen : Bool) (age : Nat) (lawfullyDeprived : Bool)","citizen && decide (18 ≤ age) && !lawfullyDeprived","仅核本条明示的两项权利的共同条件。年龄按周岁，依法剥夺政治权利的事实由外部认定。",["true 18 false"],["true 17 false","true 18 true","false 19 false"]],
    ["缴纳渔业资源增殖保护费","渔业资源增殖保护费，为年捕捞总产值（以国家不变价计算）的百分之四，由捕捞者在办理捕捞许可证时一次缴纳。","fisheryFee","(byFisher singlePayment onLicensing : Bool) (annualValue fee : Nat)","byFisher && singlePayment && onLicensing && decide (100 * fee = 4 * annualValue)","年产值按国家不变价核定。核对缴款人、缴款次数、办理时点及金额比例。",["true true true 3500 140"],["true true true 3500 141","true false true 3500 140","true true false 3500 140"]],
    ["采矿权使用费不足一平方公里的计算","采矿权使用费按照矿区范围的面积逐年缴纳，标准为每平方公里每年一千元；不足一平方公里的，按实际面积收费。","smallMine","(annual : Bool) (squareMetres feeMilliYuan : Nat)","annual && decide (0 < squareMetres ∧ squareMetres < 1000000) && feeMilliYuan == squareMetres","仅核不足一平方公里的正面积，面积取整平方米，年费使用千分之一元作单位，未作金额舍入。",["true 500000 500000","true 999999 999999"],["true 500000 1000000","true 1000000 1000000","false 500000 500000"]],
    ["两类彩票留成的分别提取","市（州）、县（市、区）每年从福利彩票、体育彩票公益金留成中分别提取百分之十，用于残疾人康复、教育、维权、专项救助和体育事业等。","lotteryShares","(localLevel permittedUse : Bool) (welfare sports fromWelfare fromSports : Nat)","localLevel && permittedUse && decide (10 * fromWelfare = welfare ∧ 10 * fromSports = sports)","按列举的市县层级和同年金额，分别核对两类公益金留成，规定用途由外部核实。",["true true 200 100 20 10"],["true true 200 100 10 20","true false 200 100 20 10","false true 200 100 20 10"]],
    ["公路用地以外的建筑控制区","县道、乡道两侧自边沟（截水沟、坡脚护坡道）外缘起不少于一米的范围为农村公路用地；自公路用地外缘起县道不少于十米、乡道不少于五米的范围为建筑控制区。","roadWidths","(county : Bool) (landMetres controlMetres : Nat)","decide (1 ≤ landMetres ∧ (if county then 10 else 5) ≤ controlMetres)","真为县道，假为乡道。分别自沟等外缘、公路用地外缘测得两段宽度，整米比较。",["true 1 10","false 1 5"],["true 1 9","false 2 4","true 0 10"]],
]
def area_limit_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in AREA_LIMIT_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def area_limit_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in AREA_LIMIT_ROWS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    checks=[func+' '+z+' = true' for z in yes]+[func+' '+z+' = false' for z in no]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} {fields} : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[len(yes)]} := by decide
{tests}'''

BALLOT_STEPS_KINDS=set(["有修正案时的表决先后","有修正案时的表决先后","有修正案时的表决先后","预选改变候选人排序依据","预选改变候选人排序依据","书面质询的形式和内容","书面质询的形式和内容","解释与相应法规同等效力","解释与相应法规同等效力","按选区提名代表候选人","按选区提名代表候选人","按候选职务合计所得票数","选区选举工作小组人数","换届候选人女性比例下限","列席人员发言与表决权","常务委员会会议履职保障","同一职务先免后任的表决顺序","全程电子化登记的材料效力","政务信息资源与纸质文书的效力","受要约方的答复与拒绝条件","主任会议的召集主体"])
KINDS.update(BALLOT_STEPS_KINDS)
BALLOT_STEPS_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
BALLOT_STEPS_ROWS=[
    ["有修正案时的表决先后","交付表决的议案，如果有修正案的先表决修正案。","amendmentFirst","(related : Bool) (amendment main : Nat)","related && decide (amendment < main)","对同一交付表决事项，以投票序号核对相关修正案是否先于原案。没有修正案不适用本分支。",["true 1 2"],["true 2 1","true 1 1","false 1 2"]],
    ["有修正案时的表决先后","大会全体会议表决议案和决议、决定草案，有修正案的先表决修正案。","amendmentFirst","(related : Bool) (amendment main : Nat)","related && decide (amendment < main)","对同一交付表决事项，以投票序号核对相关修正案是否先于原案。没有修正案不适用本分支。",["true 1 2"],["true 2 1","true 1 1","false 1 2"]],
    ["有修正案时的表决先后","交付表决的议案，如果有相关修正案的，先表决修正案。","amendmentFirst","(related : Bool) (amendment main : Nat)","related && decide (amendment < main)","对同一交付表决事项，以投票序号核对相关修正案是否先于原案。没有修正案不适用本分支。",["true 1 2"],["true 2 1","true 1 1","false 1 2"]],
    ["预选改变候选人排序依据","代表候选人名单以姓名笔画排列。经过预选确定的候选人，按得票多少的顺序排列。","preselectionKey","(preselected : Bool) (criterion : String)","criterion == (if preselected then \"得票多少\" else \"姓名笔画\")","核对排序依据。笔划与笔画在输入中统一，不推断同票时的先后。",["true \"得票多少\"","false \"姓名笔画\""],["true \"姓名笔画\"","false \"得票多少\""]],
    ["预选改变候选人排序依据","各项职务的正式候选人名单按姓名笔划顺序排列。经过预选的，按得票多少的顺序排列。","preselectionKey","(preselected : Bool) (criterion : String)","criterion == (if preselected then \"得票多少\" else \"姓名笔画\")","核对排序依据。笔划与笔画在输入中统一，不推断同票时的先后。",["true \"得票多少\"","false \"姓名笔画\""],["true \"姓名笔画\"","false \"得票多少\""]],
    ["书面质询的形式和内容","质询案以书面方式提出，写明质询对象、质询的问题和内容。","writtenInquiry","(written identifiesTarget specifiesQuestion setsOutContent : Bool)","written && identifiesTarget && specifiesQuestion && setsOutContent","各项按同一质询案核实，不处理提出人数和受理程序。",["true true true true"],["false true true true","true false true true","true true false true","true true true false"]],
    ["书面质询的形式和内容","质询案以书面方式提出，写明质询的对象、质询的问题和内容。","writtenInquiry","(written identifiesTarget specifiesQuestion setsOutContent : Bool)","written && identifiesTarget && specifiesQuestion && setsOutContent","各项按同一质询案核实，不处理提出人数和受理程序。",["true true true true"],["false true true true","true false true true","true true false true","true true true false"]],
    ["解释与相应法规同等效力","地方性法规、自治条例、单行条例的解释同地方性法规、自治条例、单行条例具有同等效力。","interpretationParity","(authorized : Bool) (instrument : String) (interpretationRank originalRank : Nat)","authorized && (instrument == \"地方性法规\" || instrument == \"自治条例\" || instrument == \"单行条例\") && interpretationRank == originalRank","以原条指定主体作出的同一法规解释为前提，比较效力类别的编号，不把解释和原文内容等同。",["true \"地方性法规\" 2 2","true \"自治条例\" 3 3"],["true \"单行条例\" 3 4","false \"自治条例\" 3 3","true \"其他\" 2 2"]],
    ["解释与相应法规同等效力","常务委员会作出的地方性法规、自治条例和单行条例解释同地方性法规、自治条例和单行条例具有同等效力。","interpretationParity","(authorized : Bool) (instrument : String) (interpretationRank originalRank : Nat)","authorized && (instrument == \"地方性法规\" || instrument == \"自治条例\" || instrument == \"单行条例\") && interpretationRank == originalRank","以原条指定主体作出的同一法规解释为前提，比较效力类别的编号，不把解释和原文内容等同。",["true \"地方性法规\" 2 2","true \"自治条例\" 3 3"],["true \"单行条例\" 3 4","false \"自治条例\" 3 3","true \"其他\" 2 2"]],
    ["按选区提名代表候选人","人民代表大会的代表候选人，按选区提名产生。","nominationDistrict","(byDistrict : Bool) (candidateDistrict nominatingDistrict : Nat)","byDistrict && candidateDistrict == nominatingDistrict","核对代表候选人提名方式与所涉选区是否对应。选区编号由外部提供。",["true 3 3"],["false 3 3","true 3 4"]],
    ["按选区提名代表候选人","代表候选人按选区提名产生。","nominationDistrict","(byDistrict : Bool) (candidateDistrict nominatingDistrict : Nat)","byDistrict && candidateDistrict == nominatingDistrict","核对代表候选人提名方式与所涉选区是否对应。选区编号由外部提供。",["true 3 3"],["false 3 3","true 3 4"]],
    ["按候选职务合计所得票数","在投票选举中，委员候选人的得票数，将其获得的主任、副主任、委员的票数相加，计算为所得票数；副主任候选人的得票数，将其获得的主任、副主任的票数相加，计算为所得票数；主任候选人的得票数，只计算主任的得票数。","votesForPost","(candidate : String) (chair deputy member credited : Nat)","(candidate == \"委员\" && credited == chair + deputy + member) ||\n    (candidate == \"副主任\" && credited == chair + deputy) ||\n    (candidate == \"主任\" && credited == chair)","对同一候选人按参选职务选取票数分量，计入有效票数由外部给定。",["\"委员\" 5 3 2 10","\"副主任\" 5 3 2 8","\"主任\" 5 3 2 5"],["\"副主任\" 5 3 2 10","\"委员\" 5 3 2 8","\"主任\" 5 3 2 8"]],
    ["选区选举工作小组人数","各选区设选举工作小组，作为选举委员会的派出机构，由五至七人组成。","electionTeam","(districtLevel dispatchedByCommission : Bool) (members : Nat)","districtLevel && dispatchedByCommission && decide (5 ≤ members ∧ members ≤ 7)","仅核对选区层级、机构归属和小组人数，后文职责另核。",["true true 5","true true 7"],["true true 4","true true 8","true false 6"]],
    ["换届候选人女性比例下限","在地方各级人民代表大会换届选举时，省、设区的市人民代表大会代表候选人中，妇女比例不低于百分之二十五，逐步达到百分之三十，县、乡两级人民代表大会代表候选人中，妇女比例不低于百分之二十五。","candidateShare","(listedLevel renewal : Bool) (total women : Nat)","listedLevel && renewal && decide (0 < total ∧ women ≤ total ∧ total ≤ 4 * women)","只核所列各级换届候选人中妇女比例下限，逐步达到的目标另计。",["true true 12 3","true true 13 4"],["true true 13 3","true true 0 0","false true 12 3","true true 12 13"]],
    ["列席人员发言与表决权","列席常务委员会会议的人员有发言权，但无表决权。","nonvotingRights","(attendingWithoutSeat speechRight voteRight : Bool)","attendingWithoutSeat && speechRight && !voteRight","核对列席者的权利组合，是否实际发言不作条件。",["true true false"],["true true true","true false false","false true false"]],
    ["常务委员会会议履职保障","常务委员会组成人员，在常务委员会会议上的发言和表决，不受法律追究。","protectedSpeechOrVote","(member atStandingMeeting speaking voting : Bool)","member && atStandingMeeting && (speaking || voting)","核对本条不受法律追究的身份、场合和行为范围。",["true true true false","true true false true"],["false true false true","true false true false","true true false false"]],
    ["同一职务先免后任的表决顺序","同一职务的人员任免，先进行免职表决，再进行任职表决。","removeThenAppoint","(removalPost appointmentPost removalStep appointmentStep : Nat)","removalPost == appointmentPost && decide (removalStep < appointmentStep)","核对同一职务的两次表决序号。职务不同则本条顺序分支不适用。",["4 4 1 2"],["4 4 2 1","4 4 1 1","4 5 1 2"]],
    ["全程电子化登记的材料效力","全程电子化登记中，加具电子签名的电子文件、电子档案与纸质形式材料具有同等法律效力。","signedElectronic","(fullyElectronic signedDocument file archive : Bool) (digitalRank paperRank : Nat)","fullyElectronic && signedDocument && (file || archive) && digitalRank == paperRank","同一事项的材料已分类，电子签名是否有效由外部核实。比较法律效力类别编号。",["true true true false 3 3","true true false true 3 3"],["true false true false 3 3","true true true false 3 4","false true false true 3 3"]],
    ["政务信息资源与纸质文书的效力","政务部门通过全省统一的政务信息资源共享开放基础设施获取的政务信息资源，与纸质文书具有同等效力。","informationParity","(governmentAgency provincialPlatform : Bool) (dataRank paperRank : Nat)","governmentAgency && provincialPlatform && dataRank == paperRank","限政务部门从指定平台获取的信息资源，核对相应纸质文书与该资源的效力类别。",["true true 2 2"],["false true 2 2","true false 2 2","true true 3 2"]],
    ["受要约方的答复与拒绝条件","受要约方无正当理由不得拒绝，并应当自收到要约书之日起二十日内给予答复。","offerResponse","(refusal justified answered : Bool) (elapsedDays : Nat)","(!refusal || justified) && answered && decide (elapsedDays ≤ 20)","自收件起按适用规则核算经过日数。即使拒绝有正当理由也核对答复时间。",["false false true 20","true true true 19"],["true false true 18","true true true 21","false true false 10"]],
    ["主任会议的召集主体","常务委员会主任、副主任、秘书长组成主任会议，处理常务委员会的重要日常工作。主任会议由主任召集或者由主任委托副主任召集并主持。","callMeeting","(chairCalls delegated deputyCalls deputyPresides : Bool)","chairCalls || (delegated && deputyCalls && deputyPresides)","核对两条召集路径。后一项须由主任委托，同一副主任召集并主持。",["true false false false","false true true true"],["false false true true","false true true false"]],
]
def ballot_steps_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in BALLOT_STEPS_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def ballot_steps_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in BALLOT_STEPS_ROWS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    checks=[func+' '+z+' = true' for z in yes]+[func+' '+z+' = false' for z in no]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} {fields} : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[len(yes)]} := by decide
{tests}'''

SUBJECT_PARITY_KINDS=set(["企业适用用地政策的比较对象","企业适用用地政策的比较对象","两类学校的法律地位","两类学校的法律地位","民办学校教师与学生的法律地位","土地承包经营权首次登记申请","家庭承包的农户身份","林木林地国家所有的例外","封山育林成果的默认归属","社会团体编制与机构规格例外","宾馆饭店公用事业收费标准","居民供热用水结算价格","婚内共同财产的平等权利","禁渔期捕捞的一般禁止与例外","档案收集与保管的属地对应","集体合同的协商与书面要件","技术交易费款及支付方式","非物质文化遗产权益保护","贵州省义务植树活动季","经营者受侵害后的救济方式"])
KINDS.update(SUBJECT_PARITY_KINDS)
SUBJECT_PARITY_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
SUBJECT_PARITY_ROWS=[
    ["企业适用用地政策的比较对象","台湾同胞投资企业与本省其他企业同等适用相关用地政策。","landPolicy","(taiwanInvested provincialPeer sameMatter : Bool) (policy peerPolicy : Nat)","taiwanInvested && provincialPeer && sameMatter && policy == peerPolicy","核对同一用地事项两类企业适用的政策编号是否一致，不推断具体供地结果。",["true true true 4 4"],["true true true 4 5","true false true 4 4","true true false 4 4"]],
    ["企业适用用地政策的比较对象","台湾同胞投资企业与本省企业同等适用相关用地政策。","landPolicy","(taiwanInvested provincialPeer sameMatter : Bool) (policy peerPolicy : Nat)","taiwanInvested && provincialPeer && sameMatter && policy == peerPolicy","核对同一用地事项两类企业适用的政策编号是否一致，不推断具体供地结果。",["true true true 4 4"],["true true true 4 5","true false true 4 4","true true false 4 4"]],
    ["两类学校的法律地位","民办教育事业属于公益性事业，是社会主义教育事业的组成部分。民办学校与公办学校具有同等的法律地位。","schoolStatus","(privateSchool publicPeer : Bool) (privateStatus publicStatus : Nat)","privateSchool && publicPeer && privateStatus == publicStatus","核对学校类别及法律地位编码是否相同，不推定补助金额等具体待遇。",["true true 3 3"],["false true 3 3","true true 3 2"]],
    ["两类学校的法律地位","民办学校与公办学校具有同等的法律地位。","schoolStatus","(privateSchool publicPeer : Bool) (privateStatus publicStatus : Nat)","privateSchool && publicPeer && privateStatus == publicStatus","核对学校类别及法律地位编码是否相同，不推定补助金额等具体待遇。",["true true 3 3"],["false true 3 3","true true 3 2"]],
    ["民办学校教师与学生的法律地位","民办学校的教师、受教育者与公办学校的教师、受教育者具有同等的法律地位。","schoolMember","(privateAndPublic : Bool) (role peerRole : String) (status peerStatus : Nat)","privateAndPublic && (role == \"教师\" || role == \"受教育者\") && role == peerRole && status == peerStatus","分别在民办学校和公办学校内选取同类人员比较法律地位。",["true \"教师\" \"教师\" 2 2","true \"受教育者\" \"受教育者\" 4 4"],["true \"教师\" \"受教育者\" 2 2","true \"教师\" \"教师\" 2 3"]],
    ["土地承包经营权首次登记申请","以家庭承包方式取得的土地承包经营权，由发包方持土地承包经营合同等材料申请首次登记。","firstRegistration","(familyContract grantor initial contractAndMaterials : Bool)","familyContract && grantor && initial && contractAndMaterials","核对申请人是发包方、权利取得方式、登记类型和合同等材料，其他审查条件另计。",["true true true true"],["true false true true","true true false true","true true true false"]],
    ["家庭承包的农户身份","家庭承包的承包方是本集体经济组织的农户。","contractHousehold","(familyContract farmHousehold : Bool) (membership grantingCollective : Nat)","familyContract && farmHousehold && membership == grantingCollective","只核对家庭承包中农户的成员组织与发包集体一致。",["true true 1 1"],["true true 1 2","true false 1 1"]],
    ["林木林地国家所有的例外","森林、林木、林地属国家所有，但法律规定属于集体所有的森林、林木、林地和个人所有的林木除外。","forestDefault","(asset : String) (lawfulCollective privateTrees : Bool)","(asset == \"森林\" || asset == \"林木\" || asset == \"林地\") && !lawfulCollective && !(asset == \"林木\" && privateTrees)","判断本条国有一般分支，法定集体所有权及个人林木权属由外部先核实。",["\"森林\" false false","\"林地\" false false","\"林木\" false false"],["\"林木\" false true","\"林地\" true false","\"其他\" false false"]],
    ["封山育林成果的默认归属","封山育林期满，封山育林成果归属林地经营使用权人所有，法律另有规定或者当事人另有约定的除外。","forestResult","(termEnded legalException agreedException : Bool) (rightHolder claimant : Nat)","termEnded && !legalException && !agreedException && rightHolder == claimant","核对封山育林期满后的一般归属。两类例外的具体权属另定。",["true false false 7 7"],["true true false 7 7","true false true 7 7","true false false 7 8","false false false 7 7"]],
    ["社会团体编制与机构规格例外","学会、协会、基金会等社会团体不核定人员编制和确定机构规格，但国家和本省有特别规定的除外。","staffingDefault","(socialBody specialRule quotaAssigned rankAssigned : Bool)","socialBody && !specialRule && !quotaAssigned && !rankAssigned","只判一般分支的两项要求。国家和本省有无特别规定先行核实。",["true false false false"],["true true false false","true false true false","true false false true"]],
    ["宾馆饭店公用事业收费标准","宾馆饭店实行与一般工业企业同等的用水、用电、用气、用热收费标准。","hotelUtility","(hotel generalIndustry : Bool) (service : String) (rate industrialRate : Nat)","hotel && generalIndustry && ([\"水\", \"电\", \"气\", \"热\"] : List String).contains service && rate == industrialRate","比较同一种公用事业项目的收费标准编号，不比较最终账单。",["true true \"水\" 2 2","true true \"热\" 1 1"],["true true \"电\" 1 3","true true \"其他\" 2 2","true false \"气\" 3 3"]],
    ["居民供热用水结算价格","向居民供热的用水价格，按照居民生活用水价格结算。","residentialWater","(toResidents forHeating : Bool) (settled domesticWater : Nat)","toResidents && forHeating && settled == domesticWater","只比较同一地区同期供热用水结算价和居民生活用水单价，以同一单位输入。",["true true 3 3"],["true true 4 3","false true 3 3","true false 3 3"]],
    ["婚内共同财产的平等权利","妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益、处分的权利，不受双方收入状况等情形影响。","maritalEquality","(joint : Bool) (power : String) (woman spouse : Nat)","joint && ([\"占有\", \"使用\", \"收益\", \"处分\"] : List String).contains power && woman == spouse","核对同一项共同财产权能的权利标准，双方收入不进入比较。",["true \"收益\" 5 5","true \"占有\" 3 3"],["true \"处分\" 3 4","false \"使用\" 3 3"]],
    ["禁渔期捕捞的一般禁止与例外","在禁渔期禁止一切捕捞活动，人工养殖的除外。","closedSeason","(inSeason fishing artificialCulture : Bool)","inSeason && fishing && !artificialCulture","只判定本条一般禁止是否覆盖该活动，排除人工养殖不等于获得其他许可。",["true true false"],["true true true","false true false","true false false"]],
    ["档案收集与保管的属地对应","居民委员会、村民委员会的档案管理人员，负责收集、保管本居民委员会、村民委员会的档案。","committeeArchive","(archivist : Bool) (committee recordsOwner : Nat) (action : String)","archivist && committee == recordsOwner && (action == \"收集\" || action == \"保管\")","管理人员须属于原文两类委员会之一，核对具体职责和档案归属。",["true 2 2 \"收集\"","true 3 3 \"保管\""],["true 2 3 \"保管\"","false 3 3 \"保管\"","true 3 3 \"销毁\""]],
    ["集体合同的协商与书面要件","集体合同是企业职工一方与企业就劳动标准等事项平等协商签订的书面协议。","collectiveTerms","(staffAndEnterprise laborMatters equalNegotiation signedWritten : Bool)","staffAndEnterprise && laborMatters && equalNegotiation && signedWritten","限企业职工一方与本企业，核对原文定义要件，不判定合同生效。",["true true true true"],["false true true true","true true false true","true true true false"]],
    ["技术交易费款及支付方式","技术交易的价款、报酬或使用费及其支付方式，由技术交易各方协商议定。","technologyBill","(fee : String) (amountAgreed paymentAgreed : Bool)","(fee == \"价款\" || fee == \"报酬\" || fee == \"使用费\") && amountAgreed && paymentAgreed","协商议定须由本交易各方完成，金额与支付方式分开核对。",["\"报酬\" true true","\"使用费\" true true"],["\"报酬\" true false","\"价款\" false true","\"其他\" true true"]],
    ["非物质文化遗产权益保护","非物质文化遗产的知识产权及其基于传统知识、民间文艺所产生的其他权利，依法予以保护。","heritageInterest","(intangibleHeritage intellectualProperty otherRight traditionalKnowledge folkArt : Bool)","intangibleHeritage && (intellectualProperty || (otherRight && (traditionalKnowledge || folkArt)))","核对明示保护范围，传统知识或民间文艺须为该项其他权利的产生基础。",["true true false false false","true false true true false","true false true false true"],["true false true false false","false true false false false"]],
    ["贵州省义务植树活动季","每年第一季度为贵州省义务植树活动季。","guizhouSeason","(inGuizhou : Bool) (month : Nat)","inGuizhou && decide (1 ≤ month ∧ month ≤ 3)","适用于公历有效月份，只核对法定活动季的范围。",["true 1","true 3"],["true 4","false 3","true 0"]],
    ["经营者受侵害后的救济方式","经营者的合法权益不受侵犯。经营者对侵犯其合法权益的行为有检举、申诉和控告的权利。","operatorRemedy","(operator rightsInfringed : Bool) (remedy : String)","operator && rightsInfringed && ([\"检举\", \"申诉\", \"控告\"] : List String).contains remedy","核对受侵害的经营者可采用的列明方式，不处理受理结果。",["true true \"申诉\"","true true \"检举\""],["true false \"控告\"","false true \"申诉\"","true true \"其他\""]],
]
def subject_parity_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in SUBJECT_PARITY_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def subject_parity_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in SUBJECT_PARITY_ROWS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    checks=[func+' '+z+' = true' for z in yes]+[func+' '+z+' = false' for z in no]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} {fields} : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[len(yes)]} := by decide
{tests}'''

LISTED_CATEGORIES_KINDS=set(["志愿服务领域的明示范围","近亲属关系的明示范围","阳宗海主要入湖河道范围","延安革命遗址的列明单位","公共数据开放类型","劳动与社会保障监察方式","乡镇基层机关的明示范围","临床用血互助与援助类型","管理人员的记录监督阶段","林木种苗的种植或繁殖材料","林业生产和国土绿化材料","可利用的气候资源类型","可利用的气候资源类型","科研项目主持人的自主权","流动人口信息采集项目","地方标准制定流程中的环节","示范区先行启动区的五镇范围","行政执法监督事项的明示范围","数据流通交易主体变动事由","工作日期限用语"])
KINDS.update(LISTED_CATEGORIES_KINDS)
LISTED_CATEGORIES_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
LISTED_CATEGORIES_ROWS=[
    ["志愿服务领域的明示范围","志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、环境保护、科普宣传、医疗卫生、文化服务、平安创建、法律援助、应急救援、心理抚慰、社区服务、大型赛（展）会等社会公益服务。","volunteerActivity","(socialBenefit : Bool) (item : String)","socialBenefit && ([\"扶贫济困\", \"帮老助幼\", \"帮残助弱\", \"支教助学\", \"环境保护\", \"科普宣传\", \"医疗卫生\", \"文化服务\", \"平安创建\", \"法律援助\", \"应急救援\", \"心理抚慰\", \"社区服务\", \"大型赛（展）会\"] : List String).contains item","仅核社会公益服务的列举项。未列明项不作扩大推断。",["true \"扶贫济困\"","true \"大型赛（展）会\""],["false \"扶贫济困\"","true \"未列项目\""]],
    ["近亲属关系的明示范围","本办法所指近亲属包括：配偶、父母、子女、兄弟姐妹、祖父母、外祖父母、孙子女、外孙子女。","kinship","(relationToPerson : Bool) (item : String)","relationToPerson && ([\"配偶\", \"父母\", \"子女\", \"兄弟姐妹\", \"祖父母\", \"外祖父母\", \"孙子女\", \"外孙子女\"] : List String).contains item","给定相对本人的属实关系，核对是否为列明的近亲属。未列明项不作扩大推断。",["true \"配偶\"","true \"外孙子女\""],["false \"配偶\"","true \"未列项目\""]],
    ["阳宗海主要入湖河道范围","本条例所称阳宗海主要入湖河道包括：阳宗大河、七星河、鲁西冲河、东排浸沟。","inflow","(yangzongLake : Bool) (item : String)","yangzongLake && ([\"阳宗大河\", \"七星河\", \"鲁西冲河\", \"东排浸沟\"] : List String).contains item","核对所指水体及主要入湖河道名称。未列明项不作扩大推断。",["true \"阳宗大河\"","true \"东排浸沟\""],["false \"阳宗大河\"","true \"未列项目\""]],
    ["延安革命遗址的列明单位","本条例所称延安革命遗址，是特指国务院公布的全国重点文物保护单位，包括凤凰山麓革命旧址、杨家岭革命旧址、枣园革命旧址、王家坪革命旧址、陕甘宁边区政府旧址、陕甘宁边区参议会会场旧址、中国共产党六届六中全会旧址、岭山寺塔（延安宝塔）。","historicSite","(nationallyListed : Bool) (item : String)","nationallyListed && ([\"凤凰山麓革命旧址\", \"杨家岭革命旧址\", \"枣园革命旧址\", \"王家坪革命旧址\", \"陕甘宁边区政府旧址\", \"陕甘宁边区参议会会场旧址\", \"中国共产党六届六中全会旧址\", \"岭山寺塔（延安宝塔）\"] : List String).contains item","另核是否属国务院公布的全国重点文物保护单位。未列明项不作扩大推断。",["true \"凤凰山麓革命旧址\"","true \"岭山寺塔（延安宝塔）\""],["false \"凤凰山麓革命旧址\"","true \"未列项目\""]],
    ["公共数据开放类型","公共数据按照开放类型分为无条件开放、有条件开放和不予开放三种类型。","openingCategory","(publicData : Bool) (item : String)","publicData && ([\"无条件开放\", \"有条件开放\", \"不予开放\"] : List String).contains item","核对公共数据开放分类标签，未决定具体数据应归何类。未列明项不作扩大推断。",["true \"无条件开放\"","true \"不予开放\""],["false \"无条件开放\"","true \"未列项目\""]],
    ["劳动与社会保障监察方式","劳动和社会保障监察采取日常检查、专项检查和年度审查等方式。","laborInspection","(laborAndSocialSecurity : Bool) (item : String)","laborAndSocialSecurity && ([\"日常检查\", \"专项检查\", \"年度审查\"] : List String).contains item","限劳动和社会保障监察的列举方式。未列明项不作扩大推断。",["true \"日常检查\"","true \"年度审查\""],["false \"日常检查\"","true \"未列项目\""]],
    ["乡镇基层机关的明示范围","乡镇（包括乡、民族乡、镇）人民代表大会是基层国家权力机关，是地方国家政权的重要基础，是实现基层民主的有效形式。","grassrootsBody","(peoplesCongress : Bool) (item : String)","peoplesCongress && ([\"乡\", \"民族乡\", \"镇\"] : List String).contains item","判定原文称为基层国家权力机关的三类乡镇人民代表大会。未列明项不作扩大推断。",["true \"乡\"","true \"镇\""],["false \"乡\"","true \"未列项目\""]],
    ["临床用血互助与援助类型","医疗临床用血，实行公民个人储血、家庭成员互助、单位互助和社会援助相结合的用血制度。","clinicalSupport","(clinicalUse : Bool) (item : String)","clinicalUse && ([\"公民个人储血\", \"家庭成员互助\", \"单位互助\", \"社会援助\"] : List String).contains item","仅判定属于临床用血制度组成方式之一，不涉及具体医疗操作。未列明项不作扩大推断。",["true \"公民个人储血\"","true \"社会援助\""],["false \"公民个人储血\"","true \"未列项目\""]],
    ["管理人员的记录监督阶段","监督行政执法全过程记录制度落实情况，主要包括依法以文字、音像等形式，对执法活动的启动、调查取证、审核、决定、送达、执行等进行全过程记录并归档，全过程留痕和可回溯管理等情况。","recordStage","(enforcementRecordReview : Bool) (item : String)","enforcementRecordReview && ([\"启动\", \"调查取证\", \"审核\", \"决定\", \"送达\", \"执行\"] : List String).contains item","限全过程记录监督中明确列出的执法阶段，归档与留痕要求另核。未列明项不作扩大推断。",["true \"启动\"","true \"执行\""],["false \"启动\"","true \"未列项目\""]],
    ["林木种苗的种植或繁殖材料","本条例所称林木种苗，是指林木的种子和苗木，包括籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料。","treeMaterial","(plantingOrPropagationOfTrees : Bool) (item : String)","plantingOrPropagationOfTrees && ([\"籽粒\", \"果实\", \"根\", \"茎\", \"苗\", \"芽\", \"叶\", \"花\"] : List String).contains item","材料须属原文规定的林木种植或繁殖材料。未列明项不作扩大推断。",["true \"籽粒\"","true \"花\""],["false \"籽粒\"","true \"未列项目\""]],
    ["林业生产和国土绿化材料","本条例所称林木种苗是指用于林业生产和国土绿化的籽粒、果实、根、茎、苗、芽、叶、花等种植材料或者繁殖材料。","treePlanting","(forestryGreeningMaterial : Bool) (item : String)","forestryGreeningMaterial && ([\"籽粒\", \"果实\", \"根\", \"茎\", \"苗\", \"芽\", \"叶\", \"花\"] : List String).contains item","先核实林业生产和国土绿化的用途及种植或繁殖材料属性。未列明项不作扩大推断。",["true \"籽粒\"","true \"花\""],["false \"籽粒\"","true \"未列项目\""]],
    ["可利用的气候资源类型","本条例所称的气候资源，是指可以被人类生产和生活利用的太阳辐射、热量、云水、风和大气成分等自然物质和能量。","climateResource","(usableForProductionAndLife : Bool) (item : String)","usableForProductionAndLife && ([\"太阳辐射\", \"热量\", \"云水\", \"风\", \"大气成分\"] : List String).contains item","限可被人类生产和生活利用的自然物质和能量。未列明项不作扩大推断。",["true \"太阳辐射\"","true \"大气成分\""],["false \"太阳辐射\"","true \"未列项目\""]],
    ["可利用的气候资源类型","本条例所称气候资源，是指可以被人类生产和生活利用的太阳辐射、热量、风、云水和大气成分等能量和自然物质。","climateResource","(usableForProductionAndLife : Bool) (item : String)","usableForProductionAndLife && ([\"太阳辐射\", \"热量\", \"风\", \"云水\", \"大气成分\"] : List String).contains item","限可被人类生产和生活利用的自然物质和能量。未列明项不作扩大推断。",["true \"太阳辐射\"","true \"大气成分\""],["false \"太阳辐射\"","true \"未列项目\""]],
    ["科研项目主持人的自主权","科技项目实行项目主持人负责制。项目主持人享有技术路线决策权、科研计划执行权、科研人员聘用权、经费支配权等科研自主权，并对经费使用的合法性、真实性负责。","researchAutonomy","(projectLeader : Bool) (item : String)","projectLeader && ([\"技术路线决策权\", \"科研计划执行权\", \"科研人员聘用权\", \"经费支配权\"] : List String).contains item","仅核给定科技项目的主持人所享科研自主权，另有经费责任。未列明项不作扩大推断。",["true \"技术路线决策权\"","true \"经费支配权\""],["false \"技术路线决策权\"","true \"未列项目\""]],
    ["流动人口信息采集项目","流动人口信息采集项目包括：姓名、性别、民族、出生日期、公民身份号码、政治面貌、本人相片、常住户口所在地住址、居住地住址、联系方式等信息。","fieldName","(coveredPopulation : Bool) (item : String)","coveredPopulation && ([\"姓名\", \"性别\", \"民族\", \"出生日期\", \"公民身份号码\", \"政治面貌\", \"本人相片\", \"常住户口所在地住址\", \"居住地住址\", \"联系方式\"] : List String).contains item","仅判定字段类型是否被列举，无具体个人数据，也不判定采集授权。未列明项不作扩大推断。",["true \"姓名\"","true \"联系方式\""],["false \"姓名\"","true \"未列项目\""]],
    ["地方标准制定流程中的环节","地方标准的制定程序包括：申请、立项、起草、征求意见、技术审查、审核、编号、批准发布、备案。","standardStep","(localStandard : Bool) (item : String)","localStandard && ([\"申请\", \"立项\", \"起草\", \"征求意见\", \"技术审查\", \"审核\", \"编号\", \"批准发布\", \"备案\"] : List String).contains item","仅核对环节是否属于本条列明的地方标准制定程序。未列明项不作扩大推断。",["true \"申请\"","true \"备案\""],["false \"申请\"","true \"未列项目\""]],
    ["示范区先行启动区的五镇范围","示范区先行启动区包括吴江区黎里镇，青浦区金泽镇、朱家角镇，嘉善县西塘镇、姚庄镇。","townRegion","(initialZone : Bool) (item : String)","initialZone && ([\"吴江区黎里镇\", \"青浦区金泽镇\", \"青浦区朱家角镇\", \"嘉善县西塘镇\", \"嘉善县姚庄镇\"] : List String).contains item","按引文中的区县补齐同组镇名前缀，只核对先行启动区，不用于水乡客厅范围。未列明项不作扩大推断。",["true \"吴江区黎里镇\"","true \"嘉善县姚庄镇\""],["false \"吴江区黎里镇\"","true \"未列项目\""]],
    ["行政执法监督事项的明示范围","行政执法监督主要包括：行政执法重要制度落实情况、行政执法责任制落实情况、严格规范公正文明执法情况，以及依法应当监督的其他内容。","reviewItems","(administrativeReview : Bool) (item : String)","administrativeReview && ([\"行政执法重要制度落实情况\", \"行政执法责任制落实情况\", \"严格规范公正文明执法情况\"] : List String).contains item","核对行政执法监督列明的三项，其他依法纳入的事项另核。未列明项不作扩大推断。",["true \"行政执法重要制度落实情况\"","true \"严格规范公正文明执法情况\""],["false \"行政执法重要制度落实情况\"","true \"未列项目\""]],
    ["数据流通交易主体变动事由","数据流通交易主体发生合并、分立、解散、被宣告破产，相关权利和义务依法依规转移。","transferEvent","(dataTradingParticipant : Bool) (item : String)","dataTradingParticipant && ([\"合并\", \"分立\", \"解散\", \"被宣告破产\"] : List String).contains item","只判定依法依规转移相关权利义务的触发事由。未列明项不作扩大推断。",["true \"合并\"","true \"被宣告破产\""],["false \"合并\"","true \"未列项目\""]],
    ["工作日期限用语","本条例所称的“五日”“十日”均指工作日。","workingDays","(countsBusinessDays : Bool) (item : String)","countsBusinessDays && ([\"五日\", \"十日\"] : List String).contains item","给定期限词与是否按工作日计算，核对两项术语的口径。未列明项不作扩大推断。",["true \"五日\"","true \"十日\""],["false \"五日\"","true \"未列项目\""]],
]
def listed_categories_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in LISTED_CATEGORIES_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def listed_categories_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in LISTED_CATEGORIES_ROWS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    checks=[func+' '+z+' = true' for z in yes]+[func+' '+z+' = false' for z in no]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} {fields} : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[len(yes)]} := by decide
{tests}'''

RECORD_CONDITIONS_KINDS=set(["行政决定规定起算时刻的例外","预告登记权利及其事项范围","村民年龄计算日期及出生日期依据","民办教育与学校组织属性","土地开发和项目建设规划要求","开标主持与列席人员","勘察设计资质与承接业务范围","优先股股东表决与管理限制"])
KINDS.update(RECORD_CONDITIONS_KINDS)
RECORD_CONDITIONS_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
RECORD_CONDITIONS_ROWS=[
    ["行政决定规定起算时刻的例外","期间以时、日、月、年计算，期间开始的时或者日不计算在内。期间届满的最后一日为法定节假日的，以法定节假日后的第一日为期间届满的日期。期间不包括在途时间。期间从行政决定公布或者送达之日起计算，但行政决定载明起算时间的除外。","decisionStart","(explicitTime : Bool) (specified applicableNotice selected : Nat)","selected == (if explicitTime then specified else applicableNotice)","仅核起算依据。公布或送达的适用日期先核定，与载明的特殊起算时间按同一时间轴比较。计期间规则另核。",["true 8 3 8","false 8 3 3"],["true 8 3 3","false 8 3 8"]],
    ["预告登记权利及其事项范围","取得预告登记的权利人，就预告登记的事项享有对抗第三人的权利，并就房屋交付享有优先请求的权利。","advanceNotice","(registered : Bool) (entry matter : Nat) (thirdParty deliveryPriority : Bool)","registered && ((entry == matter && thirdParty) || deliveryPriority)","给定预告登记权利人，第一项对抗第三人须系同一事项。第二项只核对应房屋交付的优先请求。",["true 3 3 true false","true 3 3 false true"],["true 3 4 true false","false 3 3 false true"]],
    ["村民年龄计算日期及出生日期依据","有选举权和被选举权的村民的出生日期以身份证或者户籍登记为准，计算年龄的时间截止到选举日。","villagerAge","(eligible : Bool) (source : String) (cutoff electionDate : Nat)","eligible && (source == \"身份证\" || source == \"户籍登记\") && cutoff == electionDate","核对有两项选举权利的村民的出生日期依据和年龄计算截止日，日期编号由外部提供。",["true \"身份证\" 8 8","true \"户籍登记\" 8 8"],["true \"身份证\" 7 8","false \"身份证\" 8 8","true \"其他\" 8 8"]],
    ["民办教育与学校组织属性","民办教育事业属于社会公益性事业，是社会主义教育事业的组成部分。民办学校属于非企业性质的社会组织。","privateSchoolForm","(privateSchool socialOrganization enterprise : Bool)","privateSchool && socialOrganization && !enterprise","只核对后一句所述民办学校的组织性质，不涉及其他资格。",["true true false"],["true true true","true false false"]],
    ["土地开发和项目建设规划要求","开发区的土地开发、基础设施及投资项目建设，按照开发区总体规划和控制性详细规划进行。","zonePlan","(zoneProject masterPlan regulatoryPlan : Bool)","zoneProject && masterPlan && regulatoryPlan","对原文所列开发区建设事项，核对两项规划的要求是否同时满足。",["true true true"],["true true false","true false true"]],
    ["开标主持与列席人员","开标由招标人主持，所有投标人以及被邀请的相关行政监督部门参加。","bidOpening","(host tenderer : Nat) (allBidders invitedDepartments : Bool)","host == tenderer && allBidders && invitedDepartments","主持者须为本次招标人，两组参与事实分别就所有投标人和受邀相关部门核定。",["2 2 true true"],["2 3 true true","2 2 false true","2 2 true false"]],
    ["勘察设计资质与承接业务范围","取得勘察、设计资质的单位，按照规定可以承接与其资质等级确定的业务范围相应的工程咨询、技术服务业务。","qualifiedServices","(qualified withinGrade meetsRules : Bool) (service : String)","qualified && withinGrade && meetsRules && (service == \"工程咨询\" || service == \"技术服务\")","资格和等级范围分别按原文认定，仅核对列明的业务许可情形。",["true true true \"工程咨询\"","true true true \"技术服务\""],["true false true \"技术服务\"","false true true \"工程咨询\"","true true true \"其他\""]],
    ["优先股股东表决与管理限制","法人股、社会个人股为优先股。优先股按约定股利率先于普通股取得股利，优先股股东不参与企业管理，无表决权。","preferredShares","(share : String) (participates canVote : Bool)","(share == \"法人股\" || share == \"社会个人股\") && !participates && !canVote","只核对明列两种优先股的管理及表决限制，股利顺位与股利率另核。",["\"法人股\" false false","\"社会个人股\" false false"],["\"法人股\" true false","\"社会个人股\" false true","\"普通股\" false false"]],
]
def record_conditions_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in RECORD_CONDITIONS_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def record_conditions_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in RECORD_CONDITIONS_ROWS if x[0]==kind and x[1]==quote]
    func=f'{name}_{tag}'
    checks=[func+' '+z+' = true' for z in yes]+[func+' '+z+' = false' for z in no]
    tests='\n'.join('example : '+check+' := by decide' for check in checks)
    return f'''-- {note}
def {func} {fields} : Bool :=
  {expr}
theorem rule_{tag} : {checks[0]} ∧ {checks[len(yes)]} := by decide
{tests}'''

INTRO='''import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

'''
def render_clause(tag,kind,quote):
    if kind in RECORD_CONDITIONS_KINDS:return record_conditions_render(tag,kind,quote)
    if kind in LISTED_CATEGORIES_KINDS:return listed_categories_render(tag,kind,quote)
    if kind in SUBJECT_PARITY_KINDS:return subject_parity_render(tag,kind,quote)
    if kind in BALLOT_STEPS_KINDS:return ballot_steps_render(tag,kind,quote)
    if kind in AREA_LIMIT_KINDS:return area_limit_render(tag,kind,quote)
    if kind in PRICE_SCOPE_KINDS:return price_scope_render(tag,kind,quote)
    if kind in PAYMENT_TERM_KINDS:return payment_term_render(tag,kind,quote)
    if kind in BARGAIN_KINDS:return bargain_render(tag,kind,quote)
    if kind in CIVIC_TRIGGER_KINDS:return civic_trigger_render(tag,kind,quote)
    if kind in LOCAL_RANGE_KINDS:return local_range_render(tag,kind,quote)
    if kind in COUNCIL_TEST_KINDS:return council_test_render(tag,kind,quote)
    if kind in BALLOT_DETAIL_KINDS:return ballot_detail_render(tag,kind,quote)
    if kind in CITY_CASE_KINDS:return city_case_render(tag,kind,quote)
    if kind in CIVICS_CORE_KINDS:return civics_core_render(tag,kind,quote)
    if kind in CIVIC_KINDS:return civic_render(tag,kind,quote)
    if kind in LOCAL_LIMIT_KINDS:return local_limit_render(tag,kind,quote)
    if kind in PROCEDURE_KINDS:return proc_render(tag,kind,quote)
    if kind in APPOINT_KINDS:return appoint_render(tag,kind,quote)
    if kind in BALLOT_KINDS:return ballot_render(tag,kind,quote)
    if kind in CHAMBER_KINDS:return chamber_output(tag,kind,quote)
    label,office,years,body=parse(quote)
    assert kind==label
    return f'''def check_{tag} : Rule := ⟨"{office}", {years}, "{body}"⟩
theorem rule_{tag} (x : Record) : review check_{tag} x = .current ↔
    x.nominalYears = {years} ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_{tag} x
example : tests check_{tag} =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl'''

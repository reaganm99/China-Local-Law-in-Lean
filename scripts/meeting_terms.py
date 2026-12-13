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

INTRO='''import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

'''
def render_clause(tag,kind,quote):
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

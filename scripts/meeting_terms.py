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

# 本条明列的主体及事项关系。标题，引文，第一类对象，第二类对象，配对范围说明。
REGIONAL_COOP_ITEMS = [
    # 条文补录38101 起
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区服务和融入“一带一路”建设、长江经济带发展和长三角区域一体化发展等国家战略，增强对区域经济发展的示范引领和辐射带动作用。", "自贸试验区", "“一带一路”建设 长江经济带发展 长三角区域一体化发展", "服务和融入的国家战略"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区服务长江经济带高质量发展，加快产业绿色低碳发展，建立健全生态环境保护修复、生态补偿和区域协作等机制。", "自贸试验区", "生态环境保护修复 生态补偿 区域协作", "建立健全机制的领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区加强与长三角其他自贸试验区协作联动，主动服务长三角区域重点产业的优化布局和统筹发展，共同推动在投资管理、贸易监管、金融开放、人才流动、风险管控等方面形成改革试点经验。", "自贸试验区", "长三角其他自贸试验区", "协作联动的区域伙伴"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区加强与苏南国家自主创新示范区、长三角区域其他国家级开发区、国际合作园区、海关特殊监管区域、口岸等重要开放平台联动发展，放大自贸试验区辐射带动效应，促进创新要素自由流动与高效配置。", "自贸试验区", "苏南国家自主创新示范区 长三角区域其他国家级开发区 国际合作园区 海关特殊监管区域", "联动发展的开放平台"],
    ["区域协作及地方政策中明确对应的对象与事项", "试验区建设两岸电子商务经济合作区，推动与台湾地区在电子商务相关领域的投资与合作。", "台湾地区", "投资 合作", "仅限试验区电子商务相关事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "试验区探索与台湾地区在金融机构准入、金融业务、金融市场、金融产品等方面合作的具体途径，拓展两岸金融合作领域。", "台湾地区", "金融机构准入 金融业务 金融市场 金融产品", "试验区探索的金融合作领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区推进\"义新欧\"中欧班列市场化、国际化、专业化经营，构建复合型多式联运通道，制定并推行标准化多式联运运单等单证，发展与\"一带一路\"相关国家和地区间的国际中转业务。", "中欧班列", "市场化 国际化 专业化", "限义新欧班列的经营方向"],
    ["区域协作及地方政策中明确对应的对象与事项", "义乌试验区应当按照简政放权、放管结合、优化服务的原则，深化\"最多跑一次\"改革，推进政府数字化转型，建立与大众贸易自由化和便利化相适应的行政管理体制。", "义乌试验区", "简政放权 放管结合 优化服务", "深化改革须遵循的原则"],
    ["区域协作及地方政策中明确对应的对象与事项", "义乌试验区内土地利用符合省级基础设施、重大产业、特色小镇等用地政策的，给予优先支持。", "义乌试验区", "省级基础设施 重大产业 特色小镇", "以区内土地利用符合相应政策为前提，核对优先支持领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "本省加强与北京市、天津市和其他地区的交流合作，深化商事制度协同改革，推进协同监管，强化政务服务合作，促进跨境贸易协同开放发展，推动知识产权全链条协同保护，破解制约经营主体发展的区域性体制机制障碍，推动资源共享、互认互通、高效协作、同事同标、协同开放，共同营造京津冀一流营商环境，促进区域协同发展。", "北京市 天津市", "商事制度协同改革 协同监管 政务服务合作", "本省与列明地区交流合作中的事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "加强与北京市、天津市献血工作合作，推动实现信息互通共享，在血液使用、宣传招募、技术培训、血液质量管理等方面共享经验、统一标准、深化合作。", "北京市 天津市", "信息互通共享", "限献血工作跨地区合作的信息共享目标"],
    ["区域协作及地方政策中明确对应的对象与事项", "雄安新区应当推动开放型平台、\"一带一路\"国际合作平台建设，推动与相关国家和地区的交流合作。", "雄安新区", "开放型平台 国际合作平台", "新区应推动建设的平台，国际合作平台限原文指定倡议"],
    ["区域协作及地方政策中明确对应的对象与事项", "自治区积极参与共建“一带一路”和中蒙俄经济走廊建设，提升对外开放水平；", "自治区", "“一带一路” 中蒙俄经济走廊", "自治区参与共建的两项倡议"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区以市场取向的制度创新为核心，以探索总结可复制可推广的改革创新经验为基本要求，推动结构调整和产业升级，提升老工业基地发展整体竞争力和对外开放水平。", "自贸试验区", "可复制 可推广", "逐项核对总结改革创新经验的基本要求"],
    ["区域协作及地方政策中明确对应的对象与事项", "推进自贸试验区与\"一带一路\"沿线国家及日、韩等国家的国际产能和装备制造合作，促进由装备产品输出为主向技术、资本、产品、服务和标准输出并举转变，推动东北亚国家先进制造业、战略性新兴产业、现代服务业等产业在区内集聚发展。", "沿线国家 日 韩", "国际产能 装备制造", "限一带一路沿线国家及日、韩等国家与自贸试验区的合作方向"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区在国家确定的框架下，全面融入中蒙俄经济走廊建设，引导优势企业开展境外工程承包，推进境外园区建设。", "自贸试验区", "中蒙俄经济走廊建设", "限在国家确定的框架下的融入目标"],
    ["区域协作及地方政策中明确对应的对象与事项", "合作区为国内外投资者提供良好的投资环境和工作、生活条件。", "国内外投资者", "投资环境 工作 生活条件", "限合作区为投资者提供的环境和条件，工作指工作条件"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区服务和融入长三角一体化发展、长江经济带发展、中部地区崛起和“一带一路”建设，加强各自贸试验区之间的对接联动，发挥对区域经济发展的示范引领和辐射带动作用。", "自贸试验区", "长三角一体化发展 长江经济带发展 中部地区崛起 “一带一路”建设", "服务和融入的发展方向"],
    ["区域协作及地方政策中明确对应的对象与事项", "片区所在设区的市和平潭综合实验区成立片区工作领导小组，负责研究制定促进片区改革创新的政策措施，加强对片区发展中重大问题的协调，统筹推进片区的改革发展工作。", "片区所在设区的市 平潭综合实验区", "片区工作领导小组", "核对成立工作小组的主体与所设机构"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区内深化通关一体化改革，创新通关、查验、税收征管机制，促进区内通关便利，推进自贸试验区与进出境口岸间以及其他海关特殊监管区域货物流转监管制度创新。", "自贸试验区", "通关 查验 税收征管", "通关一体化改革中创新的机制"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区在口岸通关、认证认可、标准计量等方面，加强与21世纪海上丝绸之路沿线国家和地区的合作，提升贸易水平。", "海上丝绸之路沿线国家和地区", "口岸通关 认证认可 标准计量", "限与原文沿线地区的合作事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区内创造条件稳步推进人民币资本项目可兑换、利率市场化、人民币跨境使用和外汇管理等方面的改革创新。", "自贸试验区", "人民币资本项目可兑换 利率市场化 人民币跨境使用 外汇管理", "创造条件稳步推进的改革事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区统一内外资融资租赁企业准入标准、设立审批和事中事后监管，支持企业拓展融资租赁经营范围、融资渠道，推进融资租赁证券化，发展工程建设、飞机、船舶等大型设备保税融资租赁，建设区域性融资租赁集聚区。", "内外资融资租赁企业", "准入标准 设立审批 事中事后监管", "列出的事项实行内外资统一要求"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区推动对台服务贸易自由，在电信和运输服务、商贸服务、建筑业服务、产品认证服务、工程技术服务、专业技术服务等领域对台开放，取消或者放宽对台湾地区企业和居民的资质要求、股权比例限制、经营范围等准入限制措施，推进闽台服务行业管理标准和规则相衔接，促进闽台服务要素便捷流动。", "自贸试验区", "电信和运输服务 商贸服务 建筑业服务 产品认证服务 工程技术服务", "限推动对台服务贸易的明列领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区内各类市场主体的平等地位和发展权利受法律保护，在监管、税收和政府采购等方面享有公平待遇。", "各类市场主体", "监管 税收 政府采购", "限区内市场主体享有公平待遇的事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区借鉴境内外有关市场运行、城市发展、社会管理等方面的国际通行规则，营造国际化、市场化、法治化的开放开发环境，建设法治之区。", "实验区", "市场运行 城市发展 社会管理", "借鉴国际通行规则的领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区设立由台湾地区和其他境内外相关团体、知名人士、专家学者等组成的顾问机构，为重大决策事项提供咨询。", "相关团体 知名人士 专家学者", "顾问机构", "核对组成实验区顾问机构的主体类别"],
    ["区域协作及地方政策中明确对应的对象与事项", "发挥实验区与周边主要海港、空港枢纽的联动作用，加强与区外航运产业集聚区协同发展，培育新型航运业态，完善航运服务发展环境。", "实验区", "海港 空港", "核对联动的周边主要枢纽"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区创新投融资体制机制，构建多元化的投融资体系，保障重点建设项目和产业发展的资金需求。", "实验区", "重点建设项目 产业发展", "核对资金需求保障范围"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区探索两岸金融机构准入、金融业务、金融市场、金融产品等方面合作的具体途径，拓展两岸金融合作领域。", "两岸", "金融机构准入 金融业务 金融市场 金融产品", "限实验区探索的金融合作领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "加强实验区文化遗产保护，支持实验区与台湾地区开展民间信仰、族谱对接、寻根之旅等多种形式的民间文化交往交流，弘扬中华优秀传统文化，发展相关的文化业态。", "台湾地区", "民间信仰 族谱对接 寻根之旅", "限实验区支持的民间文化交往方式"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区推进与台湾地区、境外其他国家和地区环境保护交流合作，积极引进台湾地区和其他境外资金、环境保护技术和管理机制。", "台湾地区 境外其他国家和地区", "环境保护", "实验区推进交流合作的地区和领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区人大工委是省人大常委会派出机构，对省人大常委会负责并报告工作。", "实验区人大工委", "省人大常委会", "核对派出机关和报告对象"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区人大工委的工作经费列入实验区财政预算。", "实验区人大工委", "实验区财政预算", "工作经费列入的预算"],
    ["区域协作及地方政策中明确对应的对象与事项", "支持黄河流域城市融入一带一路建设，协同推进空中、陆上、网上、海上丝绸之路，发挥郑州航空港经济综合实验区、中国（河南）自由贸易试验区等国家战略平台功能，推动中欧班列（郑州）运贸一体化发展，构建完善的跨境电商、跨国采购生态圈和产业链，打造创新开放和绿色发展的黄河经济带。", "黄河流域城市", "空中 陆上 网上 海上", "融入一带一路建设中的丝绸之路协同方向"],
    ["区域协作及地方政策中明确对应的对象与事项", "济源示范区、郑州航空港区参照设区的市管理。", "济源示范区 郑州航空港区", "设区的市", "核对参照管理的层级"],
    ["区域协作及地方政策中明确对应的对象与事项", "探索体制机制创新，授权实验区设立具有特定管理职能的法定机构。", "实验区", "具有特定管理职能的法定机构", "限获授权可设立的机构类别"],
    ["区域协作及地方政策中明确对应的对象与事项", "实验区发展跨境电子商务，探索跨境电子商务新规则、新标准，完善海关监管、税收征退、跨境支付、信息物流等支撑系统，提供便捷高效的配套服务。", "跨境电子商务", "海关监管 税收征退 跨境支付 信息物流", "核对实验区拟完善的领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "示范区依托“武汉·中国光谷”品牌，重点发展光电子信息、生物医药、新能源和新材料、节能环保、智能制造等战略性新兴产业，加快发展互联网、云计算、大数据、地球空间信息及应用服务以及科技服务、金融服务等现代服务业，建设国际先进水平的创新型产业集群。", "示范区", "光电子信息 新能源和新材料 节能环保 智能制造", "限依托光谷品牌重点发展的部分产业"],
    ["区域协作及地方政策中明确对应的对象与事项", "建设非洲在华非资源性产品集散、交易、加工中心，设立非洲特色产品品类展销馆，建设非洲特色非资源性产品\"非洲投资生产---融资进口---保税加工---全球销售---易货贸易\"产业链。", "非资源性产品", "集散 交易 加工", "非洲在华非资源性产品中心功能"],
    ["区域协作及地方政策中明确对应的对象与事项", "省人民政府自贸试验区工作领导小组负责统筹研究自贸试验区政策、发展规划，研究决定自贸试验区发展重大问题，统筹指导改革试点任务。", "省人民政府自贸试验区工作领导小组", "自贸试验区政策 发展规划", "列明工作领导小组统筹研究的事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "广州南沙新区片区重点发展航运物流、特色金融、国际商贸、高端制造等产业，建设以生产性服务业为主导的现代产业新高地和具有世界先进水平的综合服务枢纽。", "广州南沙新区片区", "航运物流 特色金融 国际商贸 高端制造", "列明片区重点发展产业"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区规划建设粤港澳创新产业基地和现代服务业集聚发展区，促进粤港澳服务要素便捷流动，推进粤港澳服务行业管理标准和规则相衔接，逐步试行粤港澳认证及相关检测业务互认制度、服务业人员职业资格互认制度。", "自贸试验区", "粤港澳创新产业基地 现代服务业集聚发展区", "核对规划建设对象"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区支持开展海上、陆路、航空货运代理服务及多式联运代理服务、集装箱班列承包等业务，服务\"一带一路\"沿线国家和地区的转口贸易发展。", "自贸试验区", "海上 陆路 航空", "核对支持货运代理服务的运输方式"],
    ["区域协作及地方政策中明确对应的对象与事项", "支持自贸试验区企业加强与\"一带一路\"沿线自贸园区、国家合作开发具有丝绸之路特色的旅游线路和产品，广泛开展人文交流合作。", "自贸试验区企业", "旅游线路 产品", "限与原文沿线自贸园区、国家合作开发且具有丝绸之路特色的项目"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区全面对接粤港澳大湾区，深度参与内地与香港、澳门建立更紧密经贸关系安排合作。", "香港 澳门", "更紧密经贸关系安排", "核对自贸试验区参与的内地经贸合作安排"],
    ["区域协作及地方政策中明确对应的对象与事项", "北部湾经济区立足北部湾，面向东南亚，服务西南、华南和中南，以构建面向东盟开放合作示范区、广西高水平开放高质量发展引领区、西部陆海新通道门户枢纽和\"一带一路\"有机衔接的重要国际区域经济合作区为目标，建设中国---东盟开放合作的物流基地、商贸基地、加工制造基地和信息交流中心。", "北部湾经济区", "西南 华南 中南", "仅核服务区域"],
    ["区域协作及地方政策中明确对应的对象与事项", "自治区构建科技创新领域开放发展新格局，提升科技合作能力，拓展科技创新对外开放合作。参与全球科技创新治理与区域合作任务，深化以区域全面经济伙伴关系协定成员国以及\"一带一路\"沿线国家和地区等为重点的对外科技开放合作，加强与粤港澳大湾区以及其他科技创新发展较快区域的科技创新合作。", "自治区", "科技创新对外开放合作 全球科技创新治理", "核对自治区拓展科技合作和参与治理的领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "台湾农业技术人员、经营管理人员到农业合作试验区从业的，享受自治区和玉林市规定的相关优惠待遇。", "台湾农业技术人员 经营管理人员", "农业合作试验区", "限到区从业的台湾人员适用优惠的身份和区域条件"],
    ["区域协作及地方政策中明确对应的对象与事项", "在海南自由贸易港内注册的国际海运及其辅助性企业向境外支付运费及相关费用，符合规定的免于办理税务备案。", "国际海运及其辅助性企业", "运费 相关费用", "仅核海南自由贸易港内注册企业向境外支付且符合规定时免税务备案的费用类型"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区有序探索知识产权证券化，完善知识产权质押等融资模式。", "自贸试验区", "知识产权质押", "核对完善融资模式的列举项，不将探索证券化视为已实施"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区建立与其他自贸试验区协同开放机制，实行制度对接、产业协同、平台共建。", "其他自贸试验区", "制度对接 产业协同 平台共建", "核对与本区建立协同开放机制的具体形式"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区加强与沿海地区协同发展，建设与东部产业配套协作的高端制造业、现代服务业和临港产业基地，发展内外贸同船运输、国轮捎带业务，实现与沿海口岸的沟通合作。", "沿海地区", "高端制造业 现代服务业 临港产业", "限协同发展中与东部产业配套协作的基地类型"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区加强与沿江地区协同发展，深入推进川南临港片区国家对外开放口岸建设，深化与长江中下游港口合作，建立与沿江重要枢纽城市高效联运模式，实现成果共享、监管互认、业务互通。", "自贸试验区", "长江中下游港口", "仅处理沿江地区协同发展中的深化合作对象"],
    ["区域协作及地方政策中明确对应的对象与事项", "通过国际贸易\"单一窗口\"，为申报人提供进出口货物申报、运输工具申报、税费支付、贸易许可和原产地证书申领等全流程电子化服务，为进出境人员提供便利化服务，完善在线收付汇、出口退税申报、商品溯源等功能，共享国际贸易链条信息，支持扩大跨部门联网核查监管证件范围。", "申报人", "进出口货物申报 运输工具申报 税费支付", "核对国际贸易单一窗口向申报人提供的服务"],
    ["区域协作及地方政策中明确对应的对象与事项", "依托国家统一平台，与其他省、自治区、直辖市共同促进数字认证、电子证照等跨区域互通互认，支撑政务服务跨区域协同。", "其他省 自治区 直辖市", "数字认证 电子证照", "限依托国家统一平台的跨区域互通互认"],
    ["区域协作及地方政策中明确对应的对象与事项", "成都高新技术产业开发区管理委员会（以下简称管委会）为示范区管理机构，履行建设国家自主创新示范区职责，行使成都市人民政府赋予的规划、教育、科技、财政、土地、生态环境、市场监管等经济和社会管理权限。", "成都高新技术产业开发区管理委员会", "示范区管理机构", "核对指定的管理机构身份"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区建设具有国际先进水平的国际贸易“单一窗口”，探索将功能拓展至技术贸易、服务外包、维修服务等服务贸易领域，完善金融保险、物流通关、退（免）税申报、运输单证申报等功能，推动“单一窗口”与银行、保险、民航、铁路、邮政、电商、物流等行业企业对接，提升贸易便利化水平。", "国际贸易“单一窗口”", "技术贸易 服务外包 维修服务", "核对探索拓展的功能领域"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区探索更加开放的海外人才引进政策和服务管理制度，推进将有关外籍人才省级管理权限赋予自贸试验区，放宽外籍高端人才从业限制，建立外籍人员在自贸试验区工作许可制度，允许在中国高校毕业的优秀留学生在自贸试验区就业和创业，研究探索自贸试验区人才签证政策。", "自贸试验区", "海外人才引进政策 服务管理制度", "限探索更加开放的人才政策和服务管理"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区以制度创新为核心，以可复制可推广为基本要求，服务共建\"一带一路\"，推进西部大开发形成新格局、黄河流域生态保护和高质量发展，加大西部地区门户城市开放力度，建设全面改革开放试验田、内陆改革开放高地、\"一带一路\"经济合作和人文交流重要支点。", "自贸试验区", "可复制 可推广", "逐项核对制度创新的基本要求"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区应当与\"一带一路\"沿线国家共同建设经贸合作区、产业聚集区、农业合作区等园区，探索\"两国双园\"国际产能合作新模式，在海关、边检、原产地证书、物流、金融等方面为符合条件的境外合作提供便利。", "沿线国家", "经贸合作区 产业聚集区 农业合作区", "限与一带一路沿线国家应共同建设的园区"],
    ["区域协作及地方政策中明确对应的对象与事项", "支持自贸试验区内企业面向\"一带一路\"沿线国家开展服务外包，在境外设立分支机构、建立国际（离岸）接包中心以及研发中心，促进外贸增长方式转变。", "自贸试验区内企业", "分支机构 国际（离岸）接包中心", "核对面向沿线国家开展服务外包所支持的境外机构"],
    ["区域协作及地方政策中明确对应的对象与事项", "支持自贸试验区开展与\"一带一路\"沿线国家旅游合作，开发丝绸之路起点旅游走廊和精品旅游线路，推动旅游与研学、工业、文化、商业、生态、中医药等相融合的新业态发展。", "沿线国家", "旅游走廊 精品旅游线路", "限丝绸之路起点旅游合作项目"],
    ["区域协作及地方政策中明确对应的对象与事项", "自贸试验区建立与关中平原城市群联动发展工作机制，开展交通互联、产业互动、资源开放、服务共享、污染共治，推动关中平原城市群整体发展水平的提升。", "关中平原城市群", "交通互联 产业互动 资源开放 服务共享 污染共治", "联动发展机制的工作事项"],
    ["区域协作及地方政策中明确对应的对象与事项", "兰白自创区重点发展生物医药、高端装备制造、新能源、新材料、信息技术、节能环保等产业，加快发展物联网、云计算、人工智能、区块链、大数据应用服务以及科技服务、金融服务等现代服务业。", "兰白自创区", "高端装备制造 新能源 新材料 信息技术 节能环保", "列明部分重点发展产业"],
    ["区域协作及地方政策中明确对应的对象与事项", "支持自贸试验区推进公铁联运一次委托、一单到底、一次结算，建立符合多式联运发展特点的业务模式和规则标准，探索赋予运单物权凭证功能，加快与国际联运规则衔接和标准互认。", "公铁联运", "一次委托 一单到底 一次结算", "支持试验区推进的联运方式"],
    ["区域协作及地方政策中明确对应的对象与事项", "试验区坚持绿色、低碳、环保、智慧原则，推广循环经济发展模式，应用节能减排、清洁生产等新技术，构建园区资源循环利用产业链，实现低碳发展。", "试验区", "绿色 低碳 环保 智慧", "核对试验区坚持的原则"],
    ["区域协作及地方政策中明确对应的对象与事项", "试验区科学规划产业布局，明确产业发展重点，促进产业融合、区域融合、兵地融合，构建差异化发展的特色优势产业体系。", "试验区", "产业融合 区域融合 兵地融合", "列明规划产业布局时促进的融合方向"],
    # 条文补录38501 起
    ["地方办理机关、事项与适用对象", "具有独立利用价值的特定空间以及码头、油库等其他建筑物、构筑物所有权的登记，按照房屋所有权登记有关规定办理。", "具有独立利用价值的特定空间 码头 油库", "房屋所有权登记", "仅核对所有权登记参照的规定"],
    ["地方办理机关、事项与适用对象", "建设、勘察、设计、施工、监理、试验检测等单位委托咨询服务单位提供质量和安全生产技术、管理等咨询服务的，咨询服务单位对出具的咨询服务成果承担相应责任。", "建设 勘察 设计 施工 监理 试验检测", "咨询服务单位", "给定质量和安全生产咨询委托，受托方对其出具的成果承担相应责任"],
    ["地方办理机关、事项与适用对象", "认真研究处理代表建议、批评和意见并负责答复，是有关机关、组织的法定职责和应尽义务。", "有关机关 组织", "研究处理 答复", "核对代表建议、批评和意见的两项法定职责"],
    ["地方办理机关、事项与适用对象", "鼓励、引导和支持相关协会、学会、基金会等社会组织，参与公共文化服务，为公共文化服务提供法律、政策、金融、技术、管理和市场信息等方面的支持。", "相关协会 学会 基金会", "法律 政策 金融 技术 管理 市场信息", "限鼓励参与公共文化服务的社会组织和支持领域"],
    ["地方办理机关、事项与适用对象", "村（社区）股份经济合作社章程除载明本条例第八条所列各事项外，还应当载明股份设置及量化配置、单个农户家庭持有股份的最高比例、治理结构及制度、股份权能、股份转让办法等事项。", "股份经济合作社章程", "股份设置及量化配置 单个农户家庭持有股份的最高比例 治理结构及制度 股份权能 股份转让办法", "限第八条以外应当载明的事项，逐项检查"],
    ["地方办理机关、事项与适用对象", "建立与长江三角洲及其他相邻区域土壤污染防治联动工作机制，开展土壤污染预防、风险管控和修复、执法、应急处置等领域的合作。", "长江三角洲 其他相邻区域", "土壤污染预防 风险管控和修复 执法 应急处置", "核对土壤污染防治联动地区和合作领域"],
    ["地方办理机关、事项与适用对象", "设区的市、县（市）人民政府根据本行政区域的实际情况，确定限制或者禁止燃放烟花爆竹的时间、地点和种类。", "设区的市 县（市）", "时间 地点 种类", "限地方政府按本地实际情况确定限制或禁止的权限"],
    ["地方办理机关、事项与适用对象", "本条例所称的小型、微型企业，按照国家有关中小企业划型标准执行。", "小型 微型", "国家有关中小企业划型标准", "两类企业适用的划型标准"],
    ["地方办理机关、事项与适用对象", "本办法规定的罚没收入上缴国库。", "罚没收入", "国库", "限本办法项下的上缴收入与归集去向"],
    ["地方办理机关、事项与适用对象", "集会、游行、示威的主管机关，是集会、游行、示威举行地的县（市）公安局、城市公安分局；", "集会 游行 示威", "县（市）公安局 城市公安分局", "仅核一般情形下举行地的主管机关类型，跨域路线另核"],
    ["地方办理机关、事项与适用对象", "人大街道工委向常务委员会报告工作。", "人大街道工委", "常务委员会", "限工作报告的提交对象"],
    ["地方办理机关、事项与适用对象", "本省与长三角等区域其他省市在检验检测资质许可、监管执法、信用管理、风险防控、应急处置等方面加强合作，共同构建数据共享、结果互认、执法联动的检验检测监管体系。", "长三角等区域其他省市", "检验检测资质许可 监管执法 信用管理 风险防控 应急处置", "核对本省检验检测监管体系的合作领域"],
    ["地方办理机关、事项与适用对象", "本条例所称海洋经济，包括海洋产业和海洋相关产业，是指开发、利用和保护海洋的各类产业活动以及以各种投入产出为纽带、与海洋产业构成技术经济联系的生产和服务活动。", "海洋经济", "海洋产业 海洋相关产业", "核对概念中的两类产业，具体经济联系另核"],
    ["地方办理机关、事项与适用对象", "地方各级社会治安综合治理委员会和社会治安综合治理领导小组的办事机构，负责处理社会治安综合治理的日常工作。", "社会治安综合治理委员会 社会治安综合治理领导小组", "办事机构", "限定原文两类组织的日常事务承办层次"],
    ["地方办理机关、事项与适用对象", "鼓励种子生产经营者依法自愿成立种子行业协会，加强行业自律管理，维护成员合法权益，建设种业信息交流、科研联合攻关、品种联合试验等平台，为成员和行业发展提供技术培训、信用建设、市场营销和咨询等服务。", "种子生产经营者", "种子行业协会", "限鼓励依法自愿成立的行业组织及其发起主体"],
    ["地方办理机关、事项与适用对象", "大豆、油料和食用植物油的收购、销售、储存、运输和加工等经营活动，适用本条例除第十条第二款以外的规定。", "大豆 油料 食用植物油", "收购 销售 储存 运输 加工", "限第十条第二款以外的规定适用的明列经营范围"],
    ["地方办理机关、事项与适用对象", "支持构建政府、软件企业、社会多方协同的数据安全和网络安全治理模式，推广网络安全保险，加强软件源代码检测和安全漏洞管理，保障产业安全发展。", "政府 软件企业 社会", "数据安全 网络安全", "仅核对鼓励协同治理的主体与治理领域"],
    ["地方办理机关、事项与适用对象", "本条例所称道路交通安全设施，包括交通信号灯、交通标志、交通标线、交通监控设施、交通隔离设施、减速设施、行人过街设施和专用供电设施。", "道路交通安全设施", "交通信号灯 交通标志 交通标线", "列出设施定义中明确包含的前三类"],
    ["地方办理机关、事项与适用对象", "禁止伪造、变造、买卖、转让、租借特许猎捕证、特许捕捉证、狩猎证、人工繁育许可证及专用标识，出售、购买、利用国家重点保护野生动物及其制品的批准文件，或者允许进出口证明书、进出口等批准文件。", "伪造 变造 买卖 转让 租借", "特许猎捕证 特许捕捉证 狩猎证 人工繁育许可证 专用标识", "仅判给定行为与凭证组合是否落入首项禁令"],
    ["地方办理机关、事项与适用对象", "辅警按照职责分为勤务辅警和文职辅警。", "辅警", "勤务辅警 文职辅警", "核对按职责分列的法定类别"],
    ["地方办理机关、事项与适用对象", "农村集体资产是农业合作化和农民群众劳动积累的成果，承担稳定与完善统分结合的双层经营体制、发展农村集体经济、增加农民收入、促进共同富裕等功能。", "农村集体资产", "发展农村集体经济 增加农民收入 促进共同富裕", "仅列原条明示的部分经济社会功能"],
    ["地方办理机关、事项与适用对象", "劳动保障监察采取日常巡视检查、书面审查、专项检查、举报投诉调查等形式。", "劳动保障监察", "日常巡视检查 书面审查 专项检查 举报投诉调查", "核对明列的监察方式"],
    ["地方办理机关、事项与适用对象", "区域规划主要以发展规划确定的重点地区、跨行政区域且经济社会活动联系紧密的连片区域以及承担重大战略任务的特定区域为对象编制。", "区域规划", "发展规划确定的重点地区 跨行政区域且经济社会活动联系紧密的连片区域 承担重大战略任务的特定区域", "核对主要编制对象，保留连片区域的完整限定"],
    ["地方办理机关、事项与适用对象", "土地监察人员应恪守职责，秉公办事，清正廉洁，严格执法。", "土地监察人员", "恪守职责 秉公办事 清正廉洁 严格执法", "仅核对应履行的各项职业要求"],
    ["地方办理机关、事项与适用对象", "失业保险基金由设区的市本级、县（市）分别统筹，并逐步实现省级统筹。", "失业保险基金", "设区的市本级 县（市）", "分开核对分别统筹的层次，不把省级统筹目标当作已实现"],
    ["地方办理机关、事项与适用对象", "妇女在农村集体经济组织成员身份确认、土地承包经营、集体经济组织收益分配、土地征收补偿安置或者征用补偿以及宅基地使用等方面，享有与男子平等的权利。", "妇女", "成员身份确认 土地承包经营 集体经济组织收益分配 土地征收补偿安置 征用补偿 宅基地使用", "限农村集体经济组织中与男子享有平等权利的事项"],
    ["地方办理机关、事项与适用对象", "养老机构内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评聘等方面，执行与医疗机构同类专业技术人员相同的政策。", "医师 护士 康复技师", "执业资格 注册考核 专业技术职务评聘", "养老机构内设医疗机构的明列人员在同类岗位适用的同等政策"],
    ["地方办理机关、事项与适用对象", "基本养老保险基金免征税、费。", "基本养老保险基金", "税 费", "明列的免征项目"],
    ["地方办理机关、事项与适用对象", "常务委员会负责人事任免工作的机构承办国家机关工作人员任免的具体工作。", "常务委员会负责人事任免工作的机构", "国家机关工作人员任免", "承办机构与具体办理事项的对应"],
    ["地方办理机关、事项与适用对象", "常务委员会会议的议事记录，由常务委员会办公厅归档备查。", "常务委员会会议的议事记录", "常务委员会办公厅", "核对归档备查责任主体"],
    ["地方办理机关、事项与适用对象", "企业实行民主管理的基本形式是职工代表大会，其他形式包括企（厂）务公开、职工董事职工监事以及民主恳谈会、劳资协商会等。", "企业实行民主管理", "职工代表大会", "限基本形式，不把其他形式认作本项基本形式"],
    ["地方办理机关、事项与适用对象", "居家社区养老服务主要包括以下内容：为老年人提供生活照料、餐饮配送、保洁、助浴、辅助出行等家政服务；", "老年人", "生活照料 餐饮配送 保洁 助浴 辅助出行", "居家社区养老首项家政服务的对象与类别"],
    ["地方办理机关、事项与适用对象", "票箱由主持选举的人员和监票、计票人妥为保管。", "主持选举的人员 监票 计票人", "票箱", "核对依法保管票箱的人员类别，监票指监票人"],
    ["地方办理机关、事项与适用对象", "危险废物、医疗废物、工业废物、建筑垃圾、绿化作业垃圾、农业生产废物的收集、运输和处置按照相关规定执行。", "危险废物 医疗废物 工业废物 建筑垃圾 绿化作业垃圾 农业生产废物", "收集 运输 处置", "仅核按相关规定执行的活动范围"],
    ["地方办理机关、事项与适用对象", "本省加强与北京市、天津市以及周边地区在气象探测领域的沟通协作，优化气象探测站网布局，促进跨地区、跨部门气象数据共享，加强数据安全协同监管，强化气象灾害、大气污染等预警响应联动，提升区域防灾减灾救灾的气象服务保障能力。", "北京市 天津市 周边地区", "气象探测", "限本省加强沟通协作的地区与事项"],
    ["地方办理机关、事项与适用对象", "违反本条例第十四条第（一）、第（二）项规定的，责令其纠正违法行为，恢复原状。", "第（一） 第（二）", "纠正违法行为 恢复原状", "以第十四条列明两项的违反事实为前提，核对应责令的两项内容"],
    ["地方办理机关、事项与适用对象", "价格认定复核中人员指派、实物查（勘）验、市场调查、分析测算、听取意见、集体审议、中止或者终止等程序，适用本条例价格认定程序相关规定。", "价格认定复核", "人员指派 实物查（勘）验 市场调查 分析测算 听取意见 集体审议 中止 终止", "限适用价格认定程序相关规定的明列程序"],
    ["地方办理机关、事项与适用对象", "本省加强与北京市、天津市及其他地区电力领域的沟通协作，协同提高区域电网互联互通和电力余缺互济能力，共同维护良好的电力协作、电力安全环境和秩序，提升电力供应能力。", "北京市 天津市 其他地区", "电力领域", "核对与本省加强沟通协作的领域"],
    ["地方办理机关、事项与适用对象", "社会征信机构及其获取的信用信息的管理，适用国务院《征信业管理条例》。", "社会征信机构 信用信息", "《征信业管理条例》", "信用信息限机构获取者，核对管理事项适用依据"],
    ["地方办理机关、事项与适用对象", "赌资、赌具一律没收，赌博所得财物一律追缴，赌场上输欠、借欠的赌债一律无效。", "赌资 赌具", "没收", "仅核第一分句，不与赌博所得的追缴或赌债效力混同"],
    ["地方办理机关、事项与适用对象", "本条例有关行政处罚的规定，均指参赌者个人。", "行政处罚", "参赌者个人", "本条例处罚规定所指对象"],
    ["地方办理机关、事项与适用对象", "科普工作是一项社会公益事业，是国家基础建设、基础教育和科学技术工作的重要组成部分，是推动经济和社会发展的一项长期战略任务。", "科普工作", "国家基础建设 基础教育 科学技术工作", "核对属于哪些领域的重要组成部分"],
    ["地方办理机关、事项与适用对象", "在突发事件应急处置中因抢险救助、财产征用、医疗救护、生活保障等事项支出的费用，由相关人民政府、事件责任方和事件处置受益方共同分担。", "抢险救助 财产征用 医疗救护 生活保障", "相关人民政府 事件责任方 事件处置受益方", "仅核突发事件应急支出的共同负担人范围，未指定比例"],
    ["地方办理机关、事项与适用对象", "对行政执法人员资格管理和持证上岗制度监督，包括行政执法人员通过行政执法资格考试，取得行政执法证件情况；", "行政执法人员", "行政执法资格考试 行政执法证件", "限执法资格和持证上岗制度监督的前两项内容"],
    ["地方办理机关、事项与适用对象", "本条例所称万家寨引黄工程，包括输水隧道、渠道、涵（管）、渡槽、泵站、阀室（井）、水闸、调蓄工程、弃渣场、管理站、变电站、监测设备以及输电线路、通信线路、专用公路、标志物等各类配套设施。", "万家寨引黄工程", "输水隧道 渠道 涵（管） 渡槽 泵站", "核对列举的部分配套设施"],
    ["地方办理机关、事项与适用对象", "在引黄工程保护范围内，禁止从事第五条第二款第（一）、（二）、（三）项的行为。", "引黄工程保护范围", "第（一） （二） （三）", "限第五条第二款的三项引致禁止行为编号"],
    ["地方办理机关、事项与适用对象", "人大街道工委办理常务委员会交办的监督、选举以及其他工作。", "人大街道工委", "监督 选举", "核对常务委员会交办时明确列出的工作类别"],
    ["地方办理机关、事项与适用对象", "常务委员会有关保护妇女儿童合法权益方面的工作，由妇女儿童工作组承办。", "保护妇女儿童合法权益", "妇女儿童工作组", "限承办常务委员会所涉工作的主体"],
    ["地方办理机关、事项与适用对象", "建设省、市、县一体化的在线政务服务平台，实现与省投资项目在线审批监管平台、工程建设项目审批管理平台和省信用信息共享平台的互联互通。", "在线政务服务平台", "省投资项目在线审批监管平台 工程建设项目审批管理平台 省信用信息共享平台", "限一体化平台要互联互通的三个对象"],
    # 条文补录38701 起
    ["机构职责、服务范围及款项承担", "哲学社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想、邓小平理论、\"三个代表\"重要思想、科学发展观、习近平新时代中国特色社会主义思想；", "哲学社会科学普及", "马克思列宁主义 毛泽东思想 邓小平理论 科学发展观 习近平新时代中国特色社会主义思想", "节选第一项普及内容，其他明列和兜底项不排除"],
    ["机构职责、服务范围及款项承担", "本省集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县公安局、城市公安分局；", "集会 游行 示威", "公安局 城市公安分局", "限所列活动在举行地的一般管辖机关类型，跨区另定"],
    ["机构职责、服务范围及款项承担", "支持种业企业、科研机构、高等院校联合建设小杂粮育种创新平台，开展育种联合攻关。", "种业企业 科研机构 高等院校", "小杂粮育种创新平台", "核对获支持的联合建设主体和平台"],
    ["机构职责、服务范围及款项承担", "慈善组织兴办的非营利性学校以及为老年人、残疾人、困境儿童提供养护、康复、托管等社会服务的场所，其生活用电、用水、用气、用热按照居民生活类价格执行。", "非营利性学校 社会服务的场所", "生活用电 用水 用气 用热", "限慈善组织兴办的学校和原文对象与服务条件均符合的场所，按居民生活类价格执行"],
    ["机构职责、服务范围及款项承担", "私营企业工会的基本职责是:维护职工的合法权益，协调企业劳动关系，支持企业的生产经营管理，教育职工爱岗敬业，共谋企业发展。", "私营企业工会", "维护职工的合法权益 协调企业劳动关系 支持企业的生产经营管理", "列明工会的部分基本职责"],
    ["机构职责、服务范围及款项承担", "农村各类专业技术研究会、协会和农民技术协会，是农民自愿结合开展科学技术实践活动的群众组织，科协应对其进行指导。", "专业技术研究会 农民技术协会", "科协", "限农村由农民自愿结合开展科技实践的组织，核对应予指导的主体"],
    ["机构职责、服务范围及款项承担", "突发事件应对工作实行行政领导负责制，纳入政府工作年度目标责任制考核。", "突发事件应对工作", "行政领导负责制 政府工作年度目标责任制考核", "分别核对责任和纳入考核的制度"],
    ["机构职责、服务范围及款项承担", "辅警招聘按照报名、资格审查、笔试、面试、体能测试、考察、体检、公示、签订劳动合同等程序进行。", "辅警招聘", "报名 资格审查 笔试 面试 体能测试 考察 体检 公示 签订劳动合同", "核对程序环节，不判定是否符合录用资格"],
    ["机构职责、服务范围及款项承担", "新闻媒体对预防职务犯罪工作依法进行舆论监督。", "新闻媒体", "预防职务犯罪工作", "核对依法开展舆论监督的主体和对象"],
    ["机构职责、服务范围及款项承担", "代表提出建议、批评和意见以及参加建议、批评和意见办理工作情况记入代表履职情况。", "建议 批评 意见", "提出 参加", "限代表履职记录中的提出与参与办理两种情形"],
    ["机构职责、服务范围及款项承担", "常务委员会任免的人员，任职、离职时间，以常务委员会会议通过的时间为准。", "任职 离职", "常务委员会会议通过的时间", "限由常委会任免人员，核对认定时间的依据"],
    ["机构职责、服务范围及款项承担", "元上都遗址是指位于内蒙古自治区锡林郭勒盟正蓝旗和多伦县境内的以元上都都城遗址为核心的文物遗存，包括城址、祭祀遗址、墓葬区以及行宫遗址。", "元上都遗址", "城址 祭祀遗址 墓葬区 行宫遗址", "以原文地点和核心遗址为前提，核对列出的文物遗存类型"],
    ["机构职责、服务范围及款项承担", "文职辅警依法协助公安机关非执法岗位人民警察开展行政管理、技术支持、警务保障等工作。", "文职辅警", "行政管理 技术支持 警务保障", "限协助公安机关非执法岗位人民警察的工作范围"],
    ["机构职责、服务范围及款项承担", "常务委员会组成人员对备案审查工作情况报告的审议意见连同备案审查工作情况报告，一并交由有关制定机关研究处理。", "审议意见 备案审查工作情况报告", "有关制定机关", "两份材料须一并交付研究处理，逐项核对接收方"],
    ["机构职责、服务范围及款项承担", "保护区位于呼伦贝尔市新巴尔虎右旗、新巴尔虎左旗、满洲里市和扎赉诺尔区境内，属于野生动物类型、湿地生态系统类型、草原生态系统类型的综合型自然保护区。", "保护区", "新巴尔虎右旗 新巴尔虎左旗 满洲里市 扎赉诺尔区", "仅核对所在呼伦贝尔市的行政区域，不表示整个旗市区都在保护范围"],
    ["机构职责、服务范围及款项承担", "统筹基金主要用于参保人员的住院、门诊紧急抢救、门诊特殊慢性病等医疗支出。", "统筹基金", "住院 门诊紧急抢救 门诊特殊慢性病", "限参保人员的医疗支出，列举主要用途，不计算报销金额"],
    ["机构职责、服务范围及款项承担", "保护区位于呼和浩特市、包头市、乌兰察布市境内，属于森林生态系统类型。", "保护区", "呼和浩特市 包头市 乌兰察布市", "核对保护区所在城市，不扩张法定界线"],
    ["机构职责、服务范围及款项承担", "道路交通事故社会救助基金用于垫付机动车道路交通事故中受害人人身伤亡的丧葬费用、部分或者全部抢救费用、一次性困难救助等。", "道路交通事故社会救助基金", "丧葬费用 抢救费用 一次性困难救助", "只判断机动车道路事故中受害人人身伤亡时可垫付的项目类别"],
    ["机构职责、服务范围及款项承担", "外国人在自治区范围内举行和参加集会、游行、示威，适用《集会游行示威法》和本办法。", "外国人", "举行 参加", "限自治区内集会游行示威适用本办法的主体与行为"],
    ["机构职责、服务范围及款项承担", "常务委员会要听取人大代表对各方面工作提出的建议、批评和意见，并认真研究处理；", "常务委员会", "建议 批评 意见", "核对应听取并研究处理的人大代表意见类型"],
    ["机构职责、服务范围及款项承担", "科协参与地方事务的政治协商，科学决策，民主监督，组织科学技术工作者参与科学技术政策、法规制定工作。", "科协", "政治协商 科学决策 民主监督", "限参与地方事务的三种方式"],
    ["机构职责、服务范围及款项承担", "科普是一项社会公益事业，是科学技术工作的重要组成部分，是实施科教兴区和可持续发展战略的一项长期任务。", "科普", "社会公益事业 科学技术工作", "仅判定科普的社会公益性质和在科技工作中的归属"],
    ["机构职责、服务范围及款项承担", "代表通过视察、座谈、走访等形式，在深入实际，调查研究的基础上，对有关机关和组织各方面的工作积极提出建议、批评和意见。", "代表", "视察 座谈 走访", "核对原文列明的调研方式"],
    ["机构职责、服务范围及款项承担", "主席团决定按代表建议、批评和意见处理的代表议案，按《辽宁省人民代表大会代表建议、批评和意见工作条例》的规定办理。", "代表议案", "《辽宁省人民代表大会代表建议 批评和意见工作条例》", "须由主席团决定按代表建议批评和意见处理，核对办理依据"],
    ["机构职责、服务范围及款项承担", "社区养老服务主要是依托社区养老服务设施，为老年人提供日间照护、短期托养、助餐等服务以及其他支持性服务。", "社区养老服务", "日间照护 短期托养 助餐", "针对老年人并依托社区养老设施的服务类型"],
    ["机构职责、服务范围及款项承担", "劳动监察采取举报专查、日常检查、专项检查和年度检查等方式进行。", "劳动监察", "举报专查 日常检查 专项检查 年度检查", "仅核对检查方式"],
    ["机构职责、服务范围及款项承担", "使用标准地名、保护地名标志是单位和每个公民应尽的义务。", "单位 公民", "使用标准地名 保护地名标志", "核对应履行的两项地名义务"],
    ["机构职责、服务范围及款项承担", "申请地名命名、更名，应填写《地名命名更名申报表》，并附文字说明材料。", "命名 更名", "《地名命名更名申报表》 文字说明材料", "申请地名所列两类材料须同时提交，逐一核对材料种类"],
    ["机构职责、服务范围及款项承担", "生产经营单位在发生合并、分立、解散、破产、转让等情形时，其相关单位主要负责人应当首先明确安全生产责任，落实重大危险源和生产安全事故隐患监控治理责任。", "生产经营单位", "合并 分立 解散 破产 转让", "仅核对单位发生变化的列举情形，具体责任另核"],
    ["机构职责、服务范围及款项承担", "矿长（含矿务局长、矿山公司经理，下同）是矿山安全生产的第一责任者，对本企业的安全生产全面负责。", "矿长 矿务局长 矿山公司经理", "第一责任者", "核对矿山安全生产的责任主体范围"],
    ["机构职责、服务范围及款项承担", "对生产领域涉案物品，按完工程度和成本折合计算。", "生产领域涉案物品", "完工程度 成本", "核对折合计算的两项依据，不虚设具体折算率"],
    ["机构职责、服务范围及款项承担", "对已使用或已陈旧的涉案物品，按成新率、尚存使用价值或残值折合计算。", "已使用 已陈旧", "成新率 尚存使用价值 残值", "核对涉案物品类型与折合计算的相关依据"],
    ["机构职责、服务范围及款项承担", "渔船证件不准买卖、出租、转让、涂改和擅自制造。", "渔船证件", "买卖 出租 转让 涂改 擅自制造", "核对证件所涉禁止行为"],
    ["机构职责、服务范围及款项承担", "将常务委员会会议对各项报告的审议意见，交报告机关研究处理。", "各项报告的审议意见", "报告机关", "核对常委会会议审议意见的研究处理对象"],
    ["机构职责、服务范围及款项承担", "任免省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员。", "省高级人民法院", "副院长 审判委员会委员 庭长 副庭长 审判员", "核对省法院所列任免职务，不含其他法院"],
    ["机构职责、服务范围及款项承担", "除本章规定外，区域性、行业性工资集体协商其他程序，依照本条例第四章、第五章、第六章、第七章规定的协商、报送、审查、监督和争议处理程序执行。", "区域性 行业性", "协商 报送 审查 监督 争议处理", "限本章规定外的工资集体协商程序，适用本条例第四至第七章"],
    ["机构职责、服务范围及款项承担", "科技成果转化的财政经费，主要用于科技成果转化的引导资金、贷款贴息、补助资金和风险投资以及其他促进科技成果转化的资金用途。", "科技成果转化的财政经费", "引导资金 贷款贴息 补助资金 风险投资", "核对主要资金用途"],
    ["机构职责、服务范围及款项承担", "公证机构一般为事业单位法人。", "公证机构", "事业单位法人", "核对一般组织形式，不排除其他法定形式"],
    ["机构职责、服务范围及款项承担", "公证机构的执业区域以所在的设区的市和自治州辖区为执业区域。", "公证机构", "设区的市 自治州", "执业区域限机构所在的市或州辖区"],
    ["机构职责、服务范围及款项承担", "农村公路日常养护方式逐步由群众性养护和季节性养护向专业性和经常性养护转变。", "农村公路日常养护", "专业性 经常性", "核对逐步转变的目标形式，非现状判断"],
    ["机构职责、服务范围及款项承担", "集体林地、草地、果园、渔塘等农村土地的发包收入按土地权属归所有者所有。", "集体林地 草地 果园 渔塘", "所有者", "发包收入按土地权属归对应所有者"],
    ["机构职责、服务范围及款项承担", "集体经济组织应当按照县级土地利用总体规划和水土保持规划，治理开发\"四荒\"。", "集体经济组织", "县级土地利用总体规划 水土保持规划", "核对治理开发四荒所须遵循的规划"],
    ["机构职责、服务范围及款项承担", "农村审计人员工作补贴，比照同级国家审计人员工作补贴的有关规定执行。", "农村审计人员工作补贴", "同级国家审计人员工作补贴", "核对比照的同级待遇依据"],
    ["机构职责、服务范围及款项承担", "国家投入的特大抗旱补助费，主要用于补助遭受严重干旱灾害的区域旱情监测，兴建应急抗旱水源和抗旱设施，添置提运水设备及运行的费用。", "特大抗旱补助费", "旱情监测 应急抗旱水源 抗旱设施", "限国家投入对严重干旱灾害区域的主要补助用途"],
    ["机构职责、服务范围及款项承担", "集体经济组织兴办的企业、事业所形成的新增资产，全部归集体经济组织所有。", "企业 事业", "集体经济组织", "仅核对该组织兴办的企事业所形成新增资产的归属"],
    ["机构职责、服务范围及款项承担", "由骨干管网到成片开发小区的支线管网和小区内的供热管线的建设资金由建设单位承担。", "支线管网 供热管线", "建设单位", "限骨干管网至成片开发小区的支线和小区内供热管线，核对建设资金承担人"],
    ["机构职责、服务范围及款项承担", "水网工程应当按照“谁投资、谁所有，谁受益、谁负担”的原则依法明晰所有权、经营权和管理权。", "水网工程", "所有权 经营权 管理权", "依投资归属及受益负担原则依法明晰的权利类别"],
    ["机构职责、服务范围及款项承担", "对行政执法公示制度落实情况进行监督，主要包括行政执法主体、人员、职责、权限、依据、程序、监督方式、救济渠道等行政执法信息向社会公开；", "行政执法公示", "职责 权限 依据 程序 监督方式 救济渠道", "核对监督公开的部分信息类别"],
    ["机构职责、服务范围及款项承担", "对行政执法全过程记录制度落实情况进行监督，主要包括通过文字、音像等方式，对执法活动进行全过程记录并归档，实现全过程留痕和可回溯管理等。", "全过程记录", "文字 音像", "核对监督涉及的记录方式，归档和留痕另核"],
    ["机构职责、服务范围及款项承担", "对重大行政执法决定法制审核制度落实情况进行监督，主要包括明确法制审核主体、范围、内容、程序、责任等，对执法主体、执法权限、执法程序、事实认定、法律适用和执法文书等法制审核。", "法制审核", "执法主体 执法权限 执法程序 事实认定 法律适用 执法文书", "限重大行政执法决定法制审核的内容"],
    ["机构职责、服务范围及款项承担", "对行政执法资格和证件管理制度执行情况进行监督，主要包括行政执法人员资格考试和取得行政执法证件；", "行政执法资格和证件管理", "资格考试 取得行政执法证件", "核对原文第一组监督事项"],
    ["机构职责、服务范围及款项承担", "城市防洪实行市长负责制。", "城市防洪", "市长负责制", "核对防洪事务实行的责任制度"],
    ["机构职责、服务范围及款项承担", "地区人大工委是省人大常委会在大兴安岭地区设立的工作委员会，是省人大常委会派出的工作机构，对省人大常委会负责并报告工作。", "地区人大工委", "省人大常委会", "限大兴安岭地区的派出机关及工作报告对象"],
    ["机构职责、服务范围及款项承担", "职工代表的义务：代表和维护职工的合法权益，反映职工的意见和要求，执行职工代表大会的决议、决定，做好职工代表大会交办的各项工作。", "职工代表", "代表和维护职工的合法权益 反映职工的意见和要求", "核对列明的代表义务"],
    ["机构职责、服务范围及款项承担", "村建立承包合同管理小组，由村民委员会主任、会计、调解主任和村民代表组成，由村民委员会主任兼任组长。", "承包合同管理小组", "村民委员会主任 会计 调解主任 村民代表", "核对组成人员，组长职务另核"],
    ["机构职责、服务范围及款项承担", "司法鉴定人在人民法院指定日期出庭作证所发生的交通费、住宿费、误餐费和误工补贴等必要费用，由申请人先行垫付，司法鉴定机构代为收取。", "交通费 住宿费 误餐费 误工补贴", "申请人", "限司法鉴定人按法院指定日期作证的必要费用，逐项核对先行垫付人"],
    ["机构职责、服务范围及款项承担", "及时修缮公有房产，保证基本使用功能，是产权单位应尽的责任。", "公有房产", "产权单位", "核对及时修缮和保证基本使用功能的责任人"],
    ["机构职责、服务范围及款项承担", "教师考核结果记入本人业务档案，作为受聘任教、晋升职务和工资、实施奖惩的重要依据。", "教师考核结果", "受聘任教 晋升职务和工资 实施奖惩", "仅核对原文列举的重要依据用途"],
    ["机构职责、服务范围及款项承担", "防洪费用按照政府投入与受益者合理承担的原则筹集。", "防洪费用", "政府投入 受益者合理承担", "核对筹集费用的两项原则，未推定各自比例"],
    # 条文补录38901 起
    ["地方职责、权利范围及政策适用事项", "编纂出版地方志书、综合年鉴，要达到资料翔实准确，分类科学、领属得当，地方特色突出，审校、装祯、印刷符合出版要求的质量标准。", "地方志书 综合年鉴", "资料翔实准确 分类科学 领属得当 地方特色突出", "编纂出版时逐一核对所列质量要求"],
    ["地方职责、权利范围及政策适用事项", "科协及所属学会（协会、研究会，下同）接受委托，组织相关科学技术工作者承担或参加科技项目评估、科技成果鉴定、专业技术职务资格评审和科技新产品鉴定、自然灾害损失鉴定、技术标准制定与修改等事务。", "科协 所属学会", "科技项目评估 科技成果鉴定 专业技术职务资格评审", "以接受委托为前提，核对组织科技工作者可承担或参加的事务"],
    ["地方职责、权利范围及政策适用事项", "科普工作是公益事业,是科学技术工作的重要组成部分，是科教兴省的一项战略任务。", "科普工作", "公益事业 科学技术工作", "核对公益性质及其组成归属"],
    ["地方职责、权利范围及政策适用事项", "耕地承包方和耕地使用者应当按照国家、省的有关规定和合同约定，科学合理使用耕地,自觉履行耕地保护义务，对他人损害耕地的行为有权予以制止并要求赔偿。", "耕地承包方 耕地使用者", "科学合理使用耕地 自觉履行耕地保护义务", "限按国家和省有关规定及合同约定的义务"],
    ["地方职责、权利范围及政策适用事项", "邮政企业应当在其营业场所公示或者以其他方式公布其服务种类、营业时间、收费项目、资费标准、邮件和汇款的查询以及损失赔偿办法、营业窗口销售的邮政用品用具价格、禁止寄递或者限制寄递物品的规定，以及用户对其服务质量的投诉办法。", "邮政企业", "服务种类 营业时间 收费项目 资费标准 损失赔偿办法", "核对应在营业场所公示或以其他方式公布的项目"],
    ["地方职责、权利范围及政策适用事项", "抗震救灾所需资金和物资，通过国家救助、生产自救、社会捐赠、公民互助、保险理赔和自筹、信贷等多种方式筹集解决。", "资金 物资", "国家救助 生产自救 社会捐赠 公民互助", "限抗震救灾筹集渠道"],
    ["地方职责、权利范围及政策适用事项", "对财政资金支持的科技计划项目，科学技术、发展改革等行政部门根据情况与项目承担单位约定专利目标，将目标实现情况纳入科技项目验收内容。", "科学技术 发展改革", "专利目标", "财政支持的科技计划项目中可根据情况与承担单位约定目标的部门类型"],
    ["地方职责、权利范围及政策适用事项", "船长在保障水上人身财产安全、船舶保安、防治船舶污染水域方面，具有独立决定权，并负有最终责任。", "船长", "保障水上人身财产安全 船舶保安 防治船舶污染水域", "核对有船长时其独立决定权和最终责任的事项范围"],
    ["地方职责、权利范围及政策适用事项", "矿产资源属于国家所有。", "矿产资源", "国家所有", "限矿产资源国家所有的权属类别，不以土地权属作限制"],
    ["地方职责、权利范围及政策适用事项", "坚持把红色资源作为坚定理想信念的生动教材，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，实施革命文物保护利用工程，弘扬伟大建党精神，推动大别山精神、新四军精神、淮海战役精神、渡江精神、小岗精神等研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。", "红色资源", "党史 新中国史 改革开放史", "限作为教材开展教育的明列领域"],
    ["地方职责、权利范围及政策适用事项", "评审委员会由平安建设工作机构、法院、检察院、教育、公安、民政、司法行政、财政、人力资源和社会保障、卫生健康、退役军人事务等部门的专业人员和人大代表、政协委员以及其他方面的人员组成。", "评审委员会", "平安建设工作机构 法院 检察院 教育 公安 民政 司法行政", "列明部分组成单位类别"],
    ["地方职责、权利范围及政策适用事项", "实验区建立国际贸易单一窗口，形成区内跨部门的贸易、运输、加工、仓储等业务的综合管理服务平台，实现部门之间信息互换、监管互认、执法互助。", "国际贸易单一窗口", "贸易 运输 加工 仓储", "限实验区跨部门综合管理服务平台的业务范围"],
    ["地方职责、权利范围及政策适用事项", "继续教育应贯彻国家的教育方针，坚持理论联系实际，学用一致，按需施教，讲求实效的原则。", "继续教育", "理论联系实际 学用一致 按需施教 讲求实效", "核对列明的实施原则"],
    ["地方职责、权利范围及政策适用事项", "代表提出建议、批评和意见，是法律赋予代表参与管理国家事务、经济和文化事业、社会事务的重要权利，是执行代表职务，监督国家机关工作的一种重要形式。", "建议 批评 意见", "国家事务 经济和文化事业 社会事务", "仅核对代表行使参与管理权利的方式和领域"],
    ["地方职责、权利范围及政策适用事项", "代表提出建议、批评和意见以及参加建议、批评和意见办理工作的情况，记入代表履职档案。", "建议 批评 意见", "代表履职档案", "核对代表提出和参加办理情况的记录归处"],
    ["地方职责、权利范围及政策适用事项", "本条例的应用解释权属福建省公安厅。", "应用解释权", "福建省公安厅", "核对本条例明确的应用解释部门"],
    ["地方职责、权利范围及政策适用事项", "农业科技三项费用，用于农业新技术开发、新产品试制、新品种的培育、中间试验、重点科学研究项目及农业科技成果示范推广的补助。", "农业科技三项费用", "农业新技术开发 新产品试制 新品种的培育", "限原文所列财政用途"],
    ["地方职责、权利范围及政策适用事项", "农业发展基金用于农业综合开发、农田水利建设、中低产田改造、滩涂围垦等。", "农业发展基金", "农业综合开发 农田水利建设 中低产田改造 滩涂围垦", "核对基金列明用途"],
    ["地方职责、权利范围及政策适用事项", "农业企业技术改造资金，用于农垦、农牧、林业、水产、水利等农业企业新技术、新工艺的开发、应用和设备的更新、改造。", "农业企业技术改造资金", "农垦 农牧 林业 水产 水利", "核对所列技术改造资金面向的农业企业领域"],
    ["地方职责、权利范围及政策适用事项", "土地登记是依法对国有土地使用权、集体土地所有权、集体土地建设用地使用权和他项权利（以下统称土地权利）进行审查确认、登记造册、颁发证书。", "国有土地使用权 集体土地所有权 集体土地建设用地使用权 他项权利", "审查确认 登记造册 颁发证书", "逐项判定登记范围与步骤，不推断个案发证条件"],
    ["地方职责、权利范围及政策适用事项", "本条例应用解释权属福建省建设委员会。", "应用解释权", "福建省建设委员会", "核对本条例应用解释机关"],
    ["地方职责、权利范围及政策适用事项", "企业职工基本养老保险基金由社会统筹基金和个人账户金组成。", "企业职工基本养老保险基金", "社会统筹基金 个人账户金", "核对基金的两个组成部分"],
    ["地方职责、权利范围及政策适用事项", "企业缴纳的基本养老保险费在企业管理费中列支；", "企业缴纳的基本养老保险费", "企业管理费", "仅译企业缴费列支科目"],
    ["地方职责、权利范围及政策适用事项", "本条例应用解释权属福建省教育委员会。", "应用解释权", "福建省教育委员会", "核对本条例应用解释机关"],
    ["地方职责、权利范围及政策适用事项", "探索建立军人父母、军人配偶父母养老服务保障机制，引导、促进各类养老机构为其提供便捷、优惠的养老服务。", "军人父母 军人配偶父母", "养老服务保障机制", "核对探索建立养老保障所面向的亲属"],
    ["地方职责、权利范围及政策适用事项", "本规定的应用解释权属省监察厅。", "应用解释权", "省监察厅", "只核该规定的应用解释机关"],
    ["地方职责、权利范围及政策适用事项", "街道人大工作委员会的工作经费列入所属行政区的财政预算。", "街道人大工作委员会", "所属行政区的财政预算", "核对工作经费的列支归属"],
    ["地方职责、权利范围及政策适用事项", "本条例所称高质量充分就业，在宏观层面主要包括就业机会充分、就业环境公平、就业结构优化、人岗匹配高效、劳动关系和谐等；", "宏观层面", "就业机会充分 就业环境公平 就业结构优化 人岗匹配高效 劳动关系和谐", "只判定高质量充分就业的宏观维度"],
    ["地方职责、权利范围及政策适用事项", "个体工商户、私营企业从业人员在评先进、劳动模范以及参与国家政治生活等方面享有与国有企业、集体企业职工同等的权利。", "个体工商户 私营企业从业人员", "评先进 劳动模范 参与国家政治生活", "原文两类主体在明列事项享有与国有企业和集体企业职工同等的权利"],
    ["地方职责、权利范围及政策适用事项", "学生人身伤害事故损害赔偿的范围和标准,适用有关法律和国家、本省相关的规定。", "范围 标准", "有关法律 国家 本省", "限学生人身伤害事故损害赔偿的依据，国家与本省指相应规定"],
    ["地方职责、权利范围及政策适用事项", "煤炭资源属于国家所有。", "煤炭资源", "国家所有", "煤炭资源权属类别不受土地权属影响"],
    ["地方职责、权利范围及政策适用事项", "矿山企业在签订矿山工程承包合同时，必须把双方应当承担的安全责任和应当采取的安全措施以及应当达到的安全指标等内容列入合同。", "矿山工程承包合同", "安全责任 安全措施 安全指标", "核对双方签约必须列明的项目"],
    ["地方职责、权利范围及政策适用事项", "民办学校教职工在教师资格认定、职称评定、业务培训、教龄和工龄计算、表彰奖励、科研项目和课题申报、社会活动等方面，享有与公办学校教职工同等的权利。", "民办学校教职工", "教师资格认定 职称评定 业务培训 教龄和工龄计算 表彰奖励 科研项目和课题申报 社会活动", "核对与公办学校教职工权利相同的事项"],
    ["地方职责、权利范围及政策适用事项", "处理因计量器具准确度和计量数据引起的纠纷，以国家计量基准器具或者社会公用计量标准器具检定的数据为准。", "计量器具准确度 计量数据", "国家计量基准器具 社会公用计量标准器具", "限由两类事项引起纠纷时所采检定数据的来源"],
    ["地方职责、权利范围及政策适用事项", "农业技术推广应面向农村，因地制宜，服务于农业生产；应讲求经济效益、社会效益和生态效益。", "农业技术推广", "经济效益 社会效益 生态效益", "核对推广工作所应讲求的三类效益"],
    ["地方职责、权利范围及政策适用事项", "在基本农田保护区内不得实施下列行为：\\(一）建窑、建房、建坟、挖砂、采石、采矿、取土、堆放固体废弃物以及排放、倾倒污染物或者其他破坏基本农田的活动；", "基本农田保护区", "建窑 建房 建坟 挖砂 采石 采矿 取土 堆放固体废弃物", "仅核判断第一项列出的部分禁止行为"],
    ["地方职责、权利范围及政策适用事项", "对生活无着的流散残疾人，由社会救助管理部门给予照料服务、急病救治、身份查询、协助返回、寻亲安置等救助。", "生活无着的流散残疾人", "照料服务 急病救治 身份查询 协助返回 寻亲安置", "限社会救助管理部门对特定对象应给予的救助"],
    ["地方职责、权利范围及政策适用事项", "归侨、侨眷权益保护工作应当遵循一视同仁、不得歧视和根据特点、适当照顾的原则。", "归侨 侨眷", "一视同仁 不得歧视 根据特点 适当照顾", "核对权益保护工作应当遵循的明示原则"],
    ["地方职责、权利范围及政策适用事项", "数字经济发展遵循创新引领、融合发展，应用牵引、数据驱动，公平竞争、产业集聚，普惠共享、安全有序的原则。", "数字经济发展", "创新引领 融合发展 应用牵引 数据驱动 公平竞争 产业集聚 普惠共享 安全有序", "核对原文并列的发展原则"],
    ["地方职责、权利范围及政策适用事项", "社区矫正机构、受委托的司法所可以根据社区矫正对象的年龄、健康状况、劳动能力和个人特长等实际情况，按照符合社会公共利益的原则，组织社区矫正对象参加义务劳动、社区服务、环境保护、扶危济困等公益活动，培养其社会责任感，促使其积极回馈社会，帮助其修复社会关系。", "社区矫正机构 受委托的司法所", "年龄 健康状况 劳动能力 个人特长", "核对依法组织公益活动时可考虑的事实要素"],
    ["地方职责、权利范围及政策适用事项", "本条例所称河道管理范围，有堤防的河段为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防以及护堤地；", "有堤防的河段", "水域 沙洲 滩地 行洪区", "限两岸堤防之间的列举范围，滩地包括可耕地"],
    ["地方职责、权利范围及政策适用事项", "中原农谷应当以市场和商业化成果为导向，以种子、种苗、种畜（禽）为重点，构建商业育种体系，培育优质高产、资源高效、环境友好、营养强化的突破性新品种。", "中原农谷", "种子 种苗 种畜（禽）", "仅核对明列的产业发展重点"],
    ["地方职责、权利范围及政策适用事项", "根据省高级人民法院院长或者主任会议提出的撤职案，决定撤销省高级人民法院副院长、审判委员会委员、庭长、副庭长、审判员的职务。", "省高级人民法院院长 主任会议", "副院长 审判委员会委员 庭长 副庭长 审判员", "限就省高级人民法院职务提出撤职案的主体及职务，不处理其他法院"],
    ["地方职责、权利范围及政策适用事项", "供电企业和用电人根据用电需求、电网发展专项规划和供电网络布局，协商确定电源接入点。", "供电企业 用电人", "用电需求 电网发展专项规划 供电网络布局", "核对双方协商确定电源接入点的依据"],
    # 条文补录39001 起
    ["地方服务对象、资金分配和明列政策事项", "历史文化名城保护规划应当包括：保护的总体目标、保护内容、保护范围、保护标准、保护规划的实施保障措施等。", "历史文化名城保护规划", "保护的总体目标 保护内容 保护范围 保护标准 保护规划的实施保障措施", "核对强制列入的部分内容"],
    ["地方服务对象、资金分配和明列政策事项", "台湾同胞投资者所得的利润、股息、红利、清算后的资金和其他合法所得，可依法汇回台湾或者汇往境外。", "台湾同胞投资者", "利润 股息 红利 清算后的资金", "核对可依法汇回台湾或者汇往境外的所得类型"],
    ["地方服务对象、资金分配和明列政策事项", "广播电视网是传送广播电视信号到用户的网络，包括广播电视发射台、转播台、差转台、广播电视卫星、卫星上行站、卫星收转站、微波台、监测台（站）及有线广播电视传输覆盖网络等。", "广播电视网", "广播电视发射台 转播台 差转台", "限传送信号到用户的网络，核对明列设施类型"],
    ["地方服务对象、资金分配和明列政策事项", "财政专项扶贫资金主要用于产业扶贫、扶贫贷款贴息、扶贫贷款风险补偿、扶贫产业政策性保险补助、扶贫对象基本生产生活条件改善、贫困人口技能培训等项目。", "财政专项扶贫资金", "产业扶贫 扶贫贷款贴息 扶贫贷款风险补偿", "限原文列举的主要用途"],
    ["地方服务对象、资金分配和明列政策事项", "鼓励和组织志愿者参与气象灾害应急救援，帮助群众做好防灾避灾工作。", "志愿者", "气象灾害应急救援 防灾避灾", "限鼓励参与救援和帮助群众的活动类型"],
    ["地方服务对象、资金分配和明列政策事项", "测绘事业坚持中国共产党领导，遵循规划引领、统筹推进，应用导向、数据赋能，创新驱动、服务发展，强化监管、注重安全的原则。", "测绘事业", "规划引领 统筹推进 应用导向 数据赋能", "核对测绘事业的部分原则"],
    ["地方服务对象、资金分配和明列政策事项", "物业服务事项可以包括以下内容：物业共用部位的日常维护和管理；物业共用设施、设备及其运行、使用的日常维护和管理；环境卫生、美化绿化管理服务；物业管理区域公共秩序维护；车辆停放及场地管理；", "物业服务事项", "日常维护和管理 环境卫生 美化绿化 公共秩序维护 车辆停放", "核对可纳入服务的项目，维护仅限共用部位或共用设施设备"],
    ["地方服务对象、资金分配和明列政策事项", "着力构建以人民调解为基础，人民调解、行政调解、行业性专业性调解、司法调解优势互补、衔接联动的工作体系。", "人民调解 行政调解 行业性专业性调解 司法调解", "人民调解为基础", "核对以人民调解为基础的调解体系中的列举方式"],
    ["地方服务对象、资金分配和明列政策事项", "职业培训应当在强化劳动者职业技能训练的同时，加强劳动者的社会公德、职业道德和法律意识培养，提高职业素养，弘扬和传承工匠精神。", "职业培训", "社会公德 职业道德 法律意识", "限在职业技能训练同时应加强的培养内容"],
    ["地方服务对象、资金分配和明列政策事项", "实验区应当依托电子口岸平台，建设国际贸易\"单一窗口\"服务体系，实现部门之间信息互换、监管互认、执法互助。", "实验区", "信息互换 监管互认 执法互助", "限依托电子口岸平台建设的单一窗口服务体系"],
    ["地方服务对象、资金分配和明列政策事项", "依托自贸试验区发展长江航运业务，培育航运保险、海事仲裁、船舶检测认证、船舶经纪等高端航运服务业态。", "长江航运业务", "航运保险 海事仲裁 船舶检测认证 船舶经纪", "核对依托自贸试验区培育的航运服务业态"],
    ["地方服务对象、资金分配和明列政策事项", "捐献人的捐献意愿、捐献行为和人格尊严受社会尊重和法律保护。", "捐献人", "捐献意愿 捐献行为 人格尊严", "核对应受尊重和法律保护的事项"],
    ["地方服务对象、资金分配和明列政策事项", "代表团团长召集并主持本团全体会议，组织本团审议会议议案和有关报告，反映本团对议案和有关报告的审议意见，主持在本团会议上的询问、质询，传达、贯彻主席团会议的决定和有关事项，处理本团的其他工作事项。", "代表团团长", "召集 主持", "限本团全体会议的召集和主持职责"],
    ["地方服务对象、资金分配和明列政策事项", "农村土地承包经营应当明晰所有权、稳定承包权、放活经营权，依照公平、公正、公开及有利于规模经营、发挥土地效益原则，稳步推进土地承包经营体制创新，促进工业化、城镇化和农业现代化。", "农村土地承包经营", "公平 公正 公开", "核对明列原则"],
    ["地方服务对象、资金分配和明列政策事项", "财政扶贫资金主要依据贫困地区自然条件、基础设施状况、贫困村和贫困人口数量、地方财政收入、农民人均收入、资金使用效益等因素进行分配。", "财政扶贫资金", "贫困地区自然条件 基础设施状况 贫困村和贫困人口数量 地方财政收入 农民人均收入 资金使用效益", "核对主要分配依据，不确定各因素权重"],
    ["地方服务对象、资金分配和明列政策事项", "编制城乡规划应当包含\"绿线、紫线、蓝线、黄线\"等规划，并建立相应管理制度。", "城乡规划", "绿线 紫线 蓝线 黄线", "核对应包含的规划类别"],
    ["地方服务对象、资金分配和明列政策事项", "少数民族语言文字的使用依据宪法、民族区域自治法及其他法律的有关规定。", "少数民族语言文字", "宪法 民族区域自治法", "核对使用所依据的法律，其他法律未排除"],
    ["地方服务对象、资金分配和明列政策事项", "房地产开发用地，可依法通过土地使用权出让或划拨取得。", "房地产开发用地", "出让 划拨", "核对依法取得土地使用权的方式"],
    ["地方服务对象、资金分配和明列政策事项", "妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益和处分的权利，不受双方收入状况等情形的影响。", "夫妻共同财产", "占有 使用 收益 处分", "核对妇女与配偶享有平等权利的权能，收入不作为条件"],
    ["地方服务对象、资金分配和明列政策事项", "宾馆饭店适用一般工业企业相同的用水、用电、用气价格标准。", "宾馆饭店", "用水 用电 用气", "与一般工业企业价格标准一致的明列事项"],
    ["地方服务对象、资金分配和明列政策事项", "消费者依法享有人身财产安全权、知情权、自主选择权、公平交易权、获得赔偿权、获得消费和相关知识权、受尊重权、个人信息受保护权、监督权，以及依法成立维护自身合法权益的社会组织的权利。", "消费者", "知情权 自主选择权 公平交易权 获得赔偿权 个人信息受保护权 监督权", "仅核对消费者依法享有的部分权利"],
    ["地方服务对象、资金分配和明列政策事项", "科协引导和支持科技工作者深入农村，通过开展技术咨询、技术诊断、科技培训以及指导农村专业技术协会等，普及推广农业科技知识、先进技术和优良品种，推动建立现代农业科普示范基地，发挥科技示范带动作用，促进农业和农村经济发展。", "科技工作者", "技术咨询 技术诊断 科技培训", "科协引导支持深入农村的活动类型"],
    ["地方服务对象、资金分配和明列政策事项", "自贸试验区以制度创新为核心，以可复制可推广为基本要求，主动服务国家开放战略，打造先进制造业集群、联通长江经济带和粤港澳大湾区的国际投资贸易走廊、中非经贸深度合作先行区和内陆地区改革开放新高地，努力建成贸易投资便利、产业布局优化、金融服务完善、监管安全高效、辐射带动作用突出的高标准高质量自由贸易园区。", "自贸试验区", "贸易投资便利 产业布局优化 金融服务完善 监管安全高效 辐射带动作用突出", "只核对园区发展目标"],
    ["地方服务对象、资金分配和明列政策事项", "片区所在市人民政府承担自贸试验区片区建设发展主体责任，加强政策、资金、组织、人才等保障，推进自贸试验区改革创新。", "片区所在市人民政府", "政策 资金 组织 人才", "片区建设发展主体责任中的保障事项"],
    ["地方服务对象、资金分配和明列政策事项", "加强与长江经济带协同发展，积极对接粤港澳大湾区建设，参与内地与香港、澳门建立更紧密经贸关系的安排合作，实现市场一体、标准互认、政策协调、规则对接，打造国际投资贸易走廊。", "香港 澳门", "更紧密经贸关系", "限内地与港澳的经贸合作领域"],
    ["地方服务对象、资金分配和明列政策事项", "拖拉机、联合收割机以及其他以动力装置驱动或者牵引上道路行驶的农业机械实行牌证管理，其他涉及人身安全的农业机械实行登记管理。", "拖拉机 联合收割机", "牌证", "限上道路行驶的明列农机所涉管理要求"],
    ["地方服务对象、资金分配和明列政策事项", "公安派出所按照国务院公安部门的规定，开展消防宣传教育和日常消防监督检查。", "公安派出所", "消防宣传教育 日常消防监督检查", "按照原文所引规定开展的职责任务类型"],
    ["地方服务对象、资金分配和明列政策事项", "保修阶段可以委托监理单位参与的主要内容：1.工程质量状况检查；", "保修阶段", "工程质量状况检查", "限可委托监理单位参与的第一项"],
    ["地方服务对象、资金分配和明列政策事项", "科协在青少年学生中开展学科竞赛、科技夏令营等课外科技活动，提高青少年学生的思维能力、实践能力和创造能力。", "青少年学生", "学科竞赛 科技夏令营", "科协组织开展的课外科技活动"],
    ["地方服务对象、资金分配和明列政策事项", "以代销或联营等形式销售产品者，承担与本条例规定的销售者同样的产品质量责任和义务。", "代销 联营", "产品质量责任 义务", "两种销售形式承担与本条例销售者同样的责任和义务"],
    ["地方服务对象、资金分配和明列政策事项", "保税区主要发展进出口贸易、转口贸易、加工贸易、仓储物流、高科技和技术先进工业，相应发展货物运输、商品展示和销售以及金融等业务。", "保税区", "进出口贸易 转口贸易 加工贸易 仓储物流", "限保税区主要发展业务"],
    ["地方服务对象、资金分配和明列政策事项", "制造业高质量发展综合考核纳入各地区、各有关部门年度绩效考核。", "各地区 各有关部门", "年度绩效考核", "制造业高质量发展综合考核应纳入的考核体系"],
    ["地方服务对象、资金分配和明列政策事项", "公司的住所是其主要办事机构所在地。", "公司", "主要办事机构所在地", "限确定公司住所的法定依据，不含其他组织"],
    ["地方服务对象、资金分配和明列政策事项", "常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；", "第一次审议", "提案人的说明", "常委会审议地方性法规案在全体会议上的听取事项"],
    ["地方服务对象、资金分配和明列政策事项", "列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释草案说明，由分组会议对法规解释草案进行审议。", "地方性法规解释案", "常务委员会法制工作机构", "限已列入会议议程的解释案，核对承担说明职责的机构"],
    ["地方服务对象、资金分配和明列政策事项", "地方各级总工会的离休、退休人员的待遇标准和资金来源，与国家机关工作人员同等对待。", "离休 退休", "待遇标准 资金来源", "核对地方各级总工会所列人员与国家机关工作人员同等对待的项目"],
    ["地方服务对象、资金分配和明列政策事项", "数字经济发展以数字产业化和产业数字化为核心。", "数字经济发展", "数字产业化 产业数字化", "限明列的两个核心方向"],
    ["地方服务对象、资金分配和明列政策事项", "违反公共场所控制吸烟规定的法律责任，由地级以上市结合本地实际作出具体规定。", "公共场所控制吸烟", "地级以上市", "仅核对结合本地实际规定违法责任的层级"],
    ["地方服务对象、资金分配和明列政策事项", "公共信用信息平台统一归口发布政策、公开信息、提供公共信用服务、支撑公共信用信息应用等。", "公共信用信息平台", "发布政策 公开信息 提供公共信用服务", "明列统一归口事项"],
    ["地方服务对象、资金分配和明列政策事项", "企业的公益金，用于本企业职工的集体福利。", "企业的公益金", "本企业职工的集体福利", "限定受益范围和用途"],
    ["地方服务对象、资金分配和明列政策事项", "对行政执法的合法性监督，包括执法主体、执法权限、执法程序的合法性，执法决定的合法性和适当性，执法主体不履行或者不正确履行法定职责的情况。", "合法性监督", "执法主体 执法权限 执法程序", "逐项核对行政执法合法性监督对象"],
    ["地方服务对象、资金分配和明列政策事项", "对纠错问责机制落实情况的监督，包括改正错误、查找原因、责令公开道歉、停职检查、引咎辞职、责令辞职、罢免等问责方式和程序的落实情况。", "纠错问责机制", "改正错误 查找原因 责令公开道歉 停职检查", "限监督内容，未推断个案应适用哪一措施"],
    ["地方服务对象、资金分配和明列政策事项", "对行政执法主体的评议考核主要包括主体资格、执法行为、执法程序和执法决定的合法性，以及规范性文件的制定发布、行政执法案卷的制作、行政复议和行政诉讼的结果等情况。", "行政执法主体", "主体资格 执法行为 执法程序", "核对评议考核列举项目"],
    ["地方服务对象、资金分配和明列政策事项", "对行政执法人员的评议考核主要包括执法资格，履行岗位职责，实施行政处罚、行政许可和行政强制等情况以及行政执法主体确定的其他需要评议考核的内容。", "行政执法人员", "执法资格 履行岗位职责", "核对人员评议考核的独立项目"],
    ["地方服务对象、资金分配和明列政策事项", "开发区遵循\"平等互利、共同发展\"的原则，外引内联，引进先进技术及先进管理经验，发展外向型经济，重点兴办资金、技术密集型产业，加快发展新兴产业和第三产业，把开发区建设成为粤西地区高新技术产业基地。", "开发区", "平等互利 共同发展", "核对开发区应当遵循的原则"],
    ["地方服务对象、资金分配和明列政策事项", "自治区从政策、项目、资金等方面支持北海银滩的生态环境保护。", "北海银滩", "政策 项目 资金", "限自治区对生态环境保护的支持类型"],
    ["地方服务对象、资金分配和明列政策事项", "农村老年人不承担公益事业的筹资、筹劳任务以及各种社会集资。", "农村老年人", "筹资 筹劳 社会集资", "前两项限公益事业，判定不承担的任务"],
    ["地方服务对象、资金分配和明列政策事项", "自治区在政策、项目、资金、技术等方面支持骑楼街区的保护和建设。", "骑楼街区", "政策 项目 资金 技术", "核对自治区支持保护和建设的事项"],
    ["地方服务对象、资金分配和明列政策事项", "使用排筏、橡皮船或者摩托艇等从事载客活动的，其管理办法由设区的市制定。", "排筏 橡皮船 摩托艇", "设区的市", "限从事载客活动的管理办法制定权限"],
    ["地方服务对象、资金分配和明列政策事项", "支持科技型中小企业和高新技术企业创新发展，加强对\"瞪羚\"\"独角兽\"等企业的政策和资金支持，引育核心技术能力突出、集成创新能力强的创新型领军企业。", "科技型中小企业 高新技术企业", "创新发展", "核对支持对象和政策方向"],
    ["地方服务对象、资金分配和明列政策事项", "邮政普遍服务以外的邮件、快件的损失赔偿适用有关民事法律的规定。", "邮件 快件", "民事法律", "限邮政普遍服务以外的损失赔偿所适用依据"],
    ["地方服务对象、资金分配和明列政策事项", "基于非物质文化遗产所产生的著作权、商标权等知识产权，依法予以保护。", "非物质文化遗产", "著作权 商标权", "核对以该遗产为基础产生的并受法律保护的权利类型"],
    ["地方服务对象、资金分配和明列政策事项", "办理举报案件适用回避制度。", "办理举报案件", "回避制度", "仅核对适用制度，不预设具体当事人必须回避"],
    ["地方服务对象、资金分配和明列政策事项", "乡镇一级政府采购纳入上一级政府采购进行管理。", "乡镇一级政府采购", "上一级政府采购", "核对纳入管理的层级"],
    ["地方服务对象、资金分配和明列政策事项", "国家规定或者经营者承诺实行包退、包换、包修(以下简称\"三包\")的商品，经营者在出售时应当开箱检验，正确调试，介绍使用维护事项、\"三包\"方式及修理单位，提供有效发票和\"三包\"凭证。", "包退 包换 包修", "有效发票 凭证", "限国家规定或经营者承诺的三包商品，核对出售时交付的票据和三包凭证"],
    ["地方服务对象、资金分配和明列政策事项", "省、市、县、自治县建立科协。", "省 市 县 自治县", "科协", "核对建立科协的各级行政区域"],
    ["地方服务对象、资金分配和明列政策事项", "自贸试验区加强与香港特别行政区、澳门特别行政区在经贸、文化、科技、金融、医疗、物流等领域合作，与台湾地区开展先进制造业和现代服务业的合作，加强人文交流。", "香港特别行政区 澳门特别行政区", "经贸 文化 科技 金融 医疗 物流", "核对与自贸试验区合作的领域，不混入另列的对台合作事项"],
    # 条文补录39201 起
    ["地方制度涉及的职责范围与受益对象", "自贸试验区与丝绸之路经济带和二十一世纪海上丝绸之路沿线国家共建多元化经贸合作平台，开展海关、认证认可、标准计量、运输安全、环境保护等方面的合作。", "自贸试验区", "海关 认证认可 标准计量 运输安全 环境保护", "仅判定与原文沿线国家共建经贸平台时的合作范围"],
    ["地方制度涉及的职责范围与受益对象", "县、乡（镇）、村农业技术推广工作的专业技术人员的业务水平和工作实绩纳入职称评价体系。", "县 乡（镇） 村", "业务水平 工作实绩", "限各级农业技术推广专业人员纳入职称评价的指标"],
    ["地方制度涉及的职责范围与受益对象", "妇女在政治权利、文化教育权益、劳动和社会保障权益、人身权利、婚姻家庭财产权益等方面，与男子一律平等。", "妇女", "政治权利 文化教育权益 劳动和社会保障权益 人身权利 婚姻家庭财产权益", "限与男子平等的各项权益"],
    ["地方制度涉及的职责范围与受益对象", "社会力量所办学校教师工资待遇，由举办者予以保障。", "教师工资待遇", "举办者", "限社会力量所办学校的保障主体"],
    ["地方制度涉及的职责范围与受益对象", "县、乡两级人民政府为农村中小学教师解决住房提供方便。", "县 乡", "农村中小学教师", "限两级人民政府为解决住房提供方便的对象"],
    ["地方制度涉及的职责范围与受益对象", "农村扶贫开发资金用于培育和壮大特色优势产业，改善农村贫困地区基本生产生活条件，提高农村扶贫对象就业和生产能力，帮助农村扶贫对象缓解生产性资金短缺困难以及项目规划和项目管理等方面。", "农村扶贫开发资金", "培育和壮大特色优势产业 改善农村贫困地区基本生产生活条件", "核对明列的资金用途"],
    ["地方制度涉及的职责范围与受益对象", "移民安置规划大纲应当包括：工程建设征地范围，实物调查结果，移民安置任务、去向、标准和农村移民生产安置方式，移民生活水平评价和搬迁后生活水平预测，移民后期扶持政策，淹没线以上受影响范围确定原则，移民安置规划编制原则和先移民后建设安排等内容。", "移民安置规划大纲", "工程建设征地范围 实物调查结果 移民安置任务", "仅译应包含的部分事项"],
    ["地方制度涉及的职责范围与受益对象", "人大街道工委的工作经费，纳入市辖区、不设区的市的预算予以保障。", "人大街道工委", "市辖区 不设区的市", "工作经费纳入对应行政区划的预算"],
    ["地方制度涉及的职责范围与受益对象", "省广播电视传输覆盖网，由传输广播电视信号的发射台、转播台（含差转台、收转台，下同）、卫星上行站、卫星收转站、微波站、监测台（站）及有线广播电视传输网络等构成。", "省广播电视传输覆盖网", "发射台 转播台 差转台 收转台", "限传输广播电视信号的台站类别"],
    ["地方制度涉及的职责范围与受益对象", "督学受教育督导机构指派实施教育督导，参加教育督导机构组织的评估监测，完成教育督导机构指派的其他工作。", "督学", "实施教育督导 参加教育督导机构组织的评估监测", "仅核对受指派的督导工作和原文明列的评估监测任务"],
    ["地方制度涉及的职责范围与受益对象", "根据自然保护区的典型意义、科学上的重大影响和特殊研究价值，分为国家级、省级、市（地、州）级和县（市）级自然保护区。", "自然保护区", "国家级 省级 市（地 州）级 县（市）级", "核对法定分级类别，具体级别由外部认定"],
    ["地方制度涉及的职责范围与受益对象", "监督重大行政执法决定法制审核制度落实情况，主要包括明确法制审核主体、范围、内容、程序、责任等情况，对执法主体、执法权限、执法程序、事实认定、法律适用、执法文书等进行法制审核的情况。", "重大行政执法决定", "法制审核主体 范围 内容 程序 责任", "限监督法制审核制度时需明确的事项"],
    ["地方制度涉及的职责范围与受益对象", "地震应急救援工作遵从指挥机构统一领导、综合协调、分级负责、属地为主的原则。", "地震应急救援工作", "统一领导 综合协调 分级负责 属地为主", "核对指挥机构统一领导等原文原则"],
    ["地方制度涉及的职责范围与受益对象", "乡、民族乡、镇人民代表大会专职办事人员（代表联络人员）协助主席、副主席开展工作。", "专职办事人员", "主席 副主席", "仅限乡、民族乡、镇人大代表联络人员协助工作的对象"],
    ["地方制度涉及的职责范围与受益对象", "代表建议的办理工作纳入各承办单位的年度目标考核内容。", "代表建议的办理工作", "年度目标考核", "限各承办单位应当纳入的考核内容"],
    ["地方制度涉及的职责范围与受益对象", "科研基建费用于科技发展的设施建设和科研单位的基本建设。", "科研基建费", "科技发展的设施建设 科研单位的基本建设", "核对适用的两类用途"],
    ["地方制度涉及的职责范围与受益对象", "发展中医药高等教育，重点支持中医药本科院校、学科专业和中医药临床教学基地建设，支持有条件的中医药院校优化人才培养模式。", "中医药高等教育", "中医药本科院校 学科专业 中医药临床教学基地", "限重点支持的建设项目，不处理后段课程设置"],
    ["地方制度涉及的职责范围与受益对象", "企业工会通过职工代表大会和其他形式，组织职工参与企业的民主决策、民主管理和民主监督。", "企业工会", "民主决策 民主管理 民主监督", "限企业工会组织职工参与的事项"],
    ["地方制度涉及的职责范围与受益对象", "企业工会通过职工代表大会、厂务公开等形式对企业职工教育培训经费的提取和使用进行监督，协助企业对职工进行教育培训。", "职工代表大会 厂务公开", "提取 使用", "核对工会监督企业职工教育培训经费的形式与所涉环节"],
    ["地方制度涉及的职责范围与受益对象", "警务辅助人员招聘按照发布公告、自愿报名、资格审查、笔试、面试、体能测评、体检、考察、公示等程序实施，并接受社会监督。", "警务辅助人员招聘", "发布公告 自愿报名 资格审查 笔试 面试 体能测评 体检", "限原文明列的部分招聘程序，不对其他程序作排除"],
    ["地方制度涉及的职责范围与受益对象", "县级以上负责新闻出版工作的行政部门的稽查机构，负责本辖区出版物市场的稽查工作。", "稽查机构", "出版物市场", "仅限县级以上负责新闻出版工作的行政部门下属机构在本辖区的稽查职责"],
    ["地方制度涉及的职责范围与受益对象", "各民族都有使用和发展本民族语言文字的自由。", "各民族", "使用 发展", "核对本民族语言文字方面的自由"],
    ["地方制度涉及的职责范围与受益对象", "在编制部门核定的编制内聘请的顶编代课教师的工资待遇，由县统筹解决。", "顶编代课教师", "县", "限在核定编制内聘请时统筹解决工资待遇的层级"],
    ["地方制度涉及的职责范围与受益对象", "农村集体经济组织林地使用权的流转收益归该组织所有，并主要用于发展集体林业生产、乡村公益事业和集体经济组织成员的利益分配。", "林地使用权的流转收益", "发展集体林业生产 乡村公益事业 集体经济组织成员的利益分配", "核对农村集体经济组织所得的主要用途"],
    ["地方制度涉及的职责范围与受益对象", "行业协会按照国民经济行业分类标准成立，或者按照产品类型、经营方式、经营环节及服务类型成立。", "行业协会", "国民经济行业分类标准 产品类型 经营方式 经营环节 服务类型", "核对成立行业协会时的列明分类依据"],
    ["地方制度涉及的职责范围与受益对象", "就业专项资金用于职业介绍、职业培训、职业技能鉴定、公益性岗位、特定就业政策和社会保险等的补贴，小额贷款担保基金和微利项目的小额担保贷款贴息，以及扶持公共就业服务等。", "就业专项资金", "职业介绍 职业培训 职业技能鉴定 公益性岗位 特定就业政策 社会保险", "核对就业专项资金所涉补贴事项"],
    ["地方制度涉及的职责范围与受益对象", "志愿者组织和志愿服务活动的主要经费来源有政府财政支持，依法获得的社会捐赠、资助和其他合法来源。", "志愿者组织 志愿服务活动", "政府财政支持 社会捐赠 资助", "核对主要经费来源，社会捐赠和资助须依法获得"],
    ["地方制度涉及的职责范围与受益对象", "见义勇为人员所获奖金，依法免予征收个人所得税。", "见义勇为人员所获奖金", "个人所得税", "限该类奖金依法免征的税种"],
    ["地方制度涉及的职责范围与受益对象", "延安革命遗址保护工作应当坚持\"保护为主、抢救第一\"的方针，贯彻\"有效保护、合理利用、加强管理\"的原则，正确处理延安革命遗址保护与城市建设的关系。", "延安革命遗址保护工作", "保护为主 抢救第一", "核对保护工作所适用的方针"],
    ["地方制度涉及的职责范围与受益对象", "常务委员会会议运用现代信息技术，采用网络视频等方式为常务委员会组成人员和列席人员履职提供便利和服务。", "常务委员会组成人员 列席人员", "网络视频", "限为履职提供便利的会议方式"],
    ["地方制度涉及的职责范围与受益对象", "除本章规定外，区域性行业性工资集体协商其他程序，依照本条例其他条款执行。", "区域性 行业性", "本条例其他条款", "限本章规定外的工资集体协商其他程序的适用依据"],
    ["地方制度涉及的职责范围与受益对象", "企业缴纳的基本养老保险费在税前列支；", "企业缴纳的基本养老保险费", "税前列支", "仅核企业基本养老保险费用的列支阶段"],
    ["地方制度涉及的职责范围与受益对象", "职业教育经费通过财政拨款、举办者自筹、受教育者缴费、社会捐助等多种渠道筹集。", "职业教育经费", "财政拨款 举办者自筹 受教育者缴费 社会捐助", "核对明示筹集渠道"],
    ["地方制度涉及的职责范围与受益对象", "禁止伪造、变造、买卖、转让、租借特许猎捕证、狩猎证、人工繁育许可证及专用标识，出售、购买、利用本办法规定保护的野生动物及其制品的批准文件，或者允许进出口证明书、进出口等批准文件。", "伪造 变造 买卖 转让 租借", "特许猎捕证 狩猎证 人工繁育许可证 专用标识", "限第一组证件标识相关禁令"],
    ["地方制度涉及的职责范围与受益对象", "省、设区的市、县（区、市）可以设立\"见义勇为奖励专项资金\"，用于奖励同违法犯罪行为作斗争的公民。", "省 设区的市 县（区 市）", "见义勇为奖励专项资金", "核对可以设立专项资金的行政层级"],
    ["地方制度涉及的职责范围与受益对象", "科普工作的对象是全体公民，重点是青少年、农民和各级领导干部。", "科普工作", "青少年 农民 各级领导干部", "只核对重点对象，服务范围仍为全体公民"],
    ["地方制度涉及的职责范围与受益对象", "从事科技成果转化和先进适用技术推广工作的科技人员，在专业技术职务评聘、工作条件、生活待遇等方面与科学研究和教学人员同等对待。", "科技人员", "专业技术职务评聘 工作条件 生活待遇", "限从事科技成果转化和先进适用技术推广工作的人员与科研教学人员同等对待的事项"],
    ["地方制度涉及的职责范围与受益对象", "立法规划分为规划储备项目、调研论证项目和法规起草项目，三类项目滚动推进，每年依次递补、调整，并与年度立法计划相衔接。", "立法规划", "规划储备项目 调研论证项目 法规起草项目", "只核项目类别，不处理滚动调整"],
    ["地方制度涉及的职责范围与受益对象", "建设工程合同价款的有关事项由发包人与承包人双方约定，一般包括合同价款约定方式，预付工程款、工程进度款、施工过程结算价款、工程竣工价款的支付和结算方式，以及合同价款的调整情形等。", "发包人 承包人", "合同价款约定方式 合同价款的调整情形", "限一般由双方共同约定的有关事项，非单方决定"],
    ["地方制度涉及的职责范围与受益对象", "根据案件涉及的内容，执法机构可邀请有关部门、相关专家和监督部门参与案件审理工作。", "案件审理工作", "有关部门 相关专家 监督部门", "根据案件内容核对执法机构可邀请的参与方"],
    ["地方制度涉及的职责范围与受益对象", "除举办体育赛事和商业性活动外，残疾人凭残疾人证可免费进入体育馆(场)、图书馆、博物馆、公园、动物园、植物园、美术馆、风景区等公共场所。", "残疾人证", "体育馆(场) 图书馆 博物馆 公园 动物园 植物园 美术馆 风景区", "残疾人持证且排除体育赛事和商业性活动时可免费进入的公共场所，陪护另定"],
    ["地方制度涉及的职责范围与受益对象", "本省坚持把红色资源作为坚定理想信念的生动教材，开展党史、新中国史、改革开放史和社会主义发展史宣传教育，实施革命文物保护利用工程，弘扬伟大建党精神，推动长征精神、铁人精神、\"两弹一星\"精神、载人航天精神等党的宝贵革命精神的研究阐释，发挥红色资源固本培元、凝心聚力、铸魂育人、推动发展的作用。", "红色资源", "党史 新中国史 改革开放史", "限原文列举的教材用途"],
    ["地方制度涉及的职责范围与受益对象", "职工代表按选举单位组成代表团（组），并推选职工代表大会代表团（组）长。", "职工代表", "选举单位", "核对组成代表团或组采用的划分依据"],
    ["地方制度涉及的职责范围与受益对象", "常务委员会会议第一次审议地方性法规案，听取提案人的说明。", "第一次审议", "提案人的说明", "限常务委员会会议听取地方性法规案说明"],
    ["地方制度涉及的职责范围与受益对象", "对符合规定标准的住房困难的最低生活保障对象、分散供养特困人员、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象，通过配租公共租赁住房、发放住房租赁补贴、农村危房改造等方式，给予住房救助。", "最低生活保障对象 分散供养特困人员 最低生活保障边缘家庭 刚性支出困难家庭 防止返贫监测对象", "配租公共租赁住房 发放住房租赁补贴 农村危房改造", "核对符合规定住房困难标准的对象及救助形式，具体采用何种措施另核"],
    ["地方制度涉及的职责范围与受益对象", "宁夏商检机构根据出口商品生产企业的申请，在企业中推行ISO9000系列标准，对其质量体系进行评审、认证工作。", "出口商品生产企业", "评审 认证", "限本地商检机构根据申请对企业质量体系开展的工作"],
    ["地方制度涉及的职责范围与受益对象", "展销会的举办者、柜台的出租者对销售的产品质量承担连带责任。", "展销会的举办者 柜台的出租者", "连带责任", "限销售的产品质量所承担的责任类型"],
    ["地方制度涉及的职责范围与受益对象", "地区人大工作委员会的办公设施以及经费、交通工具等，由地区行政公署统筹解决，列入本地区的年度计划和财政预算。", "办公设施 经费 交通工具", "地区行政公署", "限地区人大工作委员会所需资源的统筹解决主体"],
    ["地方制度涉及的职责范围与受益对象", "县（市、区）公共图书馆实行总分馆制，负责对所属分馆的业务指导和资源调配，承担所属分馆或者基层服务点的文献资源统一采购、编目、配送、通借通还和人员培训。", "所属分馆 基层服务点", "统一采购 编目 配送 通借通还 人员培训", "限县级公共图书馆承担的文献资源和人员工作"],
    ["地方制度涉及的职责范围与受益对象", "人身安全保护令案件由申请人或者被申请人居住地、家庭暴力发生地的基层人民法院管辖。", "申请人 被申请人", "基层人民法院", "限双方居住地的法院管辖，家庭暴力发生地是另一独立依据"],
    ["地方制度涉及的职责范围与受益对象", "勘查投入按照单个探矿权进行核算，根据地质勘查合同、原始勘查资料、实际工作量、勘查费用收付款凭证等确定。", "单个探矿权", "地质勘查合同 原始勘查资料 实际工作量 勘查费用收付款凭证", "核对投入核算单位和确定投入的依据"],
    ["地方制度涉及的职责范围与受益对象", "对自然灾害、事故灾难、公共卫生事件、社会安全事件、涉外突发事件等导致的失信行为以及非主观故意、轻微偶发失信行为应当宽容审慎进行认定、记录和惩戒。", "自然灾害 事故灾难 公共卫生事件 社会安全事件 涉外突发事件", "认定 记录 惩戒", "限该事件导致的失信行为应当宽容审慎处理的环节"],
    ["地方制度涉及的职责范围与受益对象", "企业工会主席、副主席、组织员、委员、女工委员会主任、委员按民主选举的方式产生。", "企业工会主席 副主席 组织员 委员 女工委员会主任", "民主选举", "核对企业工会领导和委员的产生方式"],
]
REGIONAL_COOP_KINDS={row[0] for row in REGIONAL_COOP_ITEMS}
KINDS.update(REGIONAL_COOP_KINDS)
REGIONAL_COOP_INTRO='''import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

'''
def regional_coop_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,quote,subjects,items,link in REGIONAL_COOP_ITEMS:
        if not src.startswith(quote) or src.count(quote)!=1:continue
        first=subjects.split()
        second=items.split()
        if not all(x in quote for x in first+second):raise ValueError(quote)
        return [label,quote,[len(first),len(second)]]
def regional_coop_render(tag,kind,quote):
    ((_,_,subjects,items,link),)=[x for x in REGIONAL_COOP_ITEMS if x[0]==kind and x[1]==quote]
    first=subjects.split();second=items.split()
    def lit(s):return '"'+s.replace('"','\\"')+'"'
    def ls(xs):return '['+', '.join(map(lit,xs))+']'
    f='listedPair_'+tag
    return f'''-- {link}。第一项取「{first[0]}」这类主体或条件，第二项取「{second[0]}」这类对应事项。
def {f} (scope item : String) : Bool :=
  ({ls(first)} : List String).contains scope && ({ls(second)} : List String).contains item
theorem rule_{tag} (s i : String) :
    {f} s i = true ↔ s ∈ ({ls(first)} : List String) ∧ i ∈ ({ls(second)} : List String) := by
  simp only [{f}, Bool.and_eq_true, List.contains_iff_mem]
example : {f} {lit(first[0])} {lit(second[0])} = true := by decide
example : {f} {lit(first[-1])} {lit(second[-1])} = true := by decide
example : {f} {lit(first[0])} "未列事项" = false := by decide
example : {f} "未列对象" {lit(second[-1])} = false := by decide'''

# 适用条件、排除条件和经过核对的正反例。标题，引文，布尔字段，判断式，范围说明，正反例的字段值。
WELFARE_TESTS_ITEMS = [
    # 条文补录38201 起
    ["财政设项科技成果的默认归属", "利用财政性资金设立的科技计划项目所形成的科技成果，有关权益归属项目承担单位，国家另有规定或者科技计划项目主管部门与项目承担单位另有书面约定的除外。", "publicFunds planResult stateOverride writtenAgreement", "publicFunds && planResult && !stateOverride && !writtenAgreement", "核对项目承担单位取得权益的一般情形。书面约定限主管部门与承担单位之间", ["1100"], ["0100", "1000", "1110", "1101"]],
    ["港澳相关子女就学的当地待遇", "港澳投资者个人的子女和港澳投资企业中的港澳职工的子女在本省就学，与当地学生享受同等待遇，可纳入所在地医疗保险覆盖范围。", "studiesHere investorChild employeeChild", "studiesHere && (investorChild || employeeChild)", "两类主体分别是港澳投资者个人子女及港澳投资企业中港澳职工子女。当地学生同等待遇不等同自动纳入医保", ["101", "110"], ["001", "100"]],
    ["捐赠建设工程受赠人默认责任", "捐赠建设的工程项目，由受赠人对工程项目的兴建和管理负责；但是，捐赠协议另有约定的，从其约定。", "donatedProject recipient differentAgreement", "donatedProject && recipient && !differentAgreement", "核对受赠人负责兴建和管理的一般情形，捐赠协议另有约定时由该约定处理", ["110"], ["010", "100", "111"]],
    ["服刑地选区登记条件", "被判处有期徒刑、拘役而没有附加剥夺政治权利的人，在执行地所在选区登记。", "imprisonment detention politicalRightsRemoved", "(imprisonment || detention) && !politicalRightsRemoved", "有期徒刑或拘役限原文刑种，判断在执行地所在选区登记的分支", ["010", "100"], ["000", "011"]],
    ["教育救助对象的两条路径", "对接受学前教育、义务教育、高中教育（含中等职业教育）、普通高等教育的最低生活保障家庭成员、特困供养人员、最低生活保障边缘家庭成员，以及不能入学接受义务教育的残疾儿童，给予教育救助。", "listedEducation minimumIncomeFamily specialHardship nearMinimumFamily disabledChild unableToAttendCompulsory", "(listedEducation && (minimumIncomeFamily || specialHardship || nearMinimumFamily)) || (disabledChild && unableToAttendCompulsory)", "列举教育阶段限学前、义务、高中含中职及普通高等教育。无法入学接受义务教育的残疾儿童另成一支", ["000011", "100100", "101000", "110000"], ["000100", "100000", "000001", "000010"]],
    ["就业救助中的家庭与劳动条件", "对最低生活保障家庭、最低生活保障边缘家庭中法定劳动年龄内有劳动能力并处于失业状态的成员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、职业技能鉴定补贴等办法，给予就业救助。", "minimumIncomeFamily nearMinimumFamily workingAge ableToWork unemployed", "(minimumIncomeFamily || nearMinimumFamily) && workingAge && ableToWork && unemployed", "法定劳动年龄、劳动能力和失业须由同一成员满足，具体救助办法另列", ["01111", "10111"], ["00111", "01011", "01101", "01110"]],
    ["本省捐献关联的优先权条件", "在保证急危重症患者临床用血的前提下，在本省献血的公民本人及其配偶和直系亲属享有优先用血权利。", "emergencyNeedsMet donatedInProvince donor spouse linealRelative", "emergencyNeedsMet && donatedInProvince && (donor || spouse || linealRelative)", "仅核对优先权主体与前提，配偶或直系亲属均对应本省献血的公民，不作医疗判断", ["11001", "11010", "11100"], ["01001", "10001", "11000"]],
    ["集体协商代表之间的资料义务", "集体协商双方代表均有义务向对方提供有关情况和资料，涉及国家保密规定和商业秘密的，双方均负有保密责任。", "negotiatingDelegate otherSide relatedInformation relatedMaterials", "negotiatingDelegate && otherSide && relatedInformation && relatedMaterials", "只判定向对方同时提供有关情况和资料的履行情形，保密要求另核", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["设区市与省新规则冲突时的适用", "设区的市的法规与省人民代表大会或者其常务委员会新制定的法规不一致时，适用省人民代表大会及其常务委员会新制定的法规，但省人民代表大会或者其常务委员会新制定的法规另有规定的除外。", "districtCityRule newProvincialRule conflict specialProvision", "districtCityRule && newProvincialRule && conflict && !specialProvision", "判断适用新制定的省级法规的一般分支，特别规定来自该新法规", ["1110"], ["0110", "1010", "1100", "1111"]],
    ["野生动物交易的目的限制", "全面禁止以食用为目的交易在野外环境自然生长繁殖的陆生野生动物。", "trade intendedAsFood terrestrialWildlife naturallyGrownInWild", "trade && intendedAsFood && terrestrialWildlife && naturallyGrownInWild", "核对禁止交易的情形，野外自然生长繁殖及目的均由外部事实给出", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["野生动物猎捕的目的限制", "禁止以食用为目的，猎捕在野外环境自然生长繁殖的陆生野生动物。", "hunting intendedAsFood terrestrialWildlife naturallyGrownInWild", "hunting && intendedAsFood && terrestrialWildlife && naturallyGrownInWild", "只判定本条禁令的适用范围，不涉及行为方式", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["招聘时的优先聘用条件", "辅警招聘时，应聘人员具有国家和省规定的优先情形的，在同等条件下优先聘用。", "auxiliaryApplication statutoryPriority otherwiseEqual", "auxiliaryApplication && statutoryPriority && otherwiseEqual", "国家和省规定的优先情形另核，同等条件为优先聘用前提", ["111"], ["011", "101", "110"]],
    ["协商双方的资料提供义务", "双方协商代表均有义务向对方提供有关情况和资料，涉及国家保密规定和商业秘密的，双方均负有保密责任。", "negotiatingDelegate otherSide relatedInformation relatedMaterials", "negotiatingDelegate && otherSide && relatedInformation && relatedMaterials", "只核对协商代表向对方提供有关情况和资料的分支，保密事由另核", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["农村牧区扶贫开发主要对象", "农村牧区扶贫开发以年人均纯收入低于自治区扶贫标准，并具备劳动能力的农村牧区人口为主要对象，对扶贫对象中的军烈属、残疾人、计划生育户等特殊群体给予优先扶持。", "ruralOrPastoral belowLocalThreshold ableToWork", "ruralOrPastoral && belowLocalThreshold && ableToWork", "年人均纯收入严格低于自治区扶贫标准，优先扶持情形另核", ["111"], ["011", "101", "110"]],
    ["农牧业机械免征养路费", "从事农牧业生产的拖拉机、联合收割机以及其他自走式农牧业机械，免征养路费。", "agriculturalProduction tractor combineHarvester otherSelfPropelled", "agriculturalProduction && (tractor || combineHarvester || otherSelfPropelled)", "限从事农牧业生产的明列机械，其他类型按原文自走式农牧业机械核实", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["同设备同周期重复检验的例外", "特种设备检验检测机构不得在规定的检验检测周期内对同一特种设备重复检验检测，特种设备生产、使用单位提出检验检测申请的除外。", "inspectionBody sameEquipment withinCycle repeatInspection producerRequest userRequest", "inspectionBody && sameEquipment && withinCycle && repeatInspection && !producerRequest && !userRequest", "核对重复检验禁令，生产或使用单位提出检验申请均排除一般禁令", ["111100"], ["011100", "101100", "110100", "111000", "111110", "111101"]],
    ["选举登记中附加剥夺政治权利", "因刑事犯罪案被判刑并有附加剥夺政治权利的不予登记。", "criminalSentence additionalDeprivation", "criminalSentence && additionalDeprivation", "限原文因刑事犯罪被判刑并附加剥夺政治权利的不予登记情形", ["11"], ["01", "10"]],
    ["转化科技成果破格评定", "在科技成果转化中做出突出贡献的专业技术人员，符合相关规定条件，可以不受学历、资历和岗位职数等条件的限制，破格评定相应的专业技术职务任职资格。", "technicalProfessional outstandingContribution qualifies", "technicalProfessional && outstandingContribution && qualifies", "核对可不受学历、资历和岗位职数限制的情形，资格评定结果另核", ["111"], ["011", "101", "110"]],
    ["经营者明知与禁止销售商品", "经营者不得销售明知是本条例第七条、第八条、第九条、第十条规定禁止行为所生产的商品。", "operator sale knowsOrigin underSeven underEight underNine underTen", "operator && sale && knowsOrigin && (underSeven || underEight || underNine || underTen)", "分列第七至十条禁止行为生产的商品，须明知来源", ["1110001", "1110010", "1110100", "1111000"], ["0110001", "1010001", "1100001", "1110000"]],
    ["住房供热等福利的性别限制", "任何单位的住房供热费补贴等福利待遇，不得作出\"以男为主\"或者其他歧视妇女的规定。", "unitBenefit menFirst otherDiscrimination", "unitBenefit && (menFirst || otherDiscrimination)", "核对单位福利规定中以男为主或者其他歧视妇女的内容，任一命中即属本条禁止", ["101", "110"], ["001", "100"]],
    ["未成年人复学升学就业保障", "解除羁押、服刑的未成年人的复学、升学、就业不受歧视。", "minor releasedFromCustodyOrSentence schoolReturn enterHigherSchool employment", "minor && releasedFromCustodyOrSentence && (schoolReturn || enterHigherSchool || employment)", "限原文解除羁押、服刑的未成年人及三类不受歧视事项", ["11001", "11010", "11100"], ["01001", "10001", "11000"]],
    ["信息公开的明示除外情形", "本条例规定公开的信息，涉及国家秘密、商业秘密或者个人隐私的信息除外。", "publicationRequired stateSecret commercialSecret personalPrivacy", "publicationRequired && (stateSecret || commercialSecret || personalPrivacy)", "只判定本条例规定公开信息的例外，秘密或隐私属性由外部认定", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["台胞子女就学待遇", "台湾同胞投资者个人的子女和台湾同胞投资企业中的台湾同胞职工的子女就学，与当地学生享受同等待遇，并可获适当照顾。", "inSchool investorChild employeeChild", "inSchool && (investorChild || employeeChild)", "投资者个人与台资企业中职工均限台湾同胞。只判断就学同等待遇，适当照顾另核", ["101", "110"], ["001", "100"]],
    ["登记面积与实地面积不符的权属依据", "土地所有权或使用权证明文件上的四至界线与实地一致，但实地面积与批准面积不一致的，按实地四至界线，确定土地的所有权或使用权。", "ownership useRight boundaryMatches areaDiffers", "(ownership || useRight) && boundaryMatches && areaDiffers", "四至界线一致而批准面积与实地不一致时按实地四至界线确定权属", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["同等医疗状况下的优先权", "在保障急危重症和孕产妇等重点人群用血前提下，非急诊患者同等医疗状况下献血者优先用血。", "priorityGroupsProtected nonEmergency sameCondition bloodDonor", "priorityGroupsProtected && nonEmergency && sameCondition && bloodDonor", "仅按外部给定事实核对献血者优先的条件，不作医疗判断", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["建筑区划内道路和绿地共有", "建筑区划内的道路，属于业主共有，但是属于城镇公共道路的除外。建筑区划内的绿地，属于业主共有，但是属于城镇公共绿地或者明示属于个人的除外。", "insideZone road publicRoad green publicGreen expressPrivate", "insideZone && ((road && !publicRoad) || (green && !publicGreen && !expressPrivate))", "道路和绿地按实际类别二选一，核对适用业主共有的分支，未处理其他公共场所", ["100100", "110000"], ["000100", "100000", "111000", "100110", "100101"]],
    ["区内收费免收的法定例外", "除法律、法规规定的检查和评比项目以外，取消对自贸试验区企业的检查和评比项目。除法律、法规规定的行政事业性收费项目外，自贸试验区内的行政事业性收费一律免收。", "insideFreeTradeZone administrativeCharge requiredByLawOrRegulation", "insideFreeTradeZone && administrativeCharge && !requiredByLawOrRegulation", "只译第二句。检查评比的取消条件另行处理，未命中不推定应收费", ["110"], ["010", "100", "111"]],
    ["试点金融业务的许可条件", "在完善监管法规的前提下，允许自贸试验区内符合条件的金融机构试点发行企业和个人大额可转让存单、开办外币离岸业务，逐步开展商品场外衍生品交易。", "regulatoryFrameworkReady insideZone qualifiedInstitution", "regulatoryFrameworkReady && insideZone && qualifiedInstitution", "核对试点发行列明存单或开办外币离岸业务的共同前提，不处理逐步开展事项", ["111"], ["011", "101", "110"]],
    ["实验区就业与家属居住待遇", "在实验区创业就业的台湾地区居民及其在实验区居住的配偶、子女与实验区居民享有同等待遇，并享有国家和本省规定的其他优惠待遇。", "taiwanResident entrepreneurHere employedHere self spouse child livesInZone", "taiwanResident && (entrepreneurHere || employedHere) && (self || ((spouse || child) && livesInZone))", "台湾地区居民须在区内创业就业，家属须在区内居住。与本人共同居住不作为额外要求", ["1010011", "1010101", "1011000", "1100011", "1100101", "1101000"], ["0011000", "1001000", "1010000", "1010001", "1010010"]],
    ["农业合作试验区经营优惠", "台湾同胞以外的投资者以资金、技术、良种等到农业合作试验区从事农业生产经营的，享受本条例规定的优惠待遇。", "nonTaiwanInvestor investmentAsListed insideZone agriculturalBusiness", "nonTaiwanInvestor && investmentAsListed && insideZone && agriculturalBusiness", "投资方式限原文资金技术良种等，处理在区内从事农业生产经营的优惠资格", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["旧船舶进口许可证的豁免", "从境外购买或者通过其他合法途径取得且拟申请办理国际船舶登记的旧船舶，按照有关规定免于办理重点旧机电产品进口许可证。", "usedVessel boughtAbroad otherLegalAcquisition intendsInternationalRegistration applicableRules", "usedVessel && (boughtAbroad || otherLegalAcquisition) && intendsInternationalRegistration && applicableRules", "只译按照有关规定免办重点旧机电产品进口许可证的范围", ["10111", "11011"], ["00111", "10011", "10101", "10110"]],
    # 条文补录38301 起
    ["被明令淘汰的技术与设备", "非煤矿山企业不得使用国家和省明令淘汰、禁止使用的技术工艺、设备。", "nonCoalMine technology equipment explicitlyObsolete prohibited inUse", "nonCoalMine && (technology || equipment) && (explicitlyObsolete || prohibited) && inUse", "限非煤矿山企业使用国家和省明令淘汰或禁止使用的技术工艺或设备", ["101011", "101101", "110011", "110101"], ["001011", "100011", "101001", "101010"]],
    ["以入厂押金为名收取财物", "企业不得向职工收取货币、实物等作为\"入厂押金\"。", "enterprise fromEmployee entryDeposit money goods", "enterprise && fromEmployee && entryDeposit && (money || goods)", "仅列明货币和实物分支，不排除其他形式", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["绿地道路绿化建设免收费用", "城市公共绿地和城市道路绿化的建设，免收城市基础设施配套费、土地有偿使用费和新菜地建设基金。", "urbanPublicGreen urbanRoadGreening infrastructureFee landUseFee newVegetableFund", "(urbanPublicGreen || urbanRoadGreening) && (infrastructureFee || landUseFee || newVegetableFund)", "两种绿化建设和三项收费分别按明文核对", ["01001", "01010", "01100", "10001", "10010", "10100"], ["00001", "01000"]],
    ["随军配偶职业培训补贴", "随军的军人配偶参加职业技能培训且符合相关规定的，可享受相应职业技能培训补贴。", "accompanyingSpouse vocationalTraining qualifies", "accompanyingSpouse && vocationalTraining && qualifies", "判定可享受相应补贴的条件，金额另核", ["111"], ["011", "101", "110"]],
    ["跨区收割机及运输车辆通行费", "进行跨区作业的联合收割机、运输联合收割机（包括插秧机）的车辆，免交车辆通行费。", "combine crossRegional transportVehicle carriesCombine carriesTransplanter", "(combine && crossRegional) || (transportVehicle && (carriesCombine || carriesTransplanter))", "免交通行费。第一分支为作业机本身，第二分支为运输车辆", ["00101", "00110", "11000"], ["01000", "10000", "00001", "00100"]],
    ["有奖销售活动开始后变更的禁止范围", "经营者不得违反反不正当竞争法第十一条第二项规定，在有奖销售活动开始后变更有奖销售信息，但增加奖项、延长兑奖期限等变更有利于消费者的信息除外。", "operator started changesPrizeInfo benefitsConsumers", "operator && started && changesPrizeInfo && !benefitsConsumers", "仅核引用规定下的一般禁令，增加奖项和延长兑奖期限等有利于消费者的变更除外", ["1110"], ["0110", "1010", "1100", "1111"]],
    ["小餐饮和小食杂店经营限制", "小餐饮经营者不得经营裱花蛋糕、生鲜乳制品、生食水产品以及法律、法规规定不得经营的食品。小食杂店经营者不得经营保健食品、特殊医学用途配方食品、婴幼儿配方乳粉和其他婴幼儿配方食品以及法律、法规规定不得经营的食品。", "smallCatering decoratedCake freshDairy rawAquatic smallGrocer healthFood specialFormula infantFormula", "(smallCatering && (decoratedCake || freshDairy || rawAquatic)) || (smallGrocer && (healthFood || specialFormula || infantFormula))", "分别判断两类经营者明示不得经营的食品，其他法定禁止品种另核", ["00001001", "00001010", "00001100", "10010000", "10100000", "11000000"], ["00010000", "10000000", "00000001", "00001000"]],
    ["小餐饮不得经营的类别", "小餐饮不得经营裱花蛋糕、生食水产品以及国家和省、设区的市规定禁止经营的其他食品。", "smallCatering decoratedCake rawAquatic nationalBan provincialBan cityBan", "smallCatering && (decoratedCake || rawAquatic || nationalBan || provincialBan || cityBan)", "城市禁止范围限设区的市。仅判断本条经营限制", ["100001", "100010", "100100", "101000", "110000"], ["000001", "100000"]],
    ["农业技术推广人员与机构的权利", "农业技术推广机构和农业技术推广人员，有权检举违法推广行为，抵制违背技术规程的干预。", "extensionAgency extensionWorker reportIllegalPromotion resistImproperInterference", "(extensionAgency || extensionWorker) && (reportIllegalPromotion || resistImproperInterference)", "抵制事项限违背技术规程的干预，检举限违法推广行为", ["0101", "0110", "1001", "1010"], ["0001", "0100"]],
    ["示范区适用决定的触发条件", "对不适应示范区经济社会发展的地方性法规、地方政府规章和其他规范性文件，制定主体就其在示范区的适用作出相应决定。", "illSuited localLegislation localGovernmentRule otherNormativeText enactingBody", "illSuited && (localLegislation || localGovernmentRule || otherNormativeText) && enactingBody", "由制定主体就不适应本示范区经济社会发展的文件作出适用决定，不预设决定内容", ["10011", "10101", "11001"], ["00011", "10001", "10010"]],
    ["房地产交易的评估一般要求", "房地产交易，应当由房地产价格评估机构进行价格评估（国家定价的除外）。", "propertyTransaction statePriced", "propertyTransaction && !statePriced", "核对必须由房地产价格评估机构评估的一般范围，国家定价的除外", ["10"], ["00", "11"]],
    ["定量包装净含量标注与偏差", "定量包装商品应当按规定的标注方式标明净含量，净含量实际值与标称值的计量偏差不得超过国家有关规定。", "prepackaged declared properMarking deviationWithinLimit", "prepackaged && declared && properMarking && deviationWithinLimit", "法定净含量标注方式和计量偏差上限由外部核实，达到上限仍属未超过", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["新产业等包容审慎监管", "对新技术、新产业、新业态、新模式按照鼓励创新原则，实行包容审慎监管，在确保质量和安全的前提下，留足发展空间，不得简单化予以禁止或者不予监管。", "coveredInnovation blanketBan noRegulation", "coveredInnovation && (blanketBan || noRegulation)", "限新技术、新产业、新业态、新模式，判断简单化禁止或放弃监管两类明示不允许的方式", ["101", "110"], ["001", "100"]],
    ["职务成果转化激励的许可边界", "自创区探索职务科技成果转化激励新方式，对完成职务科技成果作出重大贡献的科研人员，职务科技成果完成单位可以赋予其一定比例的职务科技成果所有权或者长期使用权。", "researcher majorContribution completionUnit ownershipShare longTermUse", "researcher && majorContribution && completionUnit && (ownershipShare || longTermUse)", "核对完成单位可授予的两类权益，所有权只限一定比例，非自动授予", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["财政资助项目专利权益默认归属", "承担由财政资助的科研项目所完成的发明创造，除涉及国家安全、国家利益和重大社会公共利益或者另有约定的外，专利申请权和专利权属于科研项目的承担单位。", "fundedProject projectInvention excludedInterest otherAgreement", "fundedProject && projectInvention && !excludedInterest && !otherAgreement", "申请权和专利权默认为承担单位所有。国家安全、国家利益和重大社会公共利益例外作为整体外部认定", ["1100"], ["0100", "1000", "1110", "1101"]],
    ["司法鉴定许可吊销的期间条件", "[司法鉴定机构、司法鉴定人在受到停业处罚期限内，或者本条例规定的不得开展执业活动期间，实施鉴定执业活动的，依法吊销许可证件。", "institution practitioner suspensionPeriod otherBarredPeriod practiced", "(institution || practitioner) && (suspensionPeriod || otherBarredPeriod) && practiced", "判定在停业处罚期或者本条例禁业期间实施鉴定执业所触发的吊证情形", ["01011", "01101", "10011", "10101"], ["00011", "01001", "01010"]],
    ["转移支付测算的政策性减收", "因税收减免等政策造成民族自治地方财政减收的部分，在测算转移支付时作为因素给予照顾。", "autonomousArea taxReliefOrSimilarPolicy revenueLossCaused", "autonomousArea && taxReliefOrSimilarPolicy && revenueLossCaused", "仅核对减收作为测算照顾因素的条件，不核算实际转移额度", ["111"], ["011", "101", "110"]],
    ["工伤复发待遇的条件", "工伤职工工伤复发，确认需要治疗的，享受本条例第二十四条、第二十五条和第二十七条规定的工伤待遇。", "injuredWorker recurrence confirmedTreatmentNeed", "injuredWorker && recurrence && confirmedTreatmentNeed", "仅核对引用第二十四、二十五、二十七条待遇的共同条件，是否需要治疗由外部认定", ["111"], ["011", "101", "110"]],
    ["权属凭证冲突时档案优先的例外", "当事人提供的权属凭证与发证机关档案存根或者登记台帐不一致的，以档案存根或者登记台帐为准，有证据证明档案存根或者登记台帐确有错误的除外。", "partyDocument conflictWithStub conflictWithRegister provenError", "partyDocument && (conflictWithStub || conflictWithRegister) && !provenError", "档案存根或登记台帐存在确切错误证据时不适用一般优先规则", ["1010", "1100"], ["0010", "1000", "1011"]],
    ["造林投资等调处凭证的例外", "土地改革后营造的林木，仅林木所有权、使用权发生争议的，投资、造林、管护的凭证可以作为调处依据，明知林地有争议或者未依法取得林地使用权抢造林木的除外。", "afterReform treeRightsOnly investment planting care disqualifyingPlanting", "afterReform && treeRightsOnly && (investment || planting || care) && !disqualifyingPlanting", "限林木所有权或使用权争议。明知有争议或未依法取得使用权而抢造的排除事由另核", ["110010", "110100", "111000"], ["010010", "100010", "110000", "110011"]],
    ["土地改革前权属材料的排除", "土地改革前的旧契约以及有关林木林地权属凭证，不作为调处林权争议的依据和权属来源证据。", "beforeReform oldContract treeOrForestCertificate disputeBasis sourceEvidence", "beforeReform && (oldContract || treeOrForestCertificate) && (disputeBasis || sourceEvidence)", "核对不得作为调处依据和权属来源证据的旧材料范围", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["宠物饲养禁令适用范围", "野外环境自然生长繁殖的陆生脊椎野生动物，或者其他存在危害公共卫生安全、生态安全、公共秩序风险的野生动物，不得作为宠物饲养。", "petKeeping terrestrialVertebrate wildBorn otherAtRiskWildlife", "petKeeping && ((terrestrialVertebrate && wildBorn) || otherAtRiskWildlife)", "限原文野生动物，其他野生动物的法定风险独立认定", ["1001", "1110"], ["0001", "1010", "1100", "1000"]],
    ["电子商务平台不得提供的服务", "电子商务平台经营者不得为使用禁止食用的野生动物及其制品制作的食品提供推介、点餐、配送或者其他服务。", "platformOperator prohibitedWildlifeFood recommendation ordering delivery", "platformOperator && prohibitedWildlifeFood && (recommendation || ordering || delivery)", "仅核对列出的服务类型，其他服务未排除", ["11001", "11010", "11100"], ["01001", "10001", "11000"]],
    ["个体工商户生产事故免责约定", "个体工商户不得与员工、学徒签订免除或者减轻其对员工、学徒因安全生产事故伤亡依法应当承担责任的协议。", "individualBusiness employee apprentice statutoryAccidentLiability waiver reduction", "individualBusiness && (employee || apprentice) && statutoryAccidentLiability && (waiver || reduction)", "判定禁止签订的协议，限生产安全事故伤亡法定责任，不推断其他协议的效力", ["101101", "101110", "110101", "110110"], ["001101", "100101", "101001", "101100"]],
    ["台胞投资企业经营自主权", "台湾同胞投资企业依法进行经营管理活动，其经营管理的自主权不受干涉。", "taiwanInvested lawfulManagement interference", "taiwanInvested && lawfulManagement && interference", "核对对依法经营管理自主权的干涉是否落入禁止范围", ["111"], ["011", "101", "110"]],
    ["私营企业生产事故免责协议", "私营企业不得与员工签订免除或者减轻其对员工因安全生产事故伤亡依法应当承担责任的协议。", "privateEnterprise employee statutoryAccidentLiability waiver reduction", "privateEnterprise && employee && statutoryAccidentLiability && (waiver || reduction)", "只核对涉及员工事故伤亡法定责任的禁止签订条款", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["权属文件与实地面积不一致", "土地所有权或者使用权证明文件上的四至界线与实地一致，但实际面积与批准面积不一致的，按照实地四至范围计算土地面积，确定土地所有权或者使用权界线；", "ownershipDocument usageDocument boundaryAgrees areaDiffers", "(ownershipDocument || usageDocument) && boundaryAgrees && areaDiffers", "只核对四至界线相符而面积不符时按实地四至计算并确界的分支", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["公共交通专用道通行例外", "城市道路划设的公共交通专用车道，在规定时间内，除公交客运车辆、校车和其他依法可以通行的车辆外，其他车辆不得通行。", "urbanBusLane regulatedTime publicTransit schoolBus otherLawfulAccess", "urbanBusLane && regulatedTime && !publicTransit && !schoolBus && !otherLawfulAccess", "只判定规定时间内不得通行的一般范围，列举与其他合法通行例外均排除", ["11000"], ["01000", "10000", "11100", "11010", "11001"]],
    ["汛期抢险救灾车辆通行费", "在汛期，执行抢险救灾任务的防汛指挥车辆和抢险救灾车辆免交过路（桥）费。", "floodSeason onReliefDuty floodCommandVehicle rescueVehicle", "floodSeason && onReliefDuty && (floodCommandVehicle || rescueVehicle)", "免交过路桥费要求汛期、任务及车辆类型同时符合", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["本条例仲裁概念排除项", "本条例所称仲裁不包括劳动人事争议仲裁和农业集体经济组织内部的农业承包合同纠纷的仲裁。", "laborPersonnelDispute internalAgriculturalCollective agriculturalContractDispute", "laborPersonnelDispute || (internalAgriculturalCollective && agriculturalContractDispute)", "仅核对本条例定义所排除的仲裁范围，不判断能否通过其他程序解决", ["011", "100"], ["000", "001", "010"]],
    ["自愿解除劳动关系的失业保险除外", "有下列情形之一的职工，不能享受失业保险待遇：（一）职工本人自愿与单位解除劳动关系，以及辞职、自动离职的。但根据《中华人民共和国劳动法》第三十二条第（二）项、第（三）项规定自愿与单位解除劳动合同的除外；", "employee voluntaryTermination resignation automaticDeparture statutoryException", "employee && (voluntaryTermination || resignation || automaticDeparture) && !statutoryException", "只核第一项的不享受条件，原文劳动法第三十二条第二、三项规定的自愿解约作为例外核实", ["10010", "10100", "11000"], ["00010", "10000", "10011"]],
    ["村镇供水管理方式的允许条件", "在确保工程安全、公益属性和生态保护的前提下，村镇供水工程可以按照所有权和经营权分离的方式，采取承包、租赁、拍卖、股份合作和委托管理等方式，由具备条件的供水单位负责管理和维护。", "villageSupply engineeringSafety publicInterest ecology qualifiedSupplier", "villageSupply && engineeringSafety && publicInterest && ecology && qualifiedSupplier", "仅核对所有经营权分离并由具备条件供水单位管理维护的共同前提", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["试产期优惠适用对象", "高新技术企业及国家鼓励类投资项目，除享受国家有关优惠政策外，给予一定试产期的优惠待遇。", "highTechEnterprise nationallyEncouragedInvestment", "highTechEnterprise || nationallyEncouragedInvestment", "限给予试产期优惠的两类对象，不设具体期限或金额", ["01", "10"], ["00"]],
    ["政务服务全流程网上办理", "除法律、法规另有规定或者涉及国家秘密等情形外,政务服务事项应当纳入在线政务服务平台办理,实现政务服务事项全流程网上办理，方便申请人在线咨询、预约、申请、办理、查询和评价。", "governmentService legalOverride stateSecret otherException", "governmentService && !legalOverride && !stateSecret && !otherException", "核对一般纳入在线政务服务平台的范围，其他例外须依法核定", ["1000"], ["0000", "1100", "1010", "1001"]],
    ["分居离异后家庭教育责任", "未成年人的父母分居或者离异的，任何一方不得拒绝或者怠于履行实施家庭教育和抚养的责任，但被人民法院裁定作出人身安全保护令或者被中止探望，暂时不能实施家庭教育的除外。", "parentOfMinor separated divorced refusal neglect courtException", "parentOfMinor && (separated || divorced) && (refusal || neglect) && !courtException", "核对禁止拒绝或怠于履行的分支。保护令或中止探望且暂不能实施的法定例外整体核定", ["101010", "101100", "110010", "110100"], ["001010", "100010", "101000", "101011"]],
    ["营运机动车标识的适用范围", "用于营运的载货汽车和大、中型载客汽车（城市公交车除外），驾驶室两侧应当喷涂营运单位名称、准载人数、核载质量，车厢后部应当喷涂放大的牌号。", "commercial truck largeBus mediumBus cityBus", "commercial && (truck || largeBus || mediumBus) && !cityBus", "只判断原文标识义务的车辆范围，不覆盖城市公交车", ["10010", "10100", "11000"], ["00010", "10000", "10011"]],
    ["年度政府特殊津贴加发对象", "特级教师、获得国家和自治区有突出贡献专家称号的教师，除享受国家和自治区规定的有关待遇外，每年加发一个月政府特殊津贴。", "teacher specialGrade recognizedExpert", "teacher && (specialGrade || recognizedExpert)", "专家称号按原文国家和自治区规定认定，仅核对每年加发一个月津贴的对象", ["101", "110"], ["001", "100"]],
    ["自主创业及自谋职业优惠", "大中专毕业生、复退军人、就业困难人员等城乡劳动者自主创业、自谋职业的，享受国家和自治区的税收、行政事业性收费等优惠政策，并按规定给予贷款贴息扶持。", "urbanOrRuralWorker ownBusiness selfEmployment taxPreference administrativeFeePreference", "urbanOrRuralWorker && (ownBusiness || selfEmployment) && (taxPreference || administrativeFeePreference)", "核对就业方式和明列优惠类别，具体国家、自治区政策另计", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["串通报价的禁止情形", "投标者不得采取下列手段串通投标，损害招标人的利益或者社会公共利益：（一）互相串通，共同抬高或者压低投标报价；", "bidder collusion jointlyRaise jointlyLower harmsTenderer harmsPublic", "bidder && collusion && (jointlyRaise || jointlyLower) && (harmsTenderer || harmsPublic)", "仅核对第一项共同抬高或压低报价且损害列明利益的情形", ["110101", "110110", "111001", "111010"], ["010101", "100101", "110001", "110100"]],
    ["宗教活动场所命名的一般禁令", "除历史因素或者采用通用地名作为宗教活动场所名称前缀外，宗教活动场所名称不得以教会、教派、人名、家族姓氏命名，不得冠以中华、中国等字样，不得有违背公序良俗等可能造成不良影响的文字。", "venueName historicalException geographicPrefixException church denomination personalName familyName", "venueName && !historicalException && !geographicPrefixException && (church || denomination || personalName || familyName)", "只核对首组禁止命名情形，历史因素和通用地名前缀例外须符合原文", ["1000001", "1000010", "1000100", "1001000"], ["0000001", "1100001", "1010001", "1000000"]],
    ["就业救助的四类困难对象", "对最低生活保障对象、最低生活保障边缘家庭、刚性支出困难家庭、防止返贫监测对象中有劳动能力并处于失业状态的人员，通过贷款贴息、社会保险补贴、岗位补贴、培训补贴、费用减免、公益性岗位安置、促进企业事业单位吸纳就业等方式，给予就业救助。", "minimumIncome nearMinimumHousehold highExpenseHousehold povertyMonitoring ableToWork unemployed", "(minimumIncome || nearMinimumHousehold || highExpenseHousehold || povertyMonitoring) && ableToWork && unemployed", "四类对象均须有劳动能力且失业，具体援助方式另核", ["000111", "001011", "010011", "100011"], ["000011", "000101", "000110"]],
    ["房屋权利登记的物权效力", "房屋所有权和他项权自记载于不动产登记簿时发生物权效力，但法律另有规定的除外。", "houseOwnership otherHouseRight recorded statutoryOverride", "(houseOwnership || otherHouseRight) && recorded && !statutoryOverride", "仅核对记入不动产登记簿时发生物权效力的一般分支", ["0110", "1010"], ["0010", "0100", "0111"]],
    ["附记的房屋部分与办理要求", "房屋配送的地下室，或者其他按照房产测量规范不计算建筑面积的部分，由登记机构将其记载于权属登记簿中房屋权利人名下，并在《房屋所有权证书》附记栏中注明。", "attachedBasement otherExcludedFloorArea registeredForOwner certificateNoted", "(attachedBasement || otherExcludedFloorArea) && registeredForOwner && certificateNoted", "其他部分按房产测量规范核实。登记在权利人名下与房屋所有权证书附记均须完成", ["0111", "1011"], ["0011", "0101", "0110"]],
    # 条文补录38601 起
    ["劳动者试用期的中止", "试用期包含在劳动合同期限内。劳动者在试用期内患病或者非因工负伤须停工治疗的，在规定的医疗期内，试用期中止。", "probation illness nonWorkInjury mustStopForTreatment withinMedicalPeriod", "probation && (illness || nonWorkInjury) && mustStopForTreatment && withinMedicalPeriod", "只判断试用期中止条件，医疗期由外部依法认定", ["10111", "11011"], ["00111", "10011", "10101", "10110"]],
    ["高技术分类的两条产业效果条件", "本条例所称高新技术系高技术和知识含量高、技术先进的新技术的简称。高技术是指处于当代科学技术前沿，知识密集，技术密集，对经济和社会发展有重大影响，能较快转化成新兴产业或者能大幅度提高产业附加值的技术和技术群。", "forefront knowledgeDense technologyDense majorImpact quickIndustryConversion largeAddedValueGain", "forefront && knowledgeDense && technologyDense && majorImpact && (quickIndustryConversion || largeAddedValueGain)", "只译高技术分支。重大影响须涉及经济和社会发展，产业转化和提高附加值为可选路径", ["111101", "111110"], ["011101", "101101", "110101", "111001", "111100"]],
    ["记录资料作为交通违法证据", "交通运输综合执法机构可以通过监控设施设备收集违法行为记录资料，对记录内容审核后作为认定违法行为的证据。", "transportEnforcement recordedViolation contentReviewed", "transportEnforcement && recordedViolation && contentReviewed", "只处理该机构取得的相应记录经审核后作为认定依据的条件，不推断违法成立", ["111"], ["011", "101", "110"]],
    ["经营者履职行为归属", "经营者的工作人员履行职务的行为，视为经营者的行为。", "staffOfOperator performanceOfDuties", "staffOfOperator && performanceOfDuties", "核对工作人员行为视为经营者行为的身份与职务要件", ["11"], ["01", "10"]],
    ["科技成果转化收入分类", "政府设立的研究开发机构、高等院校取得的科技成果转化收益留归单位，不上缴国库。政府设立的研究开发机构、高等院校通过转让、许可方式取得的科技成果转化收益计入事业收入；作价投资取得的股权红利和其他投资收益计入其他收入。", "governmentInstitution transferOrLicence businessRevenue investmentReturns otherRevenue", "governmentInstitution && ((transferOrLicence && businessRevenue) || (investmentReturns && otherRevenue))", "以政府设立的研究开发机构或高等院校的一笔收益为输入。核对转让许可收入和作价投资收益的不同入账科目", ["10011", "11100"], ["00011", "10100", "11000", "10001", "10010"]],
    ["合作社名称的四项组成", "合作社名称由区域、字号、产业类别和\"合作社\"字样组成。", "region tradeName industry cooperativeWord", "region && tradeName && industry && cooperativeWord", "只核对四个组成要素均存在，不推断名称登记获准", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["计划外检查视察的审定路径", "以常委会组成人员名义参加常委会计划安排以外的检查和视察活动，应当由承办单位以公文的形式报常委会，由常委会常务副主任或者分管副主任审定，重大事项应当经主任会议研究。", "actingAsMember outsidePlan formalSubmission executiveDeputy responsibleDeputy major directorsDiscussed", "actingAsMember && outsidePlan && formalSubmission && (executiveDeputy || responsibleDeputy) && (!major || directorsDiscussed)", "限承办单位以公文报常委会的检查视察，重大事项还须主任会议研究", ["1110100", "1111000"], ["0110100", "1010100", "1100100", "1110000", "1110110"]],
    ["地方金融风险提示与重点监控", "对地方金融组织可能引发或者已经形成金融风险，影响金融秩序和金融稳定的，地方金融监管机构应当对其进行重点监控，向利益相关人进行风险提示，并可以责令地方金融组织暂停相关业务。", "localFinanceEntity riskPossible riskFormed impactOrderAndStability", "localFinanceEntity && (riskPossible || riskFormed) && impactOrderAndStability", "只译重点监控与向利益相关人提示风险的触发，暂停业务是可选措施", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["村庄不另编规划的情形", "纳入城市规划建设用地范围内的镇、乡和村庄不再单独编制镇总体规划、乡规划和村庄规划；纳入镇规划建设用地范围内的村庄，不再单独编制村庄规划。近期建设规划确定撤销的村庄，不再编制村庄规划。", "village urbanConstructionLand townConstructionLand withdrawalPlanned", "village && (urbanConstructionLand || townConstructionLand || withdrawalPlanned)", "限村庄规划。城市或镇规划建设用地范围内不单独编制，近期建设规划确定撤销则不再编制", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["城乡规划监督资料查阅", "监督检查城乡规划实施情况和处理结果除涉及国家秘密、商业秘密、个人隐私的以外，公众可以查阅。", "implementationReview dispositionResult stateSecret tradeSecret privacy", "(implementationReview || dispositionResult) && !stateSecret && !tradeSecret && !privacy", "核对公众可以查阅的资料和三类排除，须有核实后的属性", ["01000", "10000"], ["00000", "01100", "01010", "01001"]],
    ["上级的地方定义", "本规定所称\"上级\"是指省及辖有自治县的市。", "province city administersAutonomousCounty", "province || (city && administersAutonomousCounty)", "市须辖有自治县，省单独满足", ["011", "100"], ["000", "001", "010"]],
    ["以财物为赌注的活动", "凡以财物作赌注比输赢的活动，都是赌博。", "propertyAtStake winLossContest", "propertyAtStake && winLossContest", "只核对本条所列认定赌博的充分条件，不对其余情形下结论", ["11"], ["01", "10"]],
    ["打击报复行为的从重处罚", "对劝阻、制止或者检举揭发赌博活动的人员进行打击报复的，依法从重处罚。", "retaliation discouraged stopped reported", "retaliation && (discouraged || stopped || reported)", "被报复人须曾劝阻、制止或者检举揭发赌博活动，依法从重幅度另核", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["用人失职责任的并行追究", "由于任用不具有执法资格的人导致错案和执法过错的，在追究承办人责任的同时，追究用人失职者的责任。", "unqualifiedAppointment causedCaseAndFault handlerAccountability appointmentAccountability", "unqualifiedAppointment && causedCaseAndFault && handlerAccountability && appointmentAccountability", "核对无执法资格任用导致错案和执法过错时两类责任是否同时追究", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["发言记录核对与会后处理", "常务委员会组成人员、列席会议的人员在常务委员会会议上的发言，由会议工作人员记录，经发言人核对签字后，编印会议简报和存档。", "member attendee staffRecorded speakerVerified speakerSigned briefPrinted archived", "(member || attendee) && staffRecorded && speakerVerified && speakerSigned && briefPrinted && archived", "同一会议发言先记录并由发言人核对签字，再编印简报和归档。顺序由外部事实核定", ["0111111", "1011111"], ["0011111", "0101111", "0110111", "0111011", "0111101", "0111110"]],
    # 条文补录38801 起
    ["书写行款的横竖方向", "汉字的规范书写行款为:横写由左至右，竖写由右至左。", "horizontal leftToRight", "(horizontal && leftToRight) || (!horizontal && !leftToRight)", "横写与竖写二选一，第二项真为左至右，假为右至左", ["00"], ["10", "01"]],
    ["技术合同登记培训来源", "技术合同登记人员须经省技术市场主管部门或者由其委托的地、市技术市场主管部门培训，方可进行技术合同登记工作。", "registrationStaff provincialTraining localTraining provincialDelegation", "registrationStaff && (provincialTraining || (localTraining && provincialDelegation))", "省级主管部门培训或其委托的地市主管部门培训，仅判定培训要件", ["1011", "1100"], ["0100", "1000", "1001", "1010"]],
    ["私营企业工会候选人回避", "私营企业工会主席、副主席人选与企业主有近亲属关系的应当回避。", "chairCandidate deputyCandidate closeRelativeOfOwner", "(chairCandidate || deputyCandidate) && closeRelativeOfOwner", "限私营企业工会主席和副主席人选，与企业主具有近亲属关系", ["011", "101"], ["001", "010"]],
    ["地方性法规解释草案审议", "列入常务委员会会议议程的地方性法规解释草案，由法制委员会在会议上作法规解释说明，由分组会议对法规解释草案进行审议。", "onAgenda committeeExplanation groupReview", "onAgenda && committeeExplanation && groupReview", "列入常委会会议议程后由法制委员会作说明并由分组会议审议，两项分别核实", ["111"], ["011", "101", "110"]],
    ["会议资料电子化前提", "常务委员会会议运用现代信息技术，在确保信息安全的情况下推进会议文件资料电子化，采用网络视频等方式为常务委员会组成人员和列席会议人员履职提供便利和服务。", "standingCommitteeSession informationSecure", "standingCommitteeSession && informationSecure", "仅核对常委会推进会议资料电子化的场合与明示前提", ["11"], ["01", "10"]],
    ["承包经营权利的用途限制", "承包方对所承包的资源、资产，享有生产经营决策权、产品处分权和收益权，但不准改变合同约定的用途。", "contractedAsset productionDecision productDisposal incomeRight changesAgreedUse", "contractedAsset && (productionDecision || productDisposal || incomeRight) && !changesAgreedUse", "限所承包的资源和资产，行使原文权利时不得改变合同用途", ["10010", "10100", "11000"], ["00010", "10000", "10011"]],
    ["公证员执业身份", "公证员是符合公证法规定的条件，经法定任职程序，取得公证员执业证书，在公证机构从事公证业务的执业人员。", "statutoryQualification appointmentProcedure practiceCertificate workingAtNotaryOffice", "statutoryQualification && appointmentProcedure && practiceCertificate && workingAtNotaryOffice", "核对公证法条件、法定任职程序、执业证书及在公证机构从事公证业务", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["汉字横写竖写的行款组合", "汉字的规范书写行款为：横写由左至右，先上后下；竖写由上至下，先右后左。", "horizontal leftToRight topFirst topToBottom rightFirst", "(horizontal && leftToRight && topFirst) || (!horizontal && topToBottom && rightFirst)", "横写核对行内方向和先上后下，竖写核对列内方向和先右后左", ["00011", "11100"], ["10011", "10100", "11000", "00001", "00010"]],
    ["土地监察人员执行公务要求", "土地监察人员在执行公务时，应有统一的执法标志，并出示行政执法证件。", "onDuty uniformMark credentialShown", "onDuty && uniformMark && credentialShown", "仅核对公务中统一标志和出示行政执法证件两项并行要求", ["111"], ["011", "101", "110"]],
    ["少数民族学校延长学制", "实行本民族语言文字授课加授汉语言文字或者汉语言文字授课加授本民族语言文字（以下简称\"双语教学\"）的少数民族学校，可以适当延长学制。", "minoritySchool localMain additionalChinese chineseMain additionalLocal", "minoritySchool && ((localMain && additionalChinese) || (chineseMain && additionalLocal))", "本民族语言文字及汉语言文字两类主授加授组合均可适当延长，不推定具体期限", ["10011", "11100"], ["00011", "10100", "11000", "10001", "10010"]],
    ["见义勇为奖励公开的例外", "奖励见义勇为人员一般公开进行，受奖励的人员要求保密或者有关部门认为应当保密的也可以不公开进行。", "awarded confidentialityRequested departmentFindsNecessary", "awarded && (confidentialityRequested || departmentFindsNecessary)", "核对可以不公开的条件，不推断必然不公开", ["101", "110"], ["001", "100"]],
    ["专门委员会议案范围", "向省人民代表大会或者常务委员会提出属于省人民代表大会或者常务委员会职权范围内与本委员会有关的议案。", "toProvincialCongress toStandingCommittee withinPowers relevantToCommittee", "(toProvincialCongress || toStandingCommittee) && withinPowers && relevantToCommittee", "议案须属于省人大或其常委会职权范围，且与本委员会有关", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["农村合作经济承包合同要素", "农村合作经济承包合同（以下简称承包合同）是农村合作经济组织与承包者之间为实现一定的经济目的，明确相互权利义务而订立的书面协议。", "ruralOrganizationAndContractor economicPurpose rightsAndDuties written", "ruralOrganizationAndContractor && economicPurpose && rightsAndDuties && written", "核对双方主体、特定经济目的、相互权利义务及书面约定", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["发包组织变动后的合同延续", "发包组织分立或同其他组织合并，以及法定代表人变更，承包合同仍然有效。", "contractInForce division merger representativeChange", "contractInForce && (division || merger || representativeChange)", "仅就分立、合并或者法定代表人变更本身不影响合同效力作判断", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["农村村民宅基地退出", "允许进城落户农村村民依法自愿有偿退出宅基地，退出的宅基地在符合国土空间规划的前提下，优先用于保障本农村集体经济组织成员的宅基地需求。", "ruralVillager settledInCity lawful voluntary compensated", "ruralVillager && settledInCity && lawful && voluntary && compensated", "只处理允许进城落户人员退出宅基地的条件，退出后利用另核", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["公有房产的特殊修缮限制", "任何人不准阻碍公有房产的修缮;不准用公款、公物对住宅用房进行特殊修缮。", "residential specialRepair publicFunds publicProperty", "residential && specialRepair && (publicFunds || publicProperty)", "禁令限住宅用房特殊修缮时使用公款或公物的情形", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["社会用字的行款方向", "社会用字的书写行款:横写由左至右，竖写由右至左。", "horizontal leftToRight", "(horizontal && leftToRight) || (!horizontal && !leftToRight)", "只比较横写与竖写，方向真为左至右，假为右至左", ["00"], ["10", "01"]],
    ["调解协议约束当事人的情形", "经过调解组织或者公民调解，当事人依法达成的调解协议对于当事人具有法律约束力。", "mediatedByOrganization mediatedByCitizen lawfullyAgreed partyToAgreement", "(mediatedByOrganization || mediatedByCitizen) && lawfullyAgreed && partyToAgreement", "核对依法达成的协议约束该当事人的情形，不涉及强制执行", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["道路范围中允许公众通行的场所", "本条例中的\"道路\"是指公路、城市道路和虽在单位管辖范围但允许社会机动车通行的地方，包括广场、公共停车场等用于公众通行的场所。", "highway urbanRoad underUnitControl publicMotorAccess", "highway || urbanRoad || (underUnitControl && publicMotorAccess)", "第三分支要求虽属单位管辖但允许社会机动车通行，单凭场所名称不作判断", ["0011", "0100", "1000"], ["0000", "0001", "0010"]],
    ["收回发包土地与流转合同", "发包方依法收回发包土地的，不影响该土地的流转合同的效力。", "recoveredByIssuer lawfulRecovery sameLand", "recoveredByIssuer && lawfulRecovery && sameLand", "仅核对依法收回本身不影响该地流转合同效力的分支", ["111"], ["011", "101", "110"]],
    ["鉴定委员利害关系回避", "母婴保健医学技术鉴定委员会成员与申请鉴定的当事人有利害关系的应当回避。", "committeeMember interestWithApplicant", "committeeMember && interestWithApplicant", "以申请鉴定的当事人及该鉴定委员会为范围，核对应当回避的主体", ["11"], ["01", "10"]],
    ["老年人权益受侵害时的批评教育", "干涉老年人婚姻自由，对老年人负有赡养、扶养义务而拒绝赡养、扶养，虐待老年人或者对老年人实施家庭暴力的，由有关单位给予批评教育。", "interfereMarriage supportDuty refusal mistreatment domesticViolence", "interfereMarriage || (supportDuty && refusal) || mistreatment || domesticViolence", "核对有关单位给予批评教育的明示情形，拒绝履行须有赡养或扶养义务", ["00001", "00010", "01100", "10000"], ["00000", "00100", "01000"]],
    ["项目审批部门的监督事项", "项目审批部门对规避招标和不按照核准事项进行招标的违法行为实施监督，并受理相关投诉。", "avoidsTender deviatesFromApproval", "avoidsTender || deviatesFromApproval", "核对规避招标或不按核准事项招标的违法行为，相关投诉受理另核", ["01", "10"], ["00"]],
    ["常务委员会组成人员外出告知", "常务委员会组成人员因事外出时间较长的，应电话或函告常务委员会办公厅，以便于联系。", "member lengthyAbsence notifiesOffice byTelephone byLetter", "member && lengthyAbsence && notifiesOffice && (byTelephone || byLetter)", "核对长时间因事外出时向常务委员会办公厅告知的两种方式", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["代销或联营的产品质量责任", "以代销或者联营等形式销售产品者，承担本条例规定的销售者同样的产品质量责任和义务。", "productSeller consignment jointOperation", "productSeller && (consignment || jointOperation)", "仅处理明列两类销售形式与一般销售者承担同样责任的情形", ["101", "110"], ["001", "100"]],
    ["期刊增刊与正刊的一致性", "期刊增刊的业务范围、开本等应当与正刊一致，并在封面醒目位置标明\"增刊\"字样。", "supplement sameBusinessScope sameFormat prominentCoverMark", "supplement && sameBusinessScope && sameFormat && prominentCoverMark", "核对列明的业务范围、开本及封面醒目标明增刊三项要求", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["国家法定计量单位范围", "国际单位制计量单位和国家选定的其他计量单位为国家法定计量单位。", "internationalSystem otherSelectedByState", "internationalSystem || otherSelectedByState", "仅翻译本地条例在该条采用的法定单位范围", ["01", "10"], ["00"]],
    ["探亲待遇中父母的扩展范围", "《国务院关于职工探亲待遇的规定》（以下简称《探亲规定》）所称的父母，包括自幼抚养职工长大，现在仍与职工保持一定联系的亲属。", "relative raisedSinceChildhood remainsInTouch", "relative && raisedSinceChildhood && remainsInTouch", "仅判定原文列举的亲属扩展分支，未覆盖通常的父母关系", ["111"], ["011", "101", "110"]],
    ["告诫书出具的两项前提", "公安机关应当在依法查清双方当事人身份关系、查明家庭暴力事实的情形下，出具告诫书，并向加害人宣读告诫书内容，由其在告诫书上签名。", "relationshipVerified domesticViolenceEstablished", "relationshipVerified && domesticViolenceEstablished", "限公安机关依法查清双方身份关系并查明事实的情形", ["11"], ["01", "10"]],
    ["商品房现售验收备案要求", "商品房现售，除符合本条例第七条第（一）（二）项规定的条件外，还应当符合下列条件：（一）已通过竣工验收并备案；", "articleSevenOne articleSevenTwo completionAccepted filed", "articleSevenOne && articleSevenTwo && completionAccepted && filed", "仅核对第七条两项前提及本条增列第一项，其余条件不得据此省略", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["房地产开发企业概念", "开发企业是以营利为目的，从事房地产开发经营的公司或者其他企业法人。", "profitPurpose propertyDevelopment company otherCorporateEnterprise", "profitPurpose && propertyDevelopment && (company || otherCorporateEnterprise)", "限从事房地产开发经营的公司或其他企业法人", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["著作权纠纷行政调解前提", "著作权行政管理部门调解著作权纠纷，根据当事人自愿的原则，在事实清楚的基础上，分清是非，进行调解。", "copyrightAuthority voluntary clearFacts responsibilityClarified", "copyrightAuthority && voluntary && clearFacts && responsibilityClarified", "限著作权行政管理部门，双方自愿且事实清楚并分清是非", ["1111"], ["0111", "1011", "1101", "1110"]],
    # 条文补录39301 起
    ["农村集体经济组织的水使用范围", "水资源属于国家所有。农村集体经济组织的水塘和由农村集体经济组织修建管理的水库中的水，归各该农村集体经济组织使用。", "pondOfCollective reservoir builtByCollective managedByCollective", "pondOfCollective || (reservoir && builtByCollective && managedByCollective)", "限同一农村集体经济组织的用水权，不改变国家所有权", ["0111", "1000"], ["0000", "0011", "0101", "0110"]],
    ["涉案财物清单流转一般规则", "已建立涉案财物统一保管、处置工作机制的，除作为证据使用的涉案财物以外，案件在移送审查起诉、审判时，原则上只移交涉案财物清单，实行清单流转、财物不动。", "unifiedCustody evidence referredForProsecution referredForTrial", "unifiedCustody && !evidence && (referredForProsecution || referredForTrial)", "核对原则上只移交清单的条件，作为证据使用的财物排除", ["1001", "1010"], ["0001", "1101", "1000"]],
    ["公共法律服务优先对象", "优先向残疾人、老年人、未成年人、重大疾病以及精神疾病患者、困难家庭等特殊群体和军人军属、退役军人等优抚对象提供公共法律服务。", "disabled elderly minor patientAsListed familyInNeed priorityRecipient", "disabled || elderly || minor || patientAsListed || familyInNeed || priorityRecipient", "仅译特殊群体和优抚对象的明列分支，患者类型和优抚资格按原文另核", ["000001", "000010", "000100", "001000", "010000", "100000"], ["000000"]],
    ["农村集体资产的经营原则", "农村集体资产可以按照所有权和经营权分离的原则，采取多种经营方式，实行有偿使用。", "ruralCollectiveAsset separateOwnershipOperation paidUse", "ruralCollectiveAsset && separateOwnershipOperation && paidUse", "仅核对本条允许的所有经营分离且有偿使用分支，未推定必须采用", ["111"], ["011", "101", "110"]],
    ["监制者的产品责任", "产品的监制者应对被监制产品负责，保证产品质量符合规定的要求。", "supervisingParty sameProduct meetsQualityRequirements", "supervisingParty && sameProduct && meetsQualityRequirements", "仅判断监制者对被监制产品所负质量保证要求的落实", ["111"], ["011", "101", "110"]],
    ["公民举报涉及的事实范围", "公民发现有贪污、贿赂、侵犯公民民主权利等犯罪事实或者犯罪嫌疑人，以及尚未构成犯罪的贪污、贿赂、滥用职权等违纪、违法行为，均可向举报机构举报。", "citizen discoverFactsOrSuspect embezzlement bribery democraticRights", "citizen && discoverFactsOrSuspect && (embezzlement || bribery || democraticRights)", "只核对公民发现涉嫌明列犯罪事实或犯罪嫌疑人的分支，后续办理另核", ["11001", "11010", "11100"], ["01001", "10001", "11000"]],
    ["施工图审查质量责任", "施工图审查机构对其审查质量负责，各专业的审查人员承担相应的审查责任。", "reviewBody ownReviewQuality professionalReviewer correspondingReview", "(reviewBody && ownReviewQuality) || (professionalReviewer && correspondingReview)", "分别核对机构审查质量和各专业人员的相应责任范围", ["0011", "1100"], ["0100", "1000", "0001", "0010"]],
    ["食品生产经营和农产品销售责任", "食品生产经营者对其生产经营食品的安全负责。食用农产品销售者对其销售食用农产品的质量安全负责。", "foodOperator ownFood produceSeller ownEdibleProduce", "(foodOperator && ownFood) || (produceSeller && ownEdibleProduce)", "前者对应生产经营食品的安全，后者对应销售食用农产品的质量安全", ["0011", "1100"], ["0100", "1000", "0001", "0010"]],
    ["特殊情形下的职工代表资格保留", "企业在停产整顿或者进入破产程序期间、职工整体或者部分待岗等特殊情况下，致使职工代表大会不能正常开展活动或者不能按时换届的，职工代表资格应予保留，继续履行职责。", "rectification bankruptcyProcess workerStandby otherSpecial preventsMeetings preventsElections", "(rectification || bankruptcyProcess || workerStandby || otherSpecial) && (preventsMeetings || preventsElections)", "两类不能正常履职的后果必须由同一特殊情况造成，保留资格并继续履职", ["000101", "000110", "001001", "001010", "010001", "010010", "100001", "100010"], ["000001", "000100"]],
    ["外商投资企业工会协商的触发", "外商投资企业发生职工停工、怠工事件，工会应当会同企业行政方面或者有关方面，协商解决职工提出的可以解决的合理的要求，尽快恢复正常生产秩序。", "foreignInvested workStoppage slowdown reasonableRequest solvable", "foreignInvested && (workStoppage || slowdown) && reasonableRequest && solvable", "只核工会会同企业行政或有关方面协商解决的职工要求范围", ["10111", "11011"], ["00111", "10011", "10101", "10110"]],
    ["探矿权申请人的特殊出资情形", "勘查出资人为探矿权申请人。国家出资勘查的，国家委托勘查的单位为探矿权申请人。地方人民政府财政（包括使用地方留成的矿产资源补偿费，下同）出资勘查或者合作勘查的，合同约定的单位为探矿权申请人。", "nationallyFunded entrustedByState localFiscalFunding cooperation namedInContract", "(nationallyFunded && entrustedByState) || ((localFiscalFunding || cooperation) && namedInContract)", "按原条出资类型适用对应分支，国家委托与合同约定不能互换", ["00011", "00101", "11000"], ["01000", "10000", "00001", "00010"]],
    ["负责人不再举行时的申请处理", "申请集会、游行、示威的负责人决定不举行集会、游行、示威，可随时用书面形式撤回申请，或将许可通知书退还主管机关。", "responsibleApplicant cancelled writtenWithdrawal returnsNotice", "responsibleApplicant && cancelled && (writtenWithdrawal || returnsNotice)", "限书面撤回或将许可通知书退还主管机关两种方式", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["文物修缮保养经费保障", "有文物保护单位的风景名胜区、公园、旅游景区等的管理单位，对文物保护单位的修缮、保养所必需的经费应予保障。", "siteManagement protectedUnitOnSite necessaryExpense repair maintenance", "siteManagement && protectedUnitOnSite && necessaryExpense && (repair || maintenance)", "限所列景区公园等管理单位应保障的必要支出", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["残疾人参观的陪护免票", "残疾人凭残疾人证免费进入对公众开放的公园、动物园、植物园、纪念馆、美术馆、展览馆、博物馆、体育场（馆）、文化活动中心、体育活动中心、文物古迹遗址、风景名胜区、自然保护区等参观游览。对盲人和重度肢体、智力、精神残疾人，允许一名陪护人员免费进入上述场所。", "eligibleHolder publicVenue blind severePhysical severeIntellectual severeMental oneCompanion", "eligibleHolder && publicVenue && (blind || severePhysical || severeIntellectual || severeMental) && oneCompanion", "限原文场所对公众开放、残疾人持证且申请一名陪护免费进入的情形", ["1100011", "1100101", "1101001", "1110001"], ["0100011", "1000011", "1100001", "1100010"]],
    ["处理品出厂销售的标识要求", "产品质量达不到规定标准，但仍有该类产品使用价值并符合安全卫生要求的，必须在产品或者其包装的明显部位标明\"处理品\"、\"次品\"或者\"等外品\"字样，方可以出厂或者销售。", "belowStandard usable meetsSafetyAndHygiene visible processed seconds offGrade", "belowStandard && usable && meetsSafetyAndHygiene && visible && (processed || seconds || offGrade)", "出厂销售前须在产品或包装明显部位载有明列字样之一，只核对本条列明的标识分支", ["1111001", "1111010", "1111100"], ["0111001", "1011001", "1101001", "1110001", "1111000"]],
    ["任命书的颁发范围", "常务委员会任免的人员，由常务委员会发出任免通知，对决定任命和任命的人员颁发任命书。", "standingCommitteeAction appointmentDecision appointment", "standingCommitteeAction && (appointmentDecision || appointment)", "只处理决定任命和任命人员的任命书，不将一般免职通知混作任命书", ["101", "110"], ["001", "100"]],
    ["基层供销合作社终止条件", "基层供销合作社因章程规定的解散事由出现、社员（代表）大会决议解散、因合并或者分立需要解散、依法被吊销营业执照或者被撤销等原因解散，依法完成清算、注销登记后终止。", "dissolved liquidationComplete deregistered", "dissolved && liquidationComplete && deregistered", "解散依据已合法成立，清算和注销登记须均已完成", ["111"], ["011", "101", "110"]],
    ["安葬办理的凭证", "公墓管理组织凭死亡证明书或火化通知书，办理安葬事宜。", "cemeteryAdministration deathCertificate cremationNotice", "cemeteryAdministration && (deathCertificate || cremationNotice)", "公墓管理组织凭两种凭证之一办理安葬事宜", ["101", "110"], ["001", "100"]],
    ["志愿服务重大风险的一般回避", "除确有必要的情形以外，志愿服务活动的组织者和志愿者一般应当避免安排和从事需要承担重大管理责任、经济责任或者具有较大人身伤害风险的服务活动。", "organizer volunteer strictlyNecessary majorManagementDuty economicLiability higherInjuryRisk", "(organizer || volunteer) && !strictlyNecessary && (majorManagementDuty || economicLiability || higherInjuryRisk)", "仅核对一般应避免安排和从事的活动，确有必要时不适用此分支", ["010001", "010010", "010100", "100001", "100010", "100100"], ["000001", "011001", "010000"]],
    ["河湖长总责与直接责任", "最高层级河湖长对责任河湖的管理和保护负总责，分级分段（片）河湖长对责任河湖管理和保护负直接责任。", "responsibleWaterbody topLevel overall sectionLevel direct", "responsibleWaterbody && ((topLevel && overall) || (sectionLevel && direct))", "按责任河湖和原文两类层级，判断所主张的责任类型是否对应", ["10011", "11100"], ["00011", "10100", "11000", "10001", "10010"]],
    ["人才市场双向选择的资料条件", "用人单位凭单位介绍信到人才市场中介组织登记，通过双向选择招聘人才。要求流动的人员凭居民身份证以及其他有关证明进入人才市场，通过双向选择落实用人单位。", "mutualChoice employer introductionLetter registered jobSeeker idCard otherProof", "mutualChoice && ((employer && introductionLetter && registered) || (jobSeeker && idCard && otherProof))", "核对用人单位凭介绍信登记和流动人员凭身份证及其他证明进入市场两种分支", ["1000111", "1111000"], ["0000111", "1011000", "1101000", "1110000", "1000011", "1000101", "1000110"]],
    ["经济困难标准的认定主体", "经济困难的标准，以省人民政府或者省人民政府授权的部门认定低收入人口的标准确定，并根据本省经济发展状况和法律援助工作需要实行动态调整。", "lowIncomeCriterion provincialGovernment authorizedDepartment", "lowIncomeCriterion && (provincialGovernment || authorizedDepartment)", "限省政府或其授权部门认定低收入人口的标准，动态调整另核", ["101", "110"], ["001", "100"]],
    ["学生欺凌可以认定的构成", "发生在学生之间，一方蓄意或者恶意通过肢体、语言及网络等手段实施欺压、侮辱，造成另一方人身伤害、财产损失或者精神损害的行为可以认定为学生欺凌，具体包括：（一）殴打、脚踢、掌掴、抓咬、推撞、拉扯等侵犯他人身体或者恐吓威胁他人；", "students intentional malicious oppression insult bodilyHarm propertyLoss mentalHarm", "students && (intentional || malicious) && (oppression || insult) && (bodilyHarm || propertyLoss || mentalHarm)", "行为与结果须有因果关系，仅判断可以认定的条件，不自动认定个案", ["10101001", "10101010", "10101100", "10110001", "10110010", "10110100", "11001001", "11001010", "11001100", "11010001", "11010010", "11010100"], ["00101001", "10001001", "10100001", "10101000"]],
    ["致残人员抚恤与优待", "对于残疾军人、因公致残人员以及其他为维护国家和人民利益致残人员实行特别保障，给予抚恤和优待。", "disabledVeteran disabilityOnDuty disabilityForPublicInterest", "disabledVeteran || disabilityOnDuty || disabilityForPublicInterest", "限原文列明的三类特别保障对象，具体抚恤待遇另核", ["001", "010", "100"], ["000"]],
    ["海关特殊监管区域管理类别", "自贸试验区海关特殊监管区域与境外之间的管理为一线管理，自贸试验区海关特殊监管区域与境内海关特殊监管区域外之间的管理为二线管理，按照\"一线放开、二线安全高效管住、区内流转自由\"的原则，建立与国际贸易发展需求相适应的监管模式。", "customsZone overseas lineOne domesticOutside lineTwo", "customsZone && ((overseas && lineOne) || (domesticOutside && lineTwo))", "往来另一端和对应管理类别按各自单一分类输入，只判断两种地域关系", ["10011", "11100"], ["00011", "10100", "11000", "10001", "10010"]],
    ["离开单位时的职务发明资料范围", "因终止、解除劳动关系或者其他原因离开单位的人员，在离开单位前，应当将已经完成或者正在进行的与职务发明创造有关的实验材料、试验记录、样品样机以及其他不宜对外公开的技术资料，交还单位并履行保密义务。", "leavingUnit completed ongoing employmentInvention", "leavingUnit && (completed || ongoing) && employmentInvention", "仅译离开单位前相关事项的范围，不涉及具体技术", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["不同广告媒介的可辨识提示", "广播电台等传播媒介发布的音频广告播放前应当有\"广告时段\"等语音提示，电视台、互联网、报刊等传播媒介发布的视频、图片、文字广告应当显著标明\"广告\"字样，以使消费者辨明其为广告。", "audio priorVoiceNotice video image textAd prominentWrittenLabel", "(audio && priorVoiceNotice) || ((video || image || textAd) && prominentWrittenLabel)", "音频须事前语音提示，视频图片文字须显著标明广告字样，按单一发布形式核对", ["000011", "000101", "001001", "110000"], ["010000", "100000", "000001", "000010"]],
    ["技术合同登记与不登记的分支", "技术合同登记机构对符合条件的技术合同予以登记，并出具技术合同登记证明；对不符合条件的不予登记，并说明理由。", "qualifies registered certificateIssued reasonGiven", "(qualifies && registered && certificateIssued) || (!qualifies && !registered && reasonGiven)", "同一机构就同一合同按是否符合条件，分别核对出具证明或说明理由", ["0001", "1110"], ["1001", "0101", "1100", "0000"]],
    ["宪法宣誓另行组织", "对因特殊原因未能参加宪法宣誓的人员，另行组织宣誓。", "missedOath causedBySpecialReason", "missedOath && causedBySpecialReason", "未能参加且缘于特殊原因时适用，外部核实因果关系", ["11"], ["01", "10"]],
    ["民族乡乡长资格", "民族乡的乡长由建立民族乡的少数民族公民担任。", "citizen belongsToFoundingMinority", "citizen && belongsToFoundingMinority", "仅核对应属于建立该民族乡的少数民族，不覆盖其他任职条件", ["11"], ["01", "10"]],
    ["私营企业工会人选与所有人回避", "私营企业工会主席、副主席人选与企业所有人有近亲属关系的应当回避。", "chairCandidate deputyCandidate closeRelativeOfOwner", "(chairCandidate || deputyCandidate) && closeRelativeOfOwner", "仅核对主席副主席人选与企业所有人的近亲属关系", ["011", "101"], ["001", "010"]],
    ["选举文字和人员配备", "选举工作中，应使用当地通用的民族文字并配备各民族的干部。", "electionWork usesLocalEthnicScript staffFromEthnicGroups", "electionWork && usesLocalEthnicScript && staffFromEthnicGroups", "同一选举工作须同时满足通用民族文字及人员配置要求", ["111"], ["011", "101", "110"]],
    ["限制处分的期间与权利范围", "登记机构在限制处分期限内，限制房屋权利人处分登记簿载明的权利。", "withinRestriction houseRightHolder rightRecorded", "withinRestriction && houseRightHolder && rightRecorded", "仅判断登记机构在限制处分期限内对应登记簿所载权利的限制分支", ["111"], ["011", "101", "110"]],
    ["自养事业的收入用途", "宗教活动场所可以依法兴办自养事业，其收入应当用于与本场所宗旨相符的活动。", "religiousVenue lawfulSelfSupport incomeFromBusiness consistentPurpose", "religiousVenue && lawfulSelfSupport && incomeFromBusiness && consistentPurpose", "只核对自养收入用于与本场所宗旨相符的活动", ["1111"], ["0111", "1011", "1101", "1110"]],
]
WELFARE_TESTS_KINDS={row[0] for row in WELFARE_TESTS_ITEMS}
KINDS.update(WELFARE_TESTS_KINDS)
WELFARE_TESTS_INTRO='''import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

'''
def welfare_tests_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,quote,fields,expr,*_ in WELFARE_TESTS_ITEMS:
        if src.startswith(quote) and src.count(quote)==1:
            return [label,quote,[len(fields.split()),len(quote)]]
def welfare_tests_render(tag,kind,quote):
    ((_,_,fields,expr,note,yes,no),)=[r for r in WELFARE_TESTS_ITEMS if r[0]==kind and r[1]==quote]
    name='appliesTo_'+tag
    def test(bits,answer):
        args=' '.join('true' if t=='1' else 'false' for t in bits)
        return f'{name} {args} = {answer}'
    lines=[test(bits,'true') for bits in yes]+[test(bits,'false') for bits in no]
    examples='\n'.join('example : '+line+' := by decide' for line in lines)
    return f'''-- {note}。
def {name} ({fields} : Bool) : Bool :=
  {expr}
theorem rule_{tag} : {lines[0]} ∧ {lines[len(yes)]} := by decide
{examples}'''

# 期限、金额及明确分类的输入和正反例。标题，引文，函数名，参数，判断式，范围说明，正例，反例。
RANGE_AND_TIME_ROWS = [
    # 条文补录38401 起
    ["配套工程水量调度年度的首尾", "配套工程水量调度年度为每年11月1日至次年10月31日。", "waterYear", "(openingYear openingMonth openingDay lastYear lastMonth lastDay : Nat)", "openingMonth == 11 && openingDay == 1 && lastYear == openingYear + 1 && lastMonth == 10 && lastDay == 31", "配套工程水量调度年度的首尾。按公历核对起始和次年终止日期。", ["2023 11 1 2024 10 31"], ["2023 11 1 2023 10 31", "2023 11 2 2024 10 31", "2023 11 1 2024 11 1"]],
    ["本办法以上以下含本数", "本办法所称以上、以下均包括本级、本数，所称县包括自治县、县级市和市辖区，所称乡包括民族乡和镇。", "inclusiveLevel", "(above : Bool) (value boundary : Nat)", "if above then decide (boundary ≤ value) else decide (value ≤ boundary)", "本办法以上以下含本数。真为以上，假为以下，只译数值口径。", ["true 10 10", "false 10 10"], ["true 9 10", "false 11 10"]],
    ["劳动合同期满终止时点", "劳动合同期满的终止时间，以劳动合同期限最后一天的24时为准。", "lastHour", "(termExpires : Bool) (lastDay recordedDay hour : Nat)", "termExpires && lastDay == recordedDay && hour == 24", "劳动合同期满终止时点。日期按日序号处理，二十四时沿用原条记法。", ["true 3 3 24"], ["true 3 3 23", "true 3 4 24", "false 3 3 24"]],
    ["未划非机动车道路段的分档距离", "在没有划设非机动车道的道路上，自行车、电动自行车应当在距离道路右侧边缘线向左1.5米的范围内行驶，人力三轮车、残疾人机动轮椅车应当在距离道路右侧边缘线向左2.2米的范围内行驶，畜力车应当在距离道路右侧边缘线向左2.6米的范围内行驶。", "rightEdge", "(noLane : Bool) (vehicle distanceCm : Nat)", "noLane && ((vehicle == 1 && decide (distanceCm ≤ 150)) || (vehicle == 2 && decide (distanceCm ≤ 220)) || (vehicle == 3 && decide (distanceCm ≤ 260)))", "未划非机动车道路段的分档距离。自右侧边缘线向左量厘米，类别一为自行车与电动自行车，二为人力三轮车与残疾人机动轮椅车，三为畜力车。", ["true 1 150", "true 2 220", "true 3 260"], ["true 1 151", "true 2 221", "true 3 261", "false 2 200"]],
    ["志愿服务日所处周次", "每年5月份最后一周为全省志愿服务活动宣传周，其中周六为全省志愿服务日。", "volunteerDay", "(lastWeek saturday : Bool) (month : Nat)", "month == 5 && lastWeek && saturday", "志愿服务日所处周次。输入是否属于当月最后一周与是否周六。", ["true true 5"], ["true false 5", "false true 5", "true true 6"]],
    ["单位职工人数与代表名额的四段区间", "职工代表人数由单位在下列幅度内确定：职工人数100人以上不足1000人的单位，职工代表人数30人以上200人以下；职工人数1000人以上不足5000人的单位，职工代表人数200人以上300人以下；职工人数5000人以上不足10000人的单位，职工代表人数300人以上400人以下；职工人数10000人以上的单位，职工代表人数400人以上500人以下。", "representatives", "(staff delegates : Nat)", "decide ((100 ≤ staff ∧ staff < 1000 ∧ 30 ≤ delegates ∧ delegates ≤ 200) ∨ (1000 ≤ staff ∧ staff < 5000 ∧ 200 ≤ delegates ∧ delegates ≤ 300) ∨ (5000 ≤ staff ∧ staff < 10000 ∧ 300 ≤ delegates ∧ delegates ≤ 400) ∨ (10000 ≤ staff ∧ 400 ≤ delegates ∧ delegates ≤ 500))", "单位职工人数与代表名额的四段区间。少于一百人的单位不在本条列明范围。", ["100 30", "999 200", "1000 200", "4999 300", "5000 300", "9999 400", "10000 500"], ["99 30", "1000 199", "5000 299", "10000 399", "10000 501"]],
    ["产权单位共同修缮责任", "凡属两个以上单位共有或同山共脊房产的修缮，是产权单位的共同责任，修缮费用合理负担。", "repairDuty", "(shared sameRidge : Bool) (owners : Nat)", "decide (2 ≤ owners) && (shared || sameRidge)", "产权单位共同修缮责任。限定两个以上单位共有或同山共脊的房产。", ["true false 2", "false true 2"], ["true false 1", "false false 3"]],
    ["工作日期限中法定节假日的排除", "本条例规定的期限以工作日计算，不含法定节假日。", "countDay", "(workday holiday : Bool) ", "workday && !holiday", "工作日期限中法定节假日的排除。按本条例适用日历给定两个属性。", ["true false"], ["false false", "true true"]],
    ["道路上方安设物净空", "在道路上方安设的牌匾、横幅、管、线等，其净空高度为：车行道不得低于五点五米，人行道不得低于四点五米。", "clearance", "(roadway : Bool) (decimetres : Nat)", "decide ((if roadway then 55 else 45) ≤ decimetres)", "道路上方安设物净空。真为车行道，假为人行道，按分米比较。", ["true 55", "false 45"], ["true 54", "false 44"]],
    ["超速比例与罚款分档", "驾驶机动车超过规定时速的，按以下规定处罚：\\（一）超过规定时速百分之十以上不到百分之二十的，处五十元罚款；在高速公路上的处一百元罚款；\\（二）超过规定时速百分之二十以上不到百分之五十的，处一百元罚款；在高速公路上的处二百元罚款；\\（三）超过规定时速百分之五十以上不到百分之一百的，处五百元罚款；在高速公路上的处一千元罚款；\\（四）超过规定时速百分之一百以上的，处二千元罚款。", "speedPenalty", "(expressway : Bool) (limit actual fine : Nat)", "decide (0 < limit ∧ 110 * limit ≤ 100 * actual) && fine == (if 100 * actual < 120 * limit then (if expressway then 100 else 50) else if 100 * actual < 150 * limit then (if expressway then 200 else 100) else if 100 * actual < 200 * limit then (if expressway then 1000 else 500) else 2000)", "超速比例与罚款分档。速度单位相同且限速为正，按元比较，低于百分之十不在本条分档内。", ["false 100 110 50", "true 100 119 100", "false 100 120 100", "true 100 150 1000", "false 100 199 500", "true 100 200 2000"], ["false 100 109 50", "true 100 120 100", "false 100 150 100", "true 100 200 1000"]],
    ["职工及企业费率调整边界", "企业按其全部职工月工资总额的百分之二十缴纳基本养老保险费，从1998年起每两年降低一个百分点，直至百分之十八。职工个人按其月工资总额的百分之五缴纳基本养老保险费，从1998年起每两年提高一个百分点，直至百分之八。", "pensionRate", "(employer : Bool) (steps percent : Nat)", "percent == (if employer then 20 - min steps 2 else 5 + min steps 3)", "职工及企业费率调整边界。真为企业，假为职工。输入从一九九八年起按每两年一次已生效的调整次数，不推定首次调整月份。", ["true 0 20", "true 1 19", "true 5 18", "false 0 5", "false 2 7", "false 4 8"], ["true 3 17", "false 4 9", "true 1 20"]],
    ["养老个人账户建立比例与两方来源", "企业职工基本养老保险个人账户按职工本人缴费基数的百分之十一建立，其中个人缴纳的基本养老保险费全部划入个人账户，其余从企业缴纳的基本养老保险费中划入。", "accountShare", "(base personal enterprise credited : Nat)", "decide (100 * credited = 11 * base ∧ credited = personal + enterprise)", "养老个人账户建立比例与两方来源。个人缴费全部转入，其余由企业负担，金额同单位。", ["1000 70 40 110", "1000 80 30 110"], ["1000 80 31 110", "1000 80 31 111"]],
    ["原标准工资全额计发的两层年资", "国家农业技术推广人员在县、乡两级直接从事农业技术推广工作满三十年（女性满二十五年），其中在乡（镇）（不含县级政府所在地的乡镇）直接从事农业技术推广工作满二十年（女性满十五年），退休时其退休金按退休前原标准工资的百分之百计发。", "pensionEligibility", "(eligibleWorker female : Bool) (service township : Nat)", "eligibleWorker && decide (township ≤ service ∧ (if female then 25 else 30) ≤ service ∧ (if female then 15 else 20) ≤ township)", "原标准工资全额计发的两层年资。限列明的国家农业技术推广人员，直接从事的县乡年数和其中排除县政府所在地后的乡镇年数分别核算。", ["true true 25 15", "true false 30 20"], ["true true 25 14", "true false 29 20", "true false 30 19", "false true 25 15"]],
    ["高速公路通车时移交的设施", "上跨高速公路的公路桥梁、下穿高速公路的道路、两公里以上收费站连接线，在高速公路通车之日起移交所在地县（市、区）人民政府确定的部门养护、管理。", "routeHandoff", "(overpass underpass tollConnector : Bool) (metres : Nat)", "overpass || underpass || (tollConnector && decide (2000 ≤ metres))", "高速公路通车时移交的设施。长度条件只作用于收费站连接线，其余两类限上跨公路桥梁与下穿道路。", ["true false false 100", "false true false 500", "false false true 2000"], ["false false true 1999", "false false false 2200"]],
    ["先期成立股份合作企业的过渡期", "本条例施行前登记成立的股份合作企业不具备本条例规定条件的，可继续保留，但应当在自本条例施行之日起两年内达到本条例规定的条件。", "transition", "(formedEarlier initiallyUnqualified : Bool) (monthsToMeet : Nat)", "formedEarlier && initiallyUnqualified && decide (monthsToMeet ≤ 24)", "先期成立股份合作企业的过渡期。自条例施行起按核实的整月计，核对两年内达到规定条件。", ["true true 24"], ["true true 25", "false true 23", "true false 24"]],
    ["选举日推迟时补登", "在投票选举日前，由选民小组对选民进行一次复查，如有迁入、迁出、死亡等应予补登或除名；如原定的选举日推迟，新增加的十八周岁选民，应予补登。", "newVoter", "(postponed newlyEligible : Bool) (age : Nat)", "postponed && newlyEligible && age == 18", "选举日推迟时补登。仅核对新增年满十八周岁选民分支。", ["true true 18"], ["true true 17", "false true 18", "true false 18"]],
    ["永久档案移交同级综合档案馆", "部门档案馆保存的永久档案,在本馆保存满三十年,应当向同级综合档案馆移交,国家另有规定的除外.", "permanentTransfer", "(departmentArchive permanent stateOverride : Bool) (years : Nat)", "departmentArchive && permanent && !stateOverride && decide (30 ≤ years)", "永久档案移交同级综合档案馆。按在本馆存满的年数比较，国家另有规定排除。", ["true true false 30", "true true false 31"], ["true true false 29", "true true true 30", "true false false 31"]],
    ["采伐限额管理的胸径与例外", "采伐胸高直径五厘米以上（含五厘米）所消耗的立木蓄积，纳入采伐限额管理范围。但农村居民采伐自留地和宅基地上个人所有的零星树木以及自留山上的薪炭林除外。", "fellingQuota", "(rural ownScatteredOnPlot fuelwoodOnOwnHill : Bool) (diameterMm : Nat)", "decide (50 ≤ diameterMm) && !(rural && (ownScatteredOnPlot || fuelwoodOnOwnHill))", "采伐限额管理的胸径与例外。胸高直径以毫米表示，第一例外限自留地或宅基地个人所有的零星树木，第二例外限自留山薪炭林。", ["false false false 50", "true false false 51"], ["false false false 49", "true true false 50", "true false true 60"]],
    ["上年职工月均工资基数", "本条例中全省上年度职工月平均工资按照全省城镇非私营单位在岗职工年平均工资除以十二为基数计算。", "monthlyBasis", "(rightPopulation : Bool) (annual monthly : Nat)", "rightPopulation && decide (annual = 12 * monthly)", "上年职工月均工资基数。限定全省城镇非私营单位在岗职工，按同一计价单位精确核对。", ["true 12000 1000"], ["true 12001 1000", "false 12000 1000"]],
    ["海域面积比较排除本数", "本条例所称海域面积的\"以上\"、\"以下\"，不包括本数。", "seaBoundary", "(above : Bool) (area boundary : Nat)", "if above then decide (boundary < area) else decide (area < boundary)", "海域面积比较排除本数。真为以上，假为以下，面积取相同单位。", ["true 11 10", "false 9 10"], ["true 10 10", "false 10 10"]],
    ["行政机关实施许可的期限", "本条例规定的行政机关实施行政许可的期限以工作日计算，不含法定节假日。", "licenseDay", "(administrativeLicense workday holiday : Bool) ", "administrativeLicense && workday && !holiday", "行政机关实施许可的期限。法定节假日排除在工作日计数之外。", ["true true false"], ["true false false", "true true true", "false true false"]],
    ["管道燃气设施保修期", "管道燃气设施安装验收合格后，保修期不低于二年。", "warranty", "(installationAccepted : Bool) (months : Nat)", "installationAccepted && decide (24 ≤ months)", "管道燃气设施保修期。安装验收合格后，按整月核对最低期限。", ["true 24", "true 25"], ["true 23", "false 24"]],
    ["建设用地规划许可自行失效", "建设用地规划许可证自核发之日起二年内，建设单位或者个人未取得建设工程规划许可证的，建设用地规划许可证自行失效。", "landPermitLapse", "(landPlanningPermit timelyProjectPermit : Bool) (fullYears : Nat)", "landPlanningPermit && decide (2 ≤ fullYears) && !timelyProjectPermit", "建设用地规划许可自行失效。自核发时起二年期已届满，期间未取得建设工程规划许可。", ["true false 2"], ["true false 1", "true true 2", "false false 2"]],
    ["伤残等级变化后定期待遇重核起点", "伤残等级有变化的，自劳动能力复查鉴定结论作出的次月起，根据重新确定的伤残等级，以工伤职工受伤时的本人工资为基数，重新核定工伤保险定期待遇，但一次性伤残补助金不再重新核发。", "injuryBenefits", "(gradeChanged oneOff : Bool) (decisionMonth firstMonth : Nat)", "gradeChanged && !oneOff && firstMonth == decisionMonth + 1", "伤残等级变化后定期待遇重核起点。月份按跨年连续序号，一次性伤残补助金排除。", ["true false 13 14"], ["true false 13 13", "true true 13 14", "false false 13 14"]],
    ["义务消防队队员资格", "义务消防队队员的条件是胜任消防工作、身体健康、十八岁至四十五周岁的男女公民。", "volunteerFirefighter", "(citizen fit qualified : Bool) (age : Nat)", "citizen && fit && qualified && decide (18 ≤ age ∧ age ≤ 45)", "义务消防队队员资格。按周岁比较两端，身体健康和胜任工作另行核定。", ["true true true 18", "true true true 45"], ["true true true 17", "true true true 46", "false true true 25", "true false true 25"]],
    ["教师子女师范院校或专业照顾录取", "在边远贫困地区任教满15年，在其他地区任教满20年的教师，其子女报考本省师范院校或者师范专业的，适当照顾录取；", "normalSchool", "(remote teacherChild provincialNormalTrack : Bool) (years : Nat)", "teacherChild && provincialNormalTrack && decide ((if remote then 15 else 20) ≤ years)", "教师子女师范院校或专业照顾录取。原文列举的边远贫困和其他地区分别计算任教年限，仅核本省师范报考。", ["true true true 15", "false true true 20"], ["true true true 14", "false true true 19", "true false true 15"]],
    ["园艺植物新品种保护年限", "经本省注册机关注册登记的园艺植物新品种的保护期限，自注册登记之日起，藤本植物、果树、观赏树木为5年，其他园艺植物为3年。", "varietyTerm", "(registered vine fruitTree ornamentalTree : Bool) (years : Nat)", "registered && years == (if vine || fruitTree || ornamentalTree then 5 else 3)", "园艺植物新品种保护年限。限本省登记且从登记日起计算，三类以外的其他园艺植物按三年。", ["true true false false 5", "true false true false 5", "true false false false 3"], ["true false false true 3", "true false false false 5", "false true false false 5"]],
    ["花卉新品种一般保护期", "经我省注册登记的花卉新品种，保护期限自登记之日起，草本花卉为5年，木本花卉为10年。我国加入的国际植物新品种保护公约的成员国已经授予品种权的品种，在我国尚未取得品种权，但已在我省注册登记的花卉新品种，保护期限参照该国相关规定予以确认。", "flowerProtection", "(registered foreignException woody : Bool) (years : Nat)", "registered && !foreignException && years == (if woody then 10 else 5)", "花卉新品种一般保护期。木本为真，草本为假，已核实境外授权参照例外时不适用本分支，自本省登记日起算。", ["true false true 10", "true false false 5"], ["true true true 10", "true false true 5", "false false false 5"]],
    ["报告一般时长", "向常务委员会全体会议作专项工作报告、执法检查报告和其他工作报告，时间一般不超过十分钟。", "reportLength", "(plenary listedReport : Bool) (seconds : Nat)", "plenary && listedReport && decide (seconds ≤ 600)", "报告一般时长。限向常委会全体会议作列明工作报告，按秒核对通常要求，不将超时直接认作违法。", ["true true 600"], ["true true 601", "false true 600"]],
    ["企业和个人信用信息披露渠道", "〔披露方式与期限〕企业信用信息通过公开、共享和查询的方式披露。个人信用信息不予公开和共享，只通过查询方式披露。", "disclosure", "(personal published shared queried : Bool) ", "if personal then !published && !shared && queried else published && shared && queried", "企业和个人信用信息披露渠道。按各渠道是否开放核对，不核验个案实际查询次数。", ["true false false true", "false true true true"], ["true true false true", "true false true true", "false false true true"]],
    ["两年有效期后的建设用地规划许可", "建设用地规划许可证的有效期限为二年。超过期限未取得土地使用权证的，建设用地规划许可证失效。", "expiredLand", "(periodExceeded hasLandCertificate : Bool) ", "periodExceeded && !hasLandCertificate", "两年有效期后的建设用地规划许可。输入已核实严格超过二年期限的事实和是否取得土地使用权证。", ["true false"], ["false false", "true true"]],
    ["同一统筹范围内流动的转移事项", "职工及城镇个体劳动者在同一统筹范围内流动的，只转移基本养老保险关系和个人账户档案，不转移基金。", "samePool", "(covered sameRegion insurance file fund : Bool) ", "covered && sameRegion && insurance && file && !fund", "同一统筹范围内流动的转移事项。限职工和城镇个体劳动者，关系与档案转移而基金不转移。", ["true true true true false"], ["true true true true true", "true true true false false", "true false true true false"]],
    ["代表约谈的联系条件", "省人大代表长期不联系群众，与固定联系人失去联系一年以上的，由原选举单位相关负责同志进行约谈，约谈后仍未积极联系群众的，劝其辞去省人大代表职务。", "interview", "(provincialDeputy prolongedAbsence : Bool) (months : Nat)", "provincialDeputy && prolongedAbsence && decide (12 ≤ months)", "代表约谈的联系条件。长期不联系群众且与固定联系人失联满一年，月份为整月。", ["true true 12"], ["true true 11", "true false 13"]],
    ["国有资产报告的基准年度", "国有资产报告按公历年度编制，以上年度1月1日至12月31日各类国有资产监督管理情况为基础。", "assetYear", "(reportYear baseYear startMD endMD : Nat)", "reportYear == baseYear + 1 && startMD == 101 && endMD == 1231", "国有资产报告的基准年度。公历年月日有效，月日按月乘一百加日表示。", ["2025 2024 101 1231"], ["2025 2025 101 1231", "2025 2024 102 1231"]],
    ["全民国防教育日的日历条件", "每年9月的第三个星期六为全民国防教育日。", "educationDay", "(saturday : Bool) (month ordinal : Nat)", "month == 9 && saturday && ordinal == 3", "全民国防教育日的日历条件。序数为该星期几在当月的第几次出现。", ["true 9 3"], ["true 9 2", "true 8 3", "false 9 3"]],
    ["市容环境卫生活动周", "每年九月的最后一周为自治区“市容环境卫生活动周”。", "sanitationWeek", "(lastWeek : Bool) (month : Nat)", "month == 9 && lastWeek", "市容环境卫生活动周。是否属于相应月份最后一周由日历事实给定。", ["true 9"], ["true 8", "false 9"]],
    ["公路试验检测委托冲突", "试验检测机构在公路建设工程项目的同一合同标段中，不得同时接受建设、监理、施工等两个以上单位的试验检测委托。试验检测人员不得同时在两个以上试验检测机构从业。", "overlap", "(sameContract simultaneous : Bool) (clientCount : Nat)", "sameContract && simultaneous && decide (2 ≤ clientCount)", "公路试验检测委托冲突。仅译机构同时接受同一合同标段多个不同单位委托的禁令，按不同委托单位计。", ["true true 2"], ["true true 1", "true false 2", "false true 3"]],
    ["本办法以上含本数而以下不含", "本办法所称\"以上\"包含本数，\"以下\"不包含本数。", "asymmetricLimit", "(above : Bool) (value bound : Nat)", "if above then decide (bound ≤ value) else decide (value < bound)", "本办法以上含本数而以下不含。真为以上，假为以下。", ["true 10 10", "false 9 10"], ["true 9 10", "false 10 10"]],
    # 条文补录39101 起
    ["机动车最高时速的道路类型", "机动车在同方向划设两条以上机动车道且未设定限速标志、标线的道路行驶的最高时速，在城市封闭的机动车专用道路为九十公里；在城市未封闭的机动车道路为六十公里；在公路为八十公里。", "roadSpeed", "(noLimitSignOrMark : Bool) (sameDirectionLanes roadType maximumKph : Nat)", "noLimitSignOrMark && decide (2 ≤ sameDirectionLanes) && ((roadType == 1 && maximumKph == 90) || (roadType == 2 && maximumKph == 60) || (roadType == 3 && maximumKph == 80))", "机动车最高时速的道路类型。依次为城市封闭机动车专用道路、城市未封闭机动车道路和公路，限同向车道数和标志标线条件均符合时。", ["true 2 1 90", "true 3 2 60", "true 2 3 80"], ["true 1 1 90", "false 2 2 60", "true 3 3 90"]],
    ["终身教育活动周", "每年教师节所在周为终身教育活动周。", "teacherWeek", "(eventYear teachersDayYear week teachersDayWeek : Nat)", "eventYear == teachersDayYear && week == teachersDayWeek", "终身教育活动周。教师节所在周按同一适用年历给定，不额外假设一周的起止日。", ["2024 2024 37 37"], ["2024 2024 37 36", "2024 2025 37 37"]],
    ["地方综合年鉴编印周期", "省、设区的市、县（市、区）三级地方志书每二十年左右编修一次。以县级以上行政区域名称冠名的地方综合年鉴按年度编辑出版。", "annualLocalBook", "(countyOrHigher areaNamed : Bool) (periodMonths : Nat)", "countyOrHigher && areaNamed && periodMonths == 12", "地方综合年鉴编印周期。限以县级以上行政区域名称冠名的综合年鉴，不将志书约二十年视作硬性期限。", ["true true 12"], ["true false 12", "true true 24", "false true 12"]],
    ["农业资源调查", "全省性的农业资源种类、数量、质量、分布及其性状的调查，每十年进行一次。区域性的调查周期可根据需要相应适当缩短。", "resourceSurvey", "(provinceWide localNeed : Bool) (periodYears : Nat)", "if provinceWide then periodYears == 10 else localNeed && decide (0 < periodYears ∧ periodYears < 10)", "农业资源调查。前一分支为全省调查的十年周期，后一分支只判断区域性调查按需缩短的情形，不排除区域沿用十年周期。", ["true false 10", "false true 9"], ["true true 9", "false false 9", "false true 11"]],
    ["代表名额相加", "不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表的名额，按照各级行政区域的不同代表名额基数和按照人口数增加的代表数相加的方法确定。", "delegateTotal", "(listedLevel : Bool) (baseCount populationIncrement total : Nat)", "listedLevel && total == baseCount + populationIncrement", "代表名额相加。仅限引文列明行政层级，基数和人口增额独立核定。", ["true 35 8 43"], ["true 35 8 35", "false 35 8 43"]],
    ["特定条号中的以上含本数", "本条例第一百四十一条、第一百四十二条所称的以上，包括本数。", "aboveInclusive", "(articleNumber amount boundary : Nat)", "(articleNumber == 141 || articleNumber == 142) && decide (boundary ≤ amount)", "特定条号中的以上含本数。其他条号不按此句推断。", ["141 5 5", "142 6 5"], ["142 4 5", "143 5 5"]],
    ["选民年龄截止和出生日期依据", "选民的年龄计算，以当地选举日为截止日。出生日期以居民身份证记载的时间为准；未办理居民身份证的，以户口簿记载的时间为准。", "electionDate", "(hasId : Bool) (pollDay ageCutoff idBirth householdBirth chosenBirth : Nat)", "pollDay == ageCutoff && chosenBirth == (if hasId then idBirth else householdBirth)", "选民年龄截止和出生日期依据。各日期按同一日序编码，无身份证时只取户口簿。", ["true 12 12 3 5 3", "false 12 12 3 5 5"], ["true 12 12 3 5 5", "false 12 11 3 5 5"]],
    ["水权交易占用的地域指标", "在水权交易期限内，转让方转让的水量占用本行政区域用水总量控制指标，受让方受让的水量不占用本行政区域用水总量控制指标。", "waterBudget", "(duringTrade transferor countsAgainstLocalLimit : Bool) ", "duringTrade && (transferor == countsAgainstLocalLimit)", "水权交易占用的地域指标。转让方真，受让方假，均比较本方所属区域的指标。", ["true true true", "true false false"], ["true false true", "true true false", "false true true"]],
    ["海关特殊监管区域的管理分类", "自贸试验区海关特殊监管区域与境外之间的管理为一线管理，海关特殊监管区域与境内区外之间的管理为二线管理，按照“一线放开”“二线安全高效管住”的原则，建立与国际贸易发展需求相适应的监管模式。", "tradeZones", "(specialZone overseas firstLine : Bool) ", "specialZone && (overseas == firstLine)", "海关特殊监管区域的管理分类。另一端限定境外或境内区外，真为境外和一线，假为境内区外和二线。", ["true true true", "true false false"], ["true false true", "true true false", "false true true"]],
    ["连续教育教学年限与退休金比例", "符合退休条件且连续从事教育教学工作满25年的女教师和满30年的男教师退休后，按100％的比例计发退休金。", "retiredTeachers", "(eligibleRetired female : Bool) (continuousYears rate : Nat)", "eligibleRetired && decide ((if female then 25 else 30) ≤ continuousYears) && rate == 100", "连续教育教学年限与退休金比例。须符合退休条件并已退休，按百分比输入。", ["true true 25 100", "true false 30 100"], ["true true 24 100", "true false 29 100", "true false 30 99", "false true 25 100"]],
    ["自贸区两类地域关系", "自贸试验区海关特殊监管区域与境外之间的管理为一线管理，海关特殊监管区域与境内区外之间的管理为二线管理。", "customsLine", "(specialZone abroad firstLine : Bool) ", "specialZone && (abroad == firstLine)", "自贸区两类地域关系。以海关特殊监管区域为一端，境外对应一线，境内区外对应二线，不涉及具体执行措施。", ["true true true", "true false false"], ["true false true", "true true false", "false true true"]],
    ["两类收费标准的核定依据", "行政性收费标准根据行政管理行为的合理开支制定。事业性收费标准根据合理耗费制定。", "chargingBasis", "(administrative basedOnSpending basedOnConsumption : Bool) ", "if administrative then basedOnSpending else basedOnConsumption", "两类收费标准的核定依据。行政性收费对应行政管理行为的合理开支，事业性收费对应合理耗费。", ["true true false", "false false true"], ["true false true", "false true false"]],
    ["按道路类别核对技术状况指数", "经营性收费公路经营期间，等级公路技术状况指数（MQI）应当保持七十以上、高速公路技术状况指数（MQI）应当保持八十以上。", "roadCondition", "(operatingTollRoad expressway : Bool) (mqi : Nat)", "operatingTollRoad && decide ((if expressway then 80 else 70) ≤ mqi)", "按道路类别核对技术状况指数。只限经营性收费公路经营期，假分支按原文等级公路的一般要求，指数输入为整数。", ["true true 80", "true false 70"], ["true true 79", "true false 69", "false false 75"]],
    ["地方综合年鉴一年一鉴", "以县级以上行政区域名称冠名的地方志书每二十年左右编修一次，公开出版。以县级以上行政区域名称冠名的地方综合年鉴实行一年一鉴，公开出版。", "yearbook", "(namedCountyOrHigher publicPublication : Bool) (annualIssues : Nat)", "namedCountyOrHigher && publicPublication && annualIssues == 1", "地方综合年鉴一年一鉴。以县级以上行政区域名称冠名，且公开出版。", ["true true 1"], ["true true 2", "true false 1", "false true 1"]],
    ["直通港澳自货自运厂车材料和期限", "企业凭行政许可审批机关批复通知书、直通港澳自货自运厂车审批表以及省公安部门规定的有关材料，半年内到省公安部门办理核发直通港澳自货自运厂车、驾驶员入出境批准通知书和车辆牌照等手续。", "carrierPapers", "(notice form otherMaterials provincialOffice : Bool) (months : Nat)", "notice && form && otherMaterials && provincialOffice && decide (months ≤ 6)", "直通港澳自货自运厂车材料和期限。批复通知书、审批表及规定材料需齐备，省公安部门办理，起点核实后按整月计。", ["true true true true 6"], ["true true true true 7", "true false true true 6", "true true true false 6"]],
    ["查获公告后的没收权限", "假冒伪劣商品被查获公告后，违法行为人自公告之日起满十五日不到监督管理部门接受处理的，监督管理部门可以将假冒伪劣商品连同涉案物品予以没收，但不免除违法行为人的其他法律责任。", "confiscation", "(announced noAppearance : Bool) (elapsedDays : Nat)", "announced && noAppearance && decide (15 ≤ elapsedDays)", "查获公告后的没收权限。公告日起满十五日仍未到监督管理部门接受处理时可以没收，其他法律责任不免。", ["true true 15"], ["true true 14", "false true 16", "true false 15"]],
    ["保留原养老金水平的日期界线", "1998年7月1日前（不含本日）已经离退休的被保险人，保持原养老金水平，统一按基础养老金和过渡性养老金调整。", "pensionOld", "(insured : Bool) (retirementDate : Nat)", "insured && decide (retirementDate < 19980701)", "保留原养老金水平的日期界线。离退休日期为有效的八位公历日期，明确排除当日。", ["true 19980630"], ["true 19980701", "true 19980702", "false 19980601"]],
    ["同一企业每股金额相等", "企业的资本划分为股份，每一股的金额相等。", "shareValue", "(sameCompany : Bool) (amountA amountB : Nat)", "sameCompany && amountA == amountB", "同一企业每股金额相等。任取该企业两股按同一计价单位比较。", ["true 100 100"], ["true 100 101", "false 100 100"]],
    ["道路两侧用地一般宽度", "本办法所称公路用地包括：公路两侧边沟以外不少于1米的用地；公路两侧无边沟的，为公路缘石外不少于5米的用地，有征地界线的，从其界线；", "roadLand", "(ditch specifiedBoundary : Bool) (widthCm : Nat)", "!specifiedBoundary && decide ((if ditch then 100 else 500) ≤ widthCm)", "道路两侧用地一般宽度。以厘米输入，自边沟外或无边沟时缘石外测算，本分支不处理有征地界线的情形。", ["true false 100", "false false 500"], ["false false 499", "true false 99", "false true 500"]],
    ["赔偿标准和项目配对", "因交通事故伤亡的经常居住地在城镇的农村居民，其残疾赔偿金、死亡赔偿金按城镇居民人均可支配收入标准计算，其被扶养人生活费按城镇居民人均消费性支出标准计算。", "compensationBasis", "(urbanResidence ruralResident crashInjuryOrDeath dependentExpense incomeBasis : Bool) ", "urbanResidence && ruralResident && crashInjuryOrDeath && (incomeBasis == !dependentExpense)", "赔偿标准和项目配对。被扶养人生活费按城镇人均消费性支出，另两项赔偿金按城镇人均可支配收入。", ["true true true false true", "true true true true false"], ["true true true false false", "true true true true true", "false true true true false"]],
    ["订立商品房买卖合同前收费的全额退还", "房地产经营者与房屋买受人订立商品房买卖合同前，以\"诚信金\"、\"排号费\"、\"预购订金\"等形式向买受人收取的费用，收取后买受人改变购买意愿的，经营者应当全额退还。", "refund", "(preContract changeOfMind coveredFee : Bool) (received returned : Nat)", "preContract && changeOfMind && coveredFee && received == returned", "订立商品房买卖合同前收费的全额退还。限收款后买受人改变购买意愿的情形。", ["true true true 120 120"], ["true true true 120 119", "false true true 120 120", "true false true 120 120"]],
    ["直接损失加前三年可得利益均值", "违反本条例第四十二条、第四十三条规定的经营者，对所造成损失的赔偿标准为消费者的直接损失和可得利益损失。直接损失包括已购买、使用农业生产资料和接受的农业生产技术服务的费用；可得利益按当地相同种植业、养殖业的相同情况前三年收入平均数计算。", "compensationLoss", "(coveredViolation comparable : Bool) (direct yearOne yearTwo yearThree total : Nat)", "coveredViolation && comparable && decide (3 * total = 3 * direct + yearOne + yearTwo + yearThree)", "直接损失加前三年可得利益均值。第四十二、四十三条适用及当地同业同情形另核，金额同单位，交叉相乘避免舍入。", ["true true 60 30 60 90 120"], ["true true 60 30 60 90 119", "true false 60 30 60 90 120"]],
    ["乡镇年度第一次会议通常时间", "乡、民族乡、镇人民代表大会每年第一次会议一般在第一季度举行，听取和审议乡、民族乡、镇人民政府工作报告、人民代表大会主席团工作报告，审查和批准本行政区域内的财政预算和预算执行情况的报告，监督本级预算的执行，审查和批准本级预算的调整方案，审查和批准本级决算，决定本行政区域内经济、文化事业和公共事业的建设计划和项目以及民政工作的实施计划，审议上一年代表意见建议办理情况的报告，进行选举等。", "firstQuarter", "(township firstMeeting : Bool) (month : Nat)", "township && firstMeeting && decide (1 ≤ month ∧ month ≤ 3)", "乡镇年度第一次会议通常时间。乡含民族乡，限第一季度的一般安排，不据此评价例外。", ["true true 1", "true true 3"], ["true true 4", "false true 3", "true false 3"]],
    ["捕捞许可证期限", "渔业捕捞许可证种类及使用时间分别为：临时捕捞许可证，有效期为1年；捕捞许可证，有效期为3年，每年审核一次；专项（特许）捕捞许可证，按审批时限使用。", "fishingTerm", "(permitClass approvalYears years : Nat)", "(permitClass == 1 && years == 1) || (permitClass == 2 && years == 3) || (permitClass == 3 && approvalYears == years)", "捕捞许可证期限。类别一临时、二普通、三专项特许，专项只核对整年审批期限，年度审核另计。", ["1 8 1", "2 2 3", "3 4 4"], ["1 3 3", "2 1 1", "3 4 3"]],
    ["列明规划的一般期限", "区域性城镇体系规划、城乡一体化建设规划、城市总体规划、镇总体规划的期限一般为二十年。", "planningYears", "(listedPlan : Bool) (years : Nat)", "listedPlan && years == 20", "列明规划的一般期限。限区域性城镇体系、城乡一体化建设、城市总体或镇总体规划，例外另核。", ["true 20"], ["true 19", "true 21", "false 20"]],
    ["未划车道路面右侧边缘线距离", "道路没有划分机动车道、非机动车道、人行道的，机动车在道路中间通行，非机动车、行人在道路两侧通行。路面宽度7米以上的，从道路右侧边缘线算起，行人在1米的范围内通行，自行车、电动自行车在1.5米的范围内通行，三轮车、残疾人机动轮椅车在2.2米的范围内通行，畜力车在2.6米的范围内通行。", "edgeLimits", "(undivided : Bool) (widthCm category distanceCm : Nat)", "undivided && decide (700 ≤ widthCm) && ((category == 1 && decide (distanceCm ≤ 100)) || (category == 2 && decide (distanceCm ≤ 150)) || (category == 3 && decide (distanceCm ≤ 220)) || (category == 4 && decide (distanceCm ≤ 260)))", "未划车道路面右侧边缘线距离。按厘米输入，依次为行人、自行车与电动自行车、三轮车与残疾人机动轮椅车、畜力车。", ["true 700 1 100", "true 701 2 150", "true 700 3 220", "true 700 4 260"], ["true 699 1 90", "true 700 2 151", "true 700 3 221", "true 700 4 261"]],
    ["分割后的承包期限", "承包方分户或者离婚需要对原承包地进行分割承包的，分户各方或者离婚双方可分别与发包方重新签订书面承包合同，并申请换发农村土地承包经营权证、草原使用权证或者林权证。分割后的承包期限为家庭承包的剩余期限。", "splitTerm", "(splitRequired householdSplit divorce : Bool) (remaining term : Nat)", "splitRequired && (householdSplit || divorce) && remaining == term", "分割后的承包期限。分户或离婚需分割的原家庭承包，使用同一时间单位比较剩余期限。", ["true true false 9 9", "true false true 12 12"], ["true true false 9 10", "true false false 9 9"]],
    ["规划三阶段证照自行失效", "建设单位或者个人取得建设项目选址意见书后，在二年内未取得建设用地规划许可证的，建设项目选址意见书自行失效；取得建设用地规划许可证后，在二年内未取得建设工程规划许可证的，建设用地规划许可证自行失效；取得建设工程规划许可证后，在一年内未取得建筑工程施工许可证的，建设工程规划许可证自行失效。", "permitExpiry", "(obtainedNextInTime : Bool) (stage elapsedYears : Nat)", "!obtainedNextInTime && ((stage == 1 && decide (2 ≤ elapsedYears)) || (stage == 2 && decide (2 ≤ elapsedYears)) || (stage == 3 && decide (1 ≤ elapsedYears)))", "规划三阶段证照自行失效。依次从取得选址意见书、用地规划许可、工程规划许可起算，下一证分别为用地、工程规划、施工许可，按完整届满年数。", ["false 1 2", "false 2 2", "false 3 1"], ["false 1 1", "false 2 1", "false 3 0", "true 3 1"]],
    ["乡村建设规划许可的失效", "建设单位或者个人取得乡村建设规划许可证后，在二年内未办理用地审批手续和开工手续的，乡村建设规划许可证自行失效。", "ruralLapse", "(permit landApproval startedFormalities : Bool) (years : Nat)", "permit && decide (2 ≤ years) && !landApproval && !startedFormalities", "乡村建设规划许可的失效。只译取得后两年届满时两项手续均未办理的明确分支，单项缺失不在此判断。", ["true false false 2"], ["true false false 1", "true true false 2", "true false true 2"]],
    ["引黄古灌区遗产的定义", "本条例所称引黄古灌区世界灌溉工程遗产（以下简称引黄古灌区遗产），是指传承延续历史一百年以上，由国际灌溉排水委员会列入《世界灌溉工程遗产名录》的\"宁夏引黄古灌区\"灌溉工程遗产，包括：（一）在用类古灌溉工程：仍然发挥灌溉功能的秦渠、汉渠、东干渠、西干渠、唐徕渠、汉延渠、惠农渠、大清渠、泰民渠、七星渠、跃进渠、美利渠、羚羊寿渠、羚羊角渠等古渠干渠及其支渠渠道以及水闸、涵洞、渡槽、水车等古灌溉工程；", "historicIrrigation", "(ningxiaNamed listed : Bool) (years : Nat)", "ningxiaNamed && listed && decide (100 ≤ years)", "引黄古灌区遗产的定义。项目名称、由国际灌溉排水委员会列入指定名录及传承年数需同时核对。", ["true true 100"], ["true true 99", "true false 100", "false true 100"]],
    # 条文补录39401 起
    ["农民个人自用剩余常规种子的当地交易", "农民个人自繁自用的常规种子有剩余的，可以在当地集贸市场上出售、串换，不需要办理种子生产经营许可证，可以不附标签和使用说明，但其出售、串换的种子数量不应超过其家庭承包土地的年度用种量。", "marketSurplus", "(individualFarmer surplusForOwnUse localMarket : Bool) (annualNeed traded : Nat)", "individualFarmer && surplusForOwnUse && localMarket && decide (traded ≤ annualNeed)", "农民个人自用剩余常规种子的当地交易。限当地集贸市场出售或串换，按相同单位比较交易量与家庭承包土地年度用种量。", ["true true true 100 100", "true true true 100 10"], ["true true true 100 101", "true true false 100 10", "false true true 100 99"]],
    ["临时海域使用证适用范围", "在本省管辖海域内持续使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。", "temporaryUse", "(provincialWaters exclusiveActivity majorImpactPossible : Bool) (months : Nat)", "provincialWaters && exclusiveActivity && majorImpactPossible && decide (months < 3)", "临时海域使用证适用范围。仅核对管辖地域内持续使用的整月时长及排他性，可能产生原条所列重大影响作为外部事实。", ["true true true 2"], ["true true true 3", "false true true 2", "true false true 1", "true true false 2"]],
    ["国家出资勘查的探矿权申请人", "勘查项目出资人是探矿权申请人。国家出资勘查的，国家委托的勘查单位是探矿权申请人；", "stateExploration", "(stateFunded stateDelegate : Bool) ", "stateFunded && stateDelegate", "国家出资勘查的探矿权申请人。只核对国家出资且指定申请人为国家委托的勘查单位这一分支。", ["true true"], ["false true", "true false"]],
    ["健康证明的持有方式", "从事接触直接入口食品工作的食品生产经营人员、送餐人员，以及从事直接接触食品相关产品和餐具、饮具集中消毒的生产人员应当每年进行健康检查，取得健康证明后方可上岗工作，健康证明应当随身携带或者存放在生产经营场所。", "foodCertificate", "(covered annuallyChecked certificate carried onSite : Bool) ", "covered && annuallyChecked && certificate && (carried || onSite)", "健康证明的持有方式。主体按本条人员范围核定，逐年检查且上岗前获证后可随身携带或保存在经营场所。", ["true true true true false", "true true true false true"], ["true true true false false", "true false true true false", "true true false false true"]],
    ["集体公共事业用地归属", "一九八七年一月一日以前，乡（镇）村公共设施、公益事业使用农民集体所有的土地，乡（镇）办属于乡（镇）农民集体所有，村办属于村农民集体所有。", "ruralTitle", "(preCutoff collectiveLand publicUse townshipRun townshipTitle : Bool) ", "preCutoff && collectiveLand && publicUse && (townshipRun == townshipTitle)", "集体公共事业用地归属。一九八七年元旦以前的适用条件已核实，乡镇办对应乡镇农民集体，村办对应村农民集体。", ["true true true true true", "true true true false false"], ["true true true true false", "false true true false false", "true false true true true"]],
    ["重复批准使用土地的确权参考", "1987年1月《中华人民共和国土地管理法》施行前重复批准使用的土地，可在批准范围内按目前实际用地情况确定使用权。", "repeatApproval", "(beforeLaw repeatedApproval withinRange actualUse : Bool) ", "beforeLaw && repeatedApproval && withinRange && actualUse", "重复批准使用土地的确权参考。适用原文一九八七年土地管理法施行前情形，依据实际用地情况可在批准范围内确定。", ["true true true true"], ["true true false true", "false true true true", "true true true false"]],
    ["个人养老保险费税前扣除", "单位缴纳养老保险费按财税法规规定列支。个人缴纳养老保险费在征收个人所得税前扣缴。", "pensionTax", "(individual deductionBeforeIncomeTax : Bool) ", "individual && deductionBeforeIncomeTax", "个人养老保险费税前扣除。仅核对个人缴费与所得税前扣除处理，不涉及单位缴费科目。", ["true true"], ["false true", "true false"]],
    ["新增高耗能项目限制", "对能源消费增量超过所在地能源消费控制目标、节能考核结果未完成和未按期完成淘汰落后产能目标的地区，限制新上高耗能项目。", "energyProject", "(regionAsListed newHighEnergyProject : Bool) ", "regionAsListed && newHighEnergyProject", "新增高耗能项目限制。地区是否符合原文列明的考核与目标条件整体另核，不扩张到全部项目。", ["true true"], ["false true", "true false"]],
    ["全省国防教育月", "每年11月为\"全省国防教育月\"。", "educationMonth", "(provinceWide : Bool) (month : Nat)", "provinceWide && month == 11", "全省国防教育月。以公历有效月份核对全省活动范围。", ["true 11"], ["true 10", "false 11"]],
    ["初次任教的试用期限", "取得教师资格的人员首次任教时，要有一年的试用期。", "teacherProbation", "(qualified firstTeaching : Bool) (months : Nat)", "qualified && firstTeaching && months == 12", "初次任教的试用期限。仅限已取得教师资格且首次任教，按整月核对一年。", ["true true 12"], ["true true 11", "true true 13", "true false 12"]],
    ["同方向多车道分道规定", "在道路同方向划有二条以上机动车道的，大型载客汽车、载货汽车、摩托车、轮式自行机械车在右侧车道行驶，其他客车在左侧车道行驶，但超越前方车辆时除外。", "laneRule", "(overtaking rightGroup onRight : Bool) (lanes : Nat)", "!overtaking && decide (2 ≤ lanes) && (rightGroup == onRight)", "同方向多车道分道规定。真组为大型载客汽车、载货汽车、摩托车、轮式自行机械车，假组限其他客车。只取左右车道，排除超车。", ["false true true 2", "false false false 3"], ["false false true 2", "false true false 2", "true true true 3", "false true true 1"]],
]
RANGE_AND_TIME_KINDS={row[0] for row in RANGE_AND_TIME_ROWS}
KINDS.update(RANGE_AND_TIME_KINDS)
RANGE_AND_TIME_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
def range_and_time_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for label,q,*_ in RANGE_AND_TIME_ROWS:
        if src.startswith(q) and src.count(q)==1:return [label,q,[len(q)]]
def range_and_time_render(tag,kind,quote):
    ((label,q,name,fields,expr,note,yes,no),)=[x for x in RANGE_AND_TIME_ROWS if x[0]==kind and x[1]==quote]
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
    if kind in RANGE_AND_TIME_KINDS:return range_and_time_render(tag,kind,quote)
    if kind in WELFARE_TESTS_KINDS:return welfare_tests_render(tag,kind,quote)
    if kind in REGIONAL_COOP_KINDS:return regional_coop_render(tag,kind,quote)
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

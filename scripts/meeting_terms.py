"""每届名义年数与两次会议划定的时间段。"""
import hashlib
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
    # 条文补录40101 起
    ["公共服务、行业职责与地方适用事项", "对于经国家筛选发布的中医治疗优势病种，实施按照病种付费，合理确定付费标准，中医医院、中西医结合医院实行与同级综合医院相同的病种医保支付标准。", "中医医院 中西医结合医院", "同级综合医院", "仅核对国家筛选发布的优势病种医保支付标准的参照医院"],
    ["公共服务、行业职责与地方适用事项", "国防教育的工作成绩，应当作为创建双拥模范城（县）的考核内容。", "国防教育的工作成绩", "双拥模范城（县）", "创建考核应纳入的内容与对应荣誉"],
    ["公共服务、行业职责与地方适用事项", "围产期保健主要内容包括：优生优育指导、孕前保健、孕期保健、分娩期保健、产褥期保健、产后康复以及影响妇女健康的主要疾病预防与干预。", "围产期保健", "优生优育指导 孕前保健 孕期保健 分娩期保健 产褥期保健 产后康复", "保健主要内容中的指导与阶段"],
    ["公共服务、行业职责与地方适用事项", "支持苏台两地红十字组织在灾难救助、两岸同胞寻亲、造血干细胞捐献等方面开展交流合作。", "苏台两地红十字组织", "灾难救助 两岸同胞寻亲 造血干细胞捐献", "支持交流合作的事项，不涉及待遇"],
    ["公共服务、行业职责与地方适用事项", "设区的市、县（市）人民政府确定的部门对运输企业、非道路移动机械的使用单位使用不符合有关标准的燃料、发动机油、氮氧化物还原剂、燃料和润滑油添加剂以及其他添加剂等行为开展监督检查。", "运输企业 非道路移动机械的使用单位", "燃料 发动机油 氮氧化物还原剂 燃料和润滑油添加剂", "地方政府确定的部门监督上述主体使用不达标产品的行为"],
    ["公共服务、行业职责与地方适用事项", "林业经营者、管理者是林业有害生物防治的直接责任人，在政府支持引导下，对其所有或者经营管理的林业植物及其产品做好林业有害生物防治。", "林业经营者 管理者", "林业植物 产品", "限其所有或经营管理的对象与防治直接责任人"],
    ["公共服务、行业职责与地方适用事项", "鼓励和支持生物防治技术的研发、引进、推广和使用，加大对生物防治的扶持力度。", "生物防治技术", "研发 引进 推广 使用", "鼓励支持的政策环节"],
    ["公共服务、行业职责与地方适用事项", "卫生健康（疾病预防控制）部门对集中式供水单位、二次供水设施管理单位开展卫生监督，应当检查水质净化、水处理设施设备运转、消毒等情况，查阅卫生许可、水质自检、从业人员健康检查和培训等资料，按照规定抽检出厂水、二次供水、末梢水水质状况。", "集中式供水单位 二次供水设施管理单位", "卫生许可 水质自检 从业人员健康检查和培训", "卫生监督中须查阅的资料"],
    ["公共服务、行业职责与地方适用事项", "本省建立省、市、县三级并向乡镇延伸的职业病防治技术支撑体系，加强基础设施、人才队伍和学科建设，提升职业病监测评估、工程防护、诊断救治和康复等技术支撑能力。", "省 市 县", "职业病防治技术支撑体系", "体系覆盖的三级，乡镇作为延伸另列"],
    ["公共服务、行业职责与地方适用事项", "本条例第十五条第二款、第二十条第二款第四项、第二十一条、第二十三条、第二十五条、第二十六条第一项至第五项的规定，适用于快递业务。", "第十五条第二款 第二十条第二款第四项 第二十一条 第二十三条 第二十五条 第二十六条第一项至第五项", "快递业务", "逐项核对适用于快递业务的条款"],
    ["公共服务、行业职责与地方适用事项", "野生动物保护坚持人与自然和谐发展、保持生物多样性和维护自然生态平衡的原则，实行加强资源保护、积极人工繁育、鼓励科学研究和合理开发利用的方针。", "野生动物保护", "人与自然和谐发展 保持生物多样性 维护自然生态平衡", "应坚持的基本原则"],
    ["公共服务、行业职责与地方适用事项", "本省依托大数据资源平台建立安全、规范的预防未成年人犯罪信息管理系统，对预防未成年人犯罪相关信息依法实现数据共享、分析、研判与应用。", "预防未成年人犯罪相关信息", "共享 分析 研判 应用", "平台依法进行的信息处理事项"],
    ["公共服务、行业职责与地方适用事项", "高速公路消防救援队作为消防力量体系的重要组成部分，参加高速公路火灾扑救与应急救援工作，根据需要参与防火巡查、消防安全宣传教育以及应急救援相关的其他工作。", "高速公路消防救援队", "火灾扑救 应急救援", "仅限参加高速公路相关工作的职责"],
    ["公共服务、行业职责与地方适用事项", "鼓励畜禽养殖场、畜禽屠宰场、酿造厂等采用沼气技术开发利用畜禽粪便以及其他废弃物的生物质能，改善农业和农村生态环境。", "畜禽养殖场 畜禽屠宰场 酿造厂", "沼气技术", "鼓励采用该技术开发废弃物生物质能"],
    ["公共服务、行业职责与地方适用事项", "代表根据安排，围绕经济社会发展和关系人民群众切身利益、社会关注的重大问题开展专题调研。", "代表", "经济社会发展 关系人民群众切身利益 社会关注", "按安排开展专题调研的重大问题方向"],
    ["公共服务、行业职责与地方适用事项", "职工伤亡事故的报告、调查和处理，依照国务院《企业职工伤亡事故报告和处理规定》和省有关规定办理；", "职工伤亡事故", "报告 调查 处理", "普通事故三类程序适用文中所列国务院及省有关规定"],
    ["公共服务、行业职责与地方适用事项", "保卫祖国、抵抗侵略是每个公民的神圣职责。", "每个公民", "保卫祖国 抵抗侵略", "首句明列职责"],
    ["公共服务、行业职责与地方适用事项", "对曹娥江流域上游地区和饮用水源保护区，根据生态功能保护及环境质量改善情况实行生态保护补偿，具体补偿标准和补偿办法按照省和绍兴市有关规定执行。", "曹娥江流域上游地区 饮用水源保护区", "生态功能保护 环境质量改善", "生态补偿考虑的区域与因素"],
    ["公共服务、行业职责与地方适用事项", "本省引进和培育专业高效的第三方服务机构，为企业提供绿色供应链评价、碳管理、合同能源管理、合同节水管理、环境污染第三方治理和以环境治理效果为导向的环境托管等服务。", "第三方服务机构", "绿色供应链评价 碳管理 合同能源管理 合同节水管理 环境污染第三方治理", "为企业提供的服务"],
    ["公共服务、行业职责与地方适用事项", "国防教育是建设和巩固国防的基础，是增强民族凝聚力、提高全民素质的重要途径。", "国防教育", "增强民族凝聚力 提高全民素质", "教育被定位为实现所列目标的重要途径"],
    ["公共服务、行业职责与地方适用事项", "根据国家产业政策，严格控制新建、改建、扩建钢铁、水泥、平板玻璃、化学合成制药、有色金属冶炼、化工等工业项目。", "新建 改建 扩建", "钢铁 水泥 平板玻璃 化学合成制药 有色金属冶炼 化工", "根据国家产业政策严格控制的项目，非一概禁止"],
    ["公共服务、行业职责与地方适用事项", "在矿山、金属冶炼、建筑施工、运输单位，危险物品生产、经营、储存、装卸单位等高危行业以及其他行业的危险岗位，建立并实施班组内部安全互联互保、班组岗位描述、岗位风险辨识管控、管理人员对班组风险审核、岗位操作前手指口述、作业现场操作前风险确认等制度。", "矿山 金属冶炼 建筑施工 运输单位", "班组内部安全互联互保 班组岗位描述", "部分高危行业须建立实施的班组制度"],
    ["公共服务、行业职责与地方适用事项", "依照法律服兵役和参加民兵组织是公民的光荣义务。", "公民", "服兵役 参加民兵组织", "依法履行的公民义务"],
    ["公共服务、行业职责与地方适用事项", "本条例具体应用中的问题由河北省军区负责解释。", "河北省军区", "本条例具体应用中的问题", "负责解释的机关和范围"],
    ["公共服务、行业职责与地方适用事项", "本省通过多种形式开展国家安全法治宣传教育，增强全民国家安全意识。", "国家安全法治宣传教育", "增强全民国家安全意识", "本省开展普法的目的"],
    ["公共服务、行业职责与地方适用事项", "育种创新坚持市场导向、政府推动、科技引领、企业主导、产学研结合，构建梯次分明、分工协作、适度竞争的创新体系，以高产优质、抗逆广适为方向，创新提升优势品种，着力培育特色品种，依法依规有序推进生物育种产业化应用。", "育种创新", "市场导向 政府推动 科技引领 企业主导 产学研结合", "产业创新原则"],
    ["公共服务、行业职责与地方适用事项", "鼓励种子企业与科研院所及高等院校构建技术研发平台，开展主要粮食作物、重要经济作物和本地优势特色作物育种攻关，建立以市场为导向、利益共享、风险共担的产学研相结合的种业技术创新体系。", "种子企业", "科研院所 高等院校", "鼓励合作构建研发平台的主体"],
    ["公共服务、行业职责与地方适用事项", "矿山、危险化学品、金属冶炼、建筑施工、运输、消防、特种设备等行业、领域的生产经营单位，实行主要负责人安全生产承诺制度。", "矿山 危险化学品 金属冶炼 建筑施工 运输 消防 特种设备", "主要负责人安全生产承诺制度", "相应行业领域的生产经营单位实行的制度"],
    ["公共服务、行业职责与地方适用事项", "为实施《中华人民共和国人民防空法》（以下简称人民防空法），结合本省实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "本省办法明示实施的上位法"],
    # 条文补录40301 起
    ["地方行政主体、公共职责与适用对象", "为了实施《中华人民共和国国防动员法》，结合本省实际，制定本办法。", "本办法", "中华人民共和国国防动员法", "本省制定办法明示实施的上位法"],
    ["地方行政主体、公共职责与适用对象", "为实施《中华人民共和国国防教育法》，结合本省实际，制定本办法。", "本办法", "中华人民共和国国防教育法", "本省制定办法明示实施的上位法"],
    ["地方行政主体、公共职责与适用对象", "严禁捕捞、贩卖大鲵等国家规定禁止捕捞的珍贵水生野生动物。", "大鲵", "捕捞 贩卖", "所列禁止捕捞的珍贵水生野生动物对应的两项禁令"],
    ["地方行政主体、公共职责与适用对象", "技术贸易活动可通过常设技术市场、技术交易会、招标会、洽谈会、科技集市等多种形式进行。", "技术贸易活动", "常设技术市场 技术交易会 招标会 洽谈会 科技集市", "可选择的交易组织形式"],
    ["地方行政主体、公共职责与适用对象", "整沟治理中因生态修复工程产生的土石料以及原地遗留土石料，河道疏浚产生的淤泥、泥沙，优质表土和乡土植物，优先用于本修复工程。", "原地遗留土石料 淤泥 泥沙 优质表土 乡土植物", "本修复工程", "整沟治理中优先利用去向，淤泥泥沙限河道疏浚产生"],
    ["地方行政主体、公共职责与适用对象", "公安、国家安全、国土资源、环境保护、住房和城乡建设、城乡规划、工商行政管理、质量技术监督、新闻出版广电、通信管理等有关部门和海关按照规定职责，协助做好无线电监督管理的有关工作。", "国土资源 环境保护 住房和城乡建设 城乡规划 新闻出版广电 通信管理 海关", "无线电监督管理", "按规定职责协助的部分部门"],
    ["地方行政主体、公共职责与适用对象", "水工程管理单位按批准的计划进行洪水调度、防洪抢险。", "水工程管理单位", "洪水调度 防洪抢险", "首句按批准计划执行的事项"],
    ["地方行政主体、公共职责与适用对象", "恢复汾河流域水域和湿地，在确保防洪安全的前提下，增强河道及其两侧调蓄水功能，科学利用洪水资源。", "水域 湿地", "汾河流域", "该流域明确恢复的生态对象"],
    ["地方行政主体、公共职责与适用对象", "[燃煤发电企业应当对锅炉、汽轮机冷端等余热资源进行综合利用。", "燃煤发电企业", "锅炉 汽轮机冷端", "企业应当综合利用的余热来源"],
    ["地方行政主体、公共职责与适用对象", "科协应协同学校及有关单位在青少年中开展适合其特点的科学技术活动，提高青少年科学技术素质，培养科学技术事业的后备人才。", "科协", "学校 有关单位", "开展青少年科技活动的协作对象"],
    ["地方行政主体、公共职责与适用对象", "公安、民政、交通运输、海关、铁路、民航、邮政等部门和单位，应当为无偿献血、遗体和人体器官、角膜等组织捐献和造血干细胞捐献的转运提供绿色快捷通道，确保高效畅通。", "民政 交通运输 海关 铁路 民航 邮政", "绿色快捷通道", "对本条所列转运应提供的便利"],
    ["地方行政主体、公共职责与适用对象", "宣誓誓词如下：我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强、民主、文明、和谐的社会主义国家努力奋斗！", "宣誓誓词", "维护宪法权威 履行法定职责 恪尽职守 廉洁奉公 接受人民监督", "核对誓词中的承诺事项"],
    ["地方行政主体、公共职责与适用对象", "高等医学院校中医药毕业生到边远地区、乡村振兴重点帮扶旗县以及苏木乡镇卫生事业单位工作，在转正定级和确定工资、津贴时给予特殊待遇。", "边远地区 乡村振兴重点帮扶旗县 苏木乡镇", "转正定级 工资 津贴", "限高等医学院校中医药毕业生到相应卫生事业单位工作后给予特殊待遇的事项"],
    ["地方行政主体、公共职责与适用对象", "乌兰牧骑是面向基层、面向群众，具备先进性、群众性、民族性、时代性、示范性，队伍短小精干、队员一专多能、节目小型多样的文艺工作队。", "乌兰牧骑", "先进性 群众性 民族性 时代性 示范性", "文艺工作队的法定特征"],
    ["地方行政主体、公共职责与适用对象", "议案审查委员会在大会期间设办公室，在大会秘书处的领导下为议案审查委员会提供服务，承办具体事务。", "办公室", "提供服务 承办具体事务", "议案审查委员会在大会期间所设机构的任务"],
    ["地方行政主体、公共职责与适用对象", "代表提出议案以及参加议案审议工作情况记入代表履职情况。", "提出议案 参加议案审议", "代表履职情况", "应当记入的两种履职活动"],
    ["地方行政主体、公共职责与适用对象", "常务委员会举行会议的时候，自治区主席或者副主席、监察委员会主任或者副主任、高级人民法院院长或者副院长、人民检察院检察长或者副检察长和有关机关、部门负责人，列席会议。", "自治区主席 副主席 监察委员会主任 副主任 高级人民法院院长 副院长 人民检察院检察长 副检察长", "列席会议", "核对常委会会议列席职务，副职限对应机关，正副职为选择关系"],
    ["地方行政主体、公共职责与适用对象", "自治区集中力量开展重点地区规模化防沙治沙，全力打好“三北”工程攻坚战，因地制宜、因害设防、分类施策，坚决打好黄河“几字弯”攻坚战、科尔沁和浑善达克两大沙地歼灭战，配合打好河西走廊—塔克拉玛干沙漠边缘阻击战。", "自治区", "因地制宜 因害设防 分类施策", "规模化防沙治沙工作原则"],
    ["地方行政主体、公共职责与适用对象", "对克山病、大骨节病的病区采取优化种植结构、改善居住条件、提高婴幼儿营养水平等综合性预防措施。", "克山病 大骨节病", "优化种植结构 改善居住条件 提高婴幼儿营养水平", "病区综合预防政策事项"],
    ["地方行政主体、公共职责与适用对象", "城镇基本医疗保险在盟市级统筹的基础上，逐步实现自治区级统筹。", "盟市级统筹", "自治区级统筹", "城镇基本医疗保险统筹层级的逐步调整方向"],
    ["地方行政主体、公共职责与适用对象", "在集中供热管网未覆盖的区域，推广使用新能源、清洁低碳能源供热，或者使用高效节能环保型锅炉和对原有锅炉进行技术升级改造。", "集中供热管网未覆盖的区域", "新能源 清洁低碳能源", "推广供热能源选项"],
    ["地方行政主体、公共职责与适用对象", "自治区深入推进种业振兴，加强地方特色种质资源收集、保护和利用，提升种质资源保护利用水平，开展优势特色品种培育，建设现代化农作物制繁种基地、畜禽种源基地和草种繁育基地，加快优良品种推广应用，推动保种、育种、制种、用种全链条发展，推进生物育种产业化，促进种业高质量发展。", "地方特色种质资源", "收集 保护 利用", "政策加强的事项"],
    ["地方行政主体、公共职责与适用对象", "城市的地下交通干线以及其他地下工程的规划与建设，应当兼顾人民防空需要，符合有关标准。", "地下交通干线 其他地下工程", "规划 建设", "城市工程须兼顾法定需要并符合有关标准的环节"],
    ["地方行政主体、公共职责与适用对象", "人民防空教育纳入国防教育体系。", "人民防空教育", "国防教育体系", "首句明确的教育体系归属"],
    ["地方行政主体、公共职责与适用对象", "广播、电影、电视等以国家通用语言文字为基本用语用字。", "广播 电影 电视", "国家通用语言文字", "基本用语用字要求"],
    ["地方行政主体、公共职责与适用对象", "家庭教育以立德树人为根本任务,培育和践行社会主义核心价值观,弘扬中华民族优秀传统文化、革命文化、社会主义先进文化,注重养成教育,促进未成年人健康成长。", "家庭教育", "中华民族优秀传统文化 革命文化 社会主义先进文化", "应弘扬的文化内容"],
    ["地方行政主体、公共职责与适用对象", "妇女联合会发挥妇女在弘扬中华民族家庭美德、树立良好家风等方面的独特作用,宣传普及家庭教育知识,通过家庭教育指导机构、城乡社区家长学校、文明家庭建设等多种渠道组织开展家庭教育实践活动,提供家庭教育指导服务。", "妇女联合会", "家庭教育指导机构 城乡社区家长学校 文明家庭建设", "组织开展实践活动的渠道"],
    ["地方行政主体、公共职责与适用对象", "自治区做好“蒙贸通”等对外贸易综合平台建设，为对外贸易企业实时提供政策解读、贸易时讯、宣传推介、业务培训、物流对接、贸易融资、出口信保、救济援助等全方位便利服务。", "对外贸易企业", "政策解读 贸易时讯 宣传推介 业务培训 物流对接 贸易融资 出口信保 救济援助", "自治区建设平台提供的服务"],
    ["地方行政主体、公共职责与适用对象", "防护林体系建设应当与国土绿化、退耕还林、京津风沙源治理、“三北”防护林体系建设、土地沙化治理等重点区域生态保护和修复工程相结合，坚持生态保护优先，兼顾社会和经济效益，通过营造与改造相结合，因地制宜建设带、网、片相结合的高效防护林体系。", "防护林体系建设", "国土绿化 退耕还林 京津风沙源治理 土地沙化治理", "应结合的生态保护修复工程"],
    ["地方行政主体、公共职责与适用对象", "常务委员会联系和指导苏木、乡、民族乡、镇人民代表大会的工作。", "常务委员会", "苏木 乡 民族乡 镇", "联系和指导对应层级人民代表大会工作"],
    ["地方行政主体、公共职责与适用对象", "常务委员会要定期给代表印发刊物和有关材料，为代表履行职务提供方便。", "代表", "刊物 有关材料", "常委会应定期印发的对象与材料"],
    ["地方行政主体、公共职责与适用对象", "预防森林草原火灾、保护森林草原资源是每个公民的义务。", "每个公民", "预防森林草原火灾 保护森林草原资源", "公民义务"],
    ["地方行政主体、公共职责与适用对象", "防火期内，禁止在森林草原防火区烧灰积肥、烧荒烧炭、焚烧垃圾，点烧田（埂）、牧草、秸秆，吸烟、烧纸、烧香、烤火、野炊和燃放烟花爆竹、孔明灯等野外用火。", "森林草原防火区", "吸烟 烧纸 烧香 烤火 野炊", "仅防火期内列举禁止的部分野外用火行为"],
    ["地方行政主体、公共职责与适用对象", "本条例所称森林草原火灾，分为一般火灾、较大火灾、重大火灾和特别重大火灾，具体划分标准按照国务院《森林防火条例》和国家有关规定执行。", "森林草原火灾", "一般火灾 较大火灾 重大火灾 特别重大火灾", "仅判断等级名称，划分标准外部给定"],
    ["地方行政主体、公共职责与适用对象", "压力管道的安装、改造以及紧急抢修过程，应当经国务院特种设备安全监督管理部门核准的特种设备检验检测机构按照安全技术规范进行监督检验，未经监督检验合格的不得交付使用。", "安装 改造 紧急抢修", "监督检验", "压力管道须经核准机构依法监督检验的过程"],
    ["地方行政主体、公共职责与适用对象", "生产经营畜禽遗传材料的单位应当建立系谱档案、产品出入库记录、配种记录等信息资料，系谱档案应当长期保存。", "系谱档案", "长期保存", "限生产经营畜禽遗传材料单位的档案义务"],
    ["地方行政主体、公共职责与适用对象", "自治区培育畜牧科技服务企业，为中小养殖户提供良种繁育、饲料营养、疫病检测诊断治疗、机械化生产、产品储运、废弃物资源化利用等实用科技服务。", "中小养殖户", "机械化生产 产品储运 废弃物资源化利用", "科技服务企业的部分服务领域"],
    ["地方行政主体、公共职责与适用对象", "在区内的海关特殊监管区域，实行\"一线放开、二线安全高效管住\"的监管模式。", "海关特殊监管区域", "一线放开 二线安全高效管住", "区内采用的监管模式"],
    ["地方行政主体、公共职责与适用对象", "本条例各市、县（市、区）人大常委会可参照执行。", "市 县（市、区）", "参照执行", "相应地方人大常委会可以参照执行"],
    ["地方行政主体、公共职责与适用对象", "做好兵役工作是加强国防建设，保卫社会主义祖国的一项重要任务，是全社会的共同责任。", "兵役工作", "全社会的共同责任", "首句确定的责任归属"],
    ["地方行政主体、公共职责与适用对象", "预备役部队的预任干部应履行职责，完成预备役部队的各项工作任务。", "预任干部", "履行职责 完成预备役部队的各项工作任务", "仅列法定义务，不涉及具体任务"],
    ["地方行政主体、公共职责与适用对象", "强化种子企业创新主体地位，鼓励种子企业加大研发投入，推动种子企业培育、繁殖、推广一体化发展。", "种子企业", "培育 繁殖 推广", "推动一体化发展的环节"],
    ["地方行政主体、公共职责与适用对象", "地名的罗马字母拼字，以国家公布的《中国地名汉语拼音字母拼写规则（汉语地名部分）》为统一规范。", "地名的罗马字母拼字", "中国地名汉语拼音字母拼写规则（汉语地名部分）", "首句明列统一规范"],
    ["地方行政主体、公共职责与适用对象", "新型基础设施安全保障能力建设应当增强网络安全态势感知、智能防御、监测预警能力，健全数据安全风险评估、监测预警、应急处置机制，提升稳定可靠运行水平。", "数据安全", "风险评估 监测预警 应急处置", "新型基础设施应健全的管理机制"],
    ["地方行政主体、公共职责与适用对象", "对村专职农民技术员的报酬在不增加农民负担的原则下，可由乡、村办企业以工补农、建农的资金和乡农业技术推广机构的经营服务收入中给予一定补贴，也可由村承包给适量的机动地。", "村专职农民技术员", "以工补农 建农的资金 经营服务收入", "不增加农民负担时允许使用的企业资金与乡农业技术推广机构收入"],
    ["地方行政主体、公共职责与适用对象", "居民委员会对其兴办的生活服务事业和生产企业所取得的收益，主要用于发展便民利民的生活服务事业和生产企业，用于居民委员会成员的生活补助和改善办公条件。", "居民委员会", "生活补助 改善办公条件", "自办事业和企业所得收益的部分用途，生活补助仅指成员"],
    ["地方行政主体、公共职责与适用对象", "野生动物资源及其生存环境的保护，实行省、市、县、自治县、乡、民族乡人民政府行政领导负责制。", "省 市 县 自治县 乡 民族乡", "行政领导负责制", "适用于所列层级政府的野生动物及环境保护责任制度"],
    ["地方行政主体、公共职责与适用对象", "禁止转让、倒卖、伪造驯养繁殖许可证、特许猎捕证、狩猎证和允许进出口证明书。", "转让 倒卖 伪造", "驯养繁殖许可证 特许猎捕证 狩猎证 允许进出口证明书", "禁止实施的行为及对应证书"],
    ["地方行政主体、公共职责与适用对象", "在紧急防汛期，防汛指挥机构具有《防洪法》第四十五条规定的物资调用权和紧急处置权。", "防汛指挥机构", "物资调用权 紧急处置权", "限紧急防汛期及所引法条权限"],
    ["地方行政主体、公共职责与适用对象", "对无法追缴的涉案物品，根据其实物形态，比照本章的相关规定计算。", "无法追缴的涉案物品", "实物形态", "比照本章相关规定计算的依据"],
    ["地方行政主体、公共职责与适用对象", "渔业船舶检验机构对渔业船舶实施检验的项目、技术标准，按照中华人民共和国渔业船舶检验局（简称国家渔业船舶检验局，下同）颁布的《渔业船舶法定检验规则》的规定执行。", "项目 技术标准", "渔业船舶法定检验规则", "渔船检验须依据的规则"],
    ["地方行政主体、公共职责与适用对象", "本条例下列词语的含义是：（一）\"渔港\"是指主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物和补充渔需物资的人工港口或自然港湾的水域及其与岸线相连的渔业后勤用地；", "渔港", "停泊 避风 装卸渔获物 补充渔需物资", "定义中供渔业船舶使用的功能"],
    ["地方行政主体、公共职责与适用对象", "渔船航行和作业，不准超越渔船检验机构核准的航区。", "航行 作业", "渔船检验机构核准的航区", "渔船在相应活动中不得超越的范围"],
    ["地方行政主体、公共职责与适用对象", "渔汛期间，渔港监督机构应会同渔政机构对作业区渔船的安全航行、安全作业进行现场监督检查。", "渔港监督机构", "安全航行 安全作业", "渔汛期间须会同渔政机构对作业区渔船现场检查的对象"],
    ["地方行政主体、公共职责与适用对象", "本条例下列用语的含义是：渔船：是指从事渔业生产的船舶以及为渔业生产服务的船舶，包括捕捞船、养殖船、水产运销船、冷藏加工船、油船、供应船、渔业指导船、科研调查船、教学实习船、渔港工程船、拖船、交通船、驳船、渔政船和渔监船。", "渔船", "捕捞船 养殖船 水产运销船 冷藏加工船 油船 供应船 渔业指导船 科研调查船 教学实习船 渔港工程船", "定义中明列的部分船种"],
    # 条文补录40401 起
    ["公共事项、地方职责及规范适用范围", "国际单位制计量单位和国家选定的其他计量单位，为国家法定计量单位。", "国际单位制计量单位 国家选定的其他计量单位", "国家法定计量单位", "法定计量单位的两类来源"],
    ["公共事项、地方职责及规范适用范围", "本章规定适用于边境地区的船舶管理。", "边境地区", "船舶管理", "本章适用的地区与事务"],
    ["公共事项、地方职责及规范适用范围", "省、市、县（含县级市、区，下同）人民政府交通运输主管部门（以下简称交通运输主管部门）是本行政区域内道路运输的主管部门，履行具体管理职责。", "省 市 县", "道路运输", "各级政府交通运输主管部门在本行政区域内管理的事项"],
    ["公共事项、地方职责及规范适用范围", "邮政企业应当在其营业场所或者以其他方式公示其服务种类、营业时间、资费标准、邮件和汇款的查询及损失赔偿办法、关于禁止寄递或者限制寄递物品的规定，以及用户对其服务质量的投诉办法。", "邮政企业", "服务种类 营业时间 资费标准 邮件和汇款的查询及损失赔偿办法", "应当公示的部分内容"],
    ["公共事项、地方职责及规范适用范围", "根据《中华人民共和国宪法》第九条、第二十二条、第二十六条和国家有关规定，为了加强我省风景名胜的保护管理工作，特制定本条例。", "第九条 第二十二条 第二十六条", "风景名胜的保护管理", "所引宪法条文和地方立法目的"],
    ["公共事项、地方职责及规范适用范围", "吉林向海国家级自然保护区（以下简称保护区）属森林和野生动物类型自然保护区，以保护丹顶鹤等国家珍贵稀有鸟类及其栖息繁殖环境和稀有植物为主要目的。", "吉林向海国家级自然保护区", "森林和野生动物类型自然保护区", "本保护区的法定类型"],
    ["公共事项、地方职责及规范适用范围", "保护局应有计划地采取封山育林、封沙育草、封沼育苇、设置围栏等措施增加植被，为野生动物栖息繁殖提供良好的生态环境。", "保护局", "封山育林 封沙育草 封沼育苇 设置围栏", "增加植被的计划措施"],
    ["公共事项、地方职责及规范适用范围", "社会力量举办的中医医疗机构在准入、执业、基本医疗保险、科研教学、职称评定、学科建设等方面享有与公立中医医疗机构同等的权利。", "社会力量举办的中医医疗机构", "准入 执业 基本医疗保险 科研教学 职称评定 学科建设", "与公立中医医疗机构享有同等权利的事项"],
    ["公共事项、地方职责及规范适用范围", "人参检验检测和鉴定实行检验检测机构负责制。", "人参检验检测 鉴定", "检验检测机构负责制", "人参有关业务的责任制度"],
    ["公共事项、地方职责及规范适用范围", "常委会组成人员要坚持以习近平新时代中国特色社会主义思想为指导，深刻领悟“两个确立”的决定性意义，增强“四个意识”、坚定“四个自信”、做到“两个维护”，始终在思想上政治上行动上同以习近平同志为核心的党中央保持高度一致，不断提高政治判断力、政治领悟力、政治执行力。", "常委会组成人员", "政治判断力 政治领悟力 政治执行力", "原文要求不断提高的能力"],
    ["公共事项、地方职责及规范适用范围", "常委会组成人员要积极践行全过程人民民主重大理念，把以人民为中心作为工作的根本出发点，在民主选举、民主决策、民主管理、民主监督等过程中，更好地履行人大职能、展现人大优势、发挥人大作用。", "常委会组成人员", "民主选举 民主决策 民主管理 民主监督", "所列履职过程"],
    ["公共事项、地方职责及规范适用范围", "常委会组成人员要强化法治意识、法治思维，熟悉法律和法规，自觉学习掌握依法履职所必备的知识，不断提高依法履职能力。", "常委会组成人员", "法治意识 法治思维", "要求强化的两项内容"],
    ["公共事项、地方职责及规范适用范围", "常委会组成人员要处理好人大常委会的工作与其他工作的关系，其他社会活动要服从常委会工作的需要。", "其他社会活动", "常委会工作的需要", "组成人员的其他社会活动应服从的工作需要"],
    ["公共事项、地方职责及规范适用范围", "专门委员会主任委员主持委员会的工作，副主任委员协助主任委员工作。", "副主任委员", "协助主任委员工作", "专门委员会副职的职责"],
    ["公共事项、地方职责及规范适用范围", "听取省人民代表大会主席团或者省人民代表大会常务委员会主任会议交由受质询机关对质询案的口头答复，向省人民代表大会主席团或者省人民代表大会常务委员会主任会议提出报告。", "口头答复", "省人民代表大会主席团 省人民代表大会常务委员会主任会议", "听取受质询机关答复后可对应的报告对象"],
    ["公共事项、地方职责及规范适用范围", "审查与本委员会有关的规范性文件，向规范性文件制定机关提出审查意见。", "审查意见", "规范性文件制定机关", "与本委员会有关的规范性文件审查意见的接收方"],
    ["公共事项、地方职责及规范适用范围", "对全国人民代表大会有关专门委员会和全国人民代表大会常务委员会有关办事机构交付征求意见的法律草案，组织讨论，提出修改意见。", "法律草案", "组织讨论 提出修改意见", "限所列全国机构交付征求意见的草案"],
    ["公共事项、地方职责及规范适用范围", "研究处理常务委员会会议审议中提出的意见。", "常务委员会会议审议中提出的意见", "研究处理", "该类意见的处理任务"],
    ["公共事项、地方职责及规范适用范围", "研究、决定常务委员会与外国地方议会友好交往的计划，并组织实施；", "友好交往的计划", "研究 决定 组织实施", "常委会与外国地方议会交往计划的处理环节"],
    ["公共事项、地方职责及规范适用范围", "处理常务委员会的其他重要日常工作。", "常务委员会", "其他重要日常工作", "兜底工作事项限重要日常工作"],
    ["公共事项、地方职责及规范适用范围", "本条例所称农村土地是指乡（镇）、村、组（社）农民集体所有和国家所有依法由农民集体使用的耕地、林地、草地，以及依法用于农业的农田水利用地、养殖水面和\"四荒\"等其他土地。", "农村土地", "耕地 林地 草地", "以本条规定的集体所有或国家所有且依法由集体使用为前提"],
    ["公共事项、地方职责及规范适用范围", "属于村集体所有的土地，归村集体经济组织成员共同所有；", "村集体所有的土地", "村集体经济组织成员", "仅第一分支的共同所有主体"],
    ["公共事项、地方职责及规范适用范围", "开发经营\"四荒\"遵循下列原则：（一）合理规划；（二）治理与开发相结合；（三）实行综合治理；（四）保护和改善生态环境。", "四荒", "合理规划 治理与开发相结合 实行综合治理 保护和改善生态环境", "开发经营原则"],
    ["公共事项、地方职责及规范适用范围", "财政专项扶贫资金主要投向国家和省确定的连片特困地区、扶贫开发工作重点县（市）和贫困村。", "财政专项扶贫资金", "连片特困地区 扶贫开发工作重点县（市） 贫困村", "国家和省确定的主要投向"],
    ["公共事项、地方职责及规范适用范围", "集体资产的所有权与经营权可以分离。", "所有权", "经营权", "限集体资产可以分离的两项权利"],
    ["公共事项、地方职责及规范适用范围", "收集、贮存危险废物，应当根据危险废物的特性，选择安全的包装材料和包装方式分类包装，包装物和容器的外表层应当标明危险废物的形态、性质和安全保护要求。", "收集 贮存", "包装材料 包装方式", "依危险废物特性选择安全包装的要求"],
    ["公共事项、地方职责及规范适用范围", "国家禁止任何形式的家庭暴力。", "任何形式", "家庭暴力", "禁令覆盖的形式范围"],
    ["公共事项、地方职责及规范适用范围", "在古树名木保护范围内，严格控制使用影响古树名木生长的融雪剂、生长调节剂等化学产品，避免对古树名木造成损害。", "古树名木保护范围", "融雪剂 生长调节剂", "仅指影响生长时严格控制使用的化学产品"],
    ["公共事项、地方职责及规范适用范围", "国防教育应当针对不同的教育对象，确定相应的教育内容，采取多种方式方法，分类组织实施。", "国防教育", "确定相应的教育内容 采取多种方式方法 分类组织实施", "针对不同对象的教育组织要求"],
    ["公共事项、地方职责及规范适用范围", "城镇饮用水水源地环境保护规划应当包括：城镇饮用水水源地基础情况调查和环境状况评价，城镇饮用水水源地污染负荷控制，城镇饮用水水源地环境保护工程规划和城镇饮用水水源保护区的核定与补充划分等。", "环境保护规划", "基础情况调查 环境状况评价 污染负荷控制", "城镇饮用水水源地规划应包括的事项"],
    ["公共事项、地方职责及规范适用范围", "儿童的监护人要与学前教育机构密切配合，接受学前教育机构面向家长提供的有关科学保育教育的宣传、指导等服务，为儿童身心健康成长创造良好的教育环境。", "儿童的监护人", "宣传 指导", "接受学前教育机构科学保育教育服务的对象和内容"],
    ["公共事项、地方职责及规范适用范围", "为贯彻实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "本省制定办法所实施的上位法"],
    ["公共事项、地方职责及规范适用范围", "投资人民防空工程建设，享受国家和省的有关优惠政策。", "投资人民防空工程建设", "国家 省", "享受有关优惠政策的层级来源"],
    ["公共事项、地方职责及规范适用范围", "志愿服务的范围主要包括扶危济困、爱老助幼、帮孤助残、支教助学、抢险救灾、科技推广、医疗卫生、文化建设、治安防范、法律援助、环境保护、拥军优属、大型社会活动、应急救援等社会公益服务。", "志愿服务", "扶危济困 爱老助幼 帮孤助残 支教助学 抢险救灾 科技推广 医疗卫生 文化建设 法律援助", "主要范围中的部分事项"],
    ["公共事项、地方职责及规范适用范围", "有关单位要加强旅店业、浴室、游泳池（馆）及公共娱乐等行业和场所的性病预防和治安管理。", "旅店业 浴室 游泳池（馆） 公共娱乐", "性病预防 治安管理", "有关单位应加强管理的行业与事项"],
    ["公共事项、地方职责及规范适用范围", "鼓励森林经营管理单位建立林业有害生物防治专业队，承担林业有害生物防治任务。", "森林经营管理单位", "林业有害生物防治专业队", "鼓励建立的组织"],
    ["公共事项、地方职责及规范适用范围", "平原地区的耕地，要按照造林规划的要求营造农田防护林，江河两岸、水库周围、铁路和公路两侧，要分别营造水源涵养林、护堤林、护岸林、护路林。", "平原地区的耕地", "农田防护林", "仅判断按造林规划要求营造的林种"],
    ["公共事项、地方职责及规范适用范围", "民营经济组织中的中国共产党的组织和党员，按照中国共产党章程和有关党内法规开展党的活动，在促进民营经济组织健康发展中发挥党组织的政治引领作用和党员先锋模范作用。", "中国共产党的组织 党员", "中国共产党章程 有关党内法规", "民营经济组织内开展党的活动的依据"],
    ["公共事项、地方职责及规范适用范围", "建立全省河湖管理保护信息系统平台，实行河湖管理保护信息共享，受理河湖管理保护投诉、举报，推动利用遥感、航摄、视频监控等科技手段对河湖进行监控，提高河湖管理保护数字化水平。", "河湖管理保护", "投诉 举报", "纳入受理范围的事项"],
    ["公共事项、地方职责及规范适用范围", "河道采砂许可证分为正本和副本，副本悬挂在采砂现场或者采砂机具上指定的位置，正本留存备查。", "副本", "采砂现场 采砂机具", "许可证副本应悬挂在其中一类指定位置"],
    ["公共事项、地方职责及规范适用范围", "科协要发挥科学技术普及工作主力军的作用，建设一支专业科学技术普及工作队伍，组织科学技术工作者开展群众性的科学技术普及工作，普及科学技术知识，捍卫科学尊严，传播科学思想和方法。", "科协", "科学技术普及工作队伍 群众性的科学技术普及工作", "建设专业队伍与组织群众性科普的责任"],
    ["公共事项、地方职责及规范适用范围", "第一条所称“三地三摇篮”，是指东北抗日联军创建地、东北解放战争发起地、抗美援朝后援地，新中国汽车工业的摇篮、新中国电影事业的摇篮、中国人民航空事业的摇篮。", "三地三摇篮", "东北抗日联军创建地 东北解放战争发起地 抗美援朝后援地 新中国汽车工业的摇篮 新中国电影事业的摇篮 中国人民航空事业的摇篮", "核对法定用语的组成"],
    ["公共事项、地方职责及规范适用范围", "农村绿化要多形式、多层次、因地制宜地营造用材林、防护林、经济林、薪炭林、风景林、纪念林、种植纪念树及栽花、种草。", "农村绿化", "用材林 防护林 经济林 薪炭林 风景林 纪念林", "因地制宜营造的林种"],
    ["公共事项、地方职责及规范适用范围", "本条例所称节约能源(以下简称节能)，是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，科学、高效、合理地利用能源。", "节约能源", "技术上可行 经济上合理 环境和社会可以承受", "定义要求措施满足的各方面条件"],
    ["公共事项、地方职责及规范适用范围", "非药品广告以及非药品的标签、说明书、包装和有关宣传资料，不得有涉及药品的宣传。", "非药品广告 标签 说明书 包装 有关宣传资料", "涉及药品的宣传", "限非药品范围，核对禁止宣传的载体"],
    ["公共事项、地方职责及规范适用范围", "高句丽王城、王陵及贵族墓葬的下列文物为保护对象：（一）高句丽王城2座：丸都山城、国内城；", "高句丽王城", "丸都山城 国内城", "保护对象中的两座王城"],
    ["公共事项、地方职责及规范适用范围", "本条例所称保护区的范围和界线以国务院批准确定的为准。", "范围 界线", "国务院", "本条例保护区以该机关批准确定为准"],
    ["公共事项、地方职责及规范适用范围", "劳动合同中应约定劳动合同期限、工作内容、劳动报酬、劳动保护和劳动条件、劳动纪律、劳动合同终止的条件、违反劳动合同的责任及双方当事人认为需要规定的其他事项。", "劳动合同", "劳动合同期限 工作内容 劳动报酬 劳动保护和劳动条件 劳动纪律 劳动合同终止的条件 违反劳动合同的责任", "应当约定的明列事项，其他约定另计"],
    ["公共事项、地方职责及规范适用范围", "老黑山、火烧山、喷气锥（碟）及其周围的石龙熔岩、位于头池东西连线以北的石龙分布区是珍稀和极具重要科学价值的火山遗迹区域，为核心区。", "老黑山 火烧山 头池东西连线以北的石龙分布区", "核心区", "列举火山遗迹区域的法定分区"],
    ["公共事项、地方职责及规范适用范围", "旁听公民只旁听常委会会议的全体会议。", "旁听公民", "全体会议", "常委会会议中公民仅能旁听的会议类型"],
    ["公共事项、地方职责及规范适用范围", "宾馆客房和公共宿舍、浴室、更衣室、卫生间等涉及他人隐私的场所禁止安装视频和音频监控系统。", "宾馆客房 公共宿舍 浴室 更衣室 卫生间", "视频 音频", "涉及隐私的场所禁止安装的监控系统类别"],
    ["公共事项、地方职责及规范适用范围", "本省在药品、医用耗材集中带量采购中推进医疗保障基金与医药企业直接结算。", "药品 医用耗材", "直接结算", "集中带量采购中推进医保基金与医药企业的结算方式"],
    ["公共事项、地方职责及规范适用范围", "选票上代表候选人的名次，按姓名笔画顺序排列。", "代表候选人", "姓名笔画顺序", "选票所载名次排列依据"],
    ["公共事项、地方职责及规范适用范围", "人身安全保护令可以包括下列措施：（一）禁止被申请人实施家庭暴力；（二）禁止被申请人骚扰、跟踪、接触申请人及其相关近亲属；", "人身安全保护令", "禁止被申请人实施家庭暴力 骚扰 跟踪 接触", "第二项各行为以申请人及相关近亲属为对象并受禁止，限可选措施"],
    ["公共事项、地方职责及规范适用范围", "每年4月15日全民国家安全教育日所在的周，为本省反间谍安全防范宣传教育周。", "全民国家安全教育日所在的周", "反间谍安全防范宣传教育周", "仅核对本省两项宣传教育日程的对应关系"],
    ["公共事项、地方职责及规范适用范围", "外事、商务、边防、体育、文化和旅游等部门，对参加涉外活动和出国（境）的团组和人员，应当开展反间谍安全防范宣传教育活动。", "外事 商务 体育 文化和旅游", "团组 人员", "限参加涉外活动和出国境的对象，须开展宣传教育的部分部门"],
    ["公共事项、地方职责及规范适用范围", "加强国防教育是社会主义精神文明建设的重要内容，是全社会的共同责任。", "加强国防教育", "全社会的共同责任", "首句的责任范围"],
    ["公共事项、地方职责及规范适用范围", "使用本民族语言文字的少数民族人口较多的市，应办好用少数民族语言文字开办的广播、电视节目和报刊。", "少数民族语言文字", "广播 电视节目 报刊", "以市内使用本民族语言文字的少数民族人口较多为前提"],
    ["公共事项、地方职责及规范适用范围", "全民所有制单位购建和依法收归国有的房产，为全民所有;集体所有制单位购建的房产，为集体所有。", "全民所有制单位购建 依法收归国有", "全民所有", "限房产归属的第一分支"],
    ["公共事项、地方职责及规范适用范围", "鼓励平时开发利用人民防空工程和设施为经济建设和人民生活服务。", "经济建设 人民生活", "人民防空工程和设施", "鼓励平时开发利用服务的方向与对象"],
    ["公共事项、地方职责及规范适用范围", "城市地下空间开发利用应当实行与人民防空相结合的原则。", "城市地下空间开发利用", "人民防空", "应当相结合的事项"],
    ["公共事项、地方职责及规范适用范围", "省级审计机关财经违纪举报中心，市（行署）、县（市）审计机关专、兼职人员，负责办理财政、财务收支违纪行为以及其他财经违纪行为的举报事项。", "省级审计机关财经违纪举报中心", "财务收支违纪行为 其他财经违纪行为", "省级机构负责的部分举报事项"],
    ["公共事项、地方职责及规范适用范围", "建设工程项目在建设过程中，公安消防、人民防空、环境保护、燃气、供热、给排水、电气、信息、智能、电梯等专项配套建设工程应当与建设项目主体建设工程同步设计、同步施工、同步验收。", "环境保护 燃气 供热 给排水 电气 信息 智能 电梯", "同步设计 同步施工 同步验收", "列举配套工程与主体工程须同步的三个环节"],
    ["公共事项、地方职责及规范适用范围", "技术市场交易形式：通过开办常设的技术开发、技术转让、技术咨询和技术服务贸易机构（以下简称技术贸易机构）举办技术交易会、招标会以及买卖双方进行技术交易活动等。", "技术市场交易形式", "技术交易会 招标会", "明列的交易组织方式"],
    ["公共事项、地方职责及规范适用范围", "民族乡应发挥本地优势，自力更生、艰苦创业，不断增强自身发展活力。", "民族乡", "自力更生 艰苦创业", "增强发展活力的要求"],
    ["公共事项、地方职责及规范适用范围", "民族乡保障各民族都有使用本民族语言文字的自由，保持或改革风俗习惯的自由，信仰宗教的自由。", "各民族", "使用本民族语言文字 保持或改革风俗习惯 信仰宗教", "民族乡保障的自由"],
    ["公共事项、地方职责及规范适用范围", "以牧业生产为主的民族乡生产的粮食主要用于自食和发展畜牧业，有定购任务的，积极完成任务。", "以牧业生产为主的民族乡", "自食 发展畜牧业", "所产粮食的主要用途"],
    ["公共事项、地方职责及规范适用范围", "信贷部门应对经济发展滞后的民族乡用于生产建设、资源开发、兴办企业和少数民族用品生产方面的贷款应用优先安排\\\"。", "经济发展滞后的民族乡", "生产建设 资源开发 兴办企业 少数民族用品生产", "信贷部门优先安排贷款的用途"],
    ["公共事项、地方职责及规范适用范围", "民族乡应重视科学技术普及工作，引进和推广先进科学技术，不断提高少数民族的科技素质。", "民族乡", "引进 推广", "针对先进科学技术的行动"],
    ["公共事项、地方职责及规范适用范围", "民族乡要丰富民族文化生活，努力继承发掘、整理和提高民族文化遗产，办好文化站、电影院、广播站等文化事业。", "民族乡", "文化站 电影院 广播站", "应办好的文化事业"],
    ["公共事项、地方职责及规范适用范围", "不准擅自在河滩、湖泊、蓄滞洪区、行洪区及水库库区内围垦造田、修建建筑物和其他工程设施。", "河滩 湖泊 蓄滞洪区 行洪区 水库库区", "围垦造田 修建建筑物", "禁止擅自实施的部分活动及地域"],
    ["公共事项、地方职责及规范适用范围", "国家通用语言文字以《汉语拼音方案》作为拼写和注音工具。", "汉语拼音方案", "拼写 注音", "国家通用语言文字的工具和用途"],
    ["公共事项、地方职责及规范适用范围", "参加爱国卫生活动是每个公民的权利和义务。", "参加爱国卫生活动", "权利 义务", "对每个公民并存的两重性质"],
    ["公共事项、地方职责及规范适用范围", "油气田治安保卫工作实行政府、社会和油气企业相结合，预防、宣传和奖惩相结合的原则。", "政府 社会 油气企业", "油气田治安保卫工作", "主体相结合原则，不涉及具体措施"],
    ["公共事项、地方职责及规范适用范围", "科协表彰奖励本团体的科学技术工作者中的先进模范人物，并向社会广泛宣传，积极发现人才、举荐人才。", "科协", "发现人才 举荐人才", "人才工作事项"],
    ["公共事项、地方职责及规范适用范围", "构建结构合理、布局优化、功能配套、运作高效的现代化物流网络体系，提高运输效率和车辆实载率，降低空驶率。", "现代化物流网络体系", "结构合理 布局优化 功能配套 运作高效", "构建物流体系的目标特征"],
    ["公共事项、地方职责及规范适用范围", "本条例第二十条、第二十六条、第二十七条第一款、第二十八条关于邮政企业的规定，适用于快递企业。", "第二十条 第二十六条 第二十七条第一款 第二十八条", "快递企业", "仅引用所列条款中关于邮政企业的规定"],
    ["公共事项、地方职责及规范适用范围", "野生药材资源实行保护、繁育和合理利用并重的方针，坚持植物药材采集与培育相结合，动物药材猎捕与饲养相结合的原则。", "野生药材资源", "保护 繁育 合理利用", "并重方针列明的方面"],
    ["公共事项、地方职责及规范适用范围", "自贸试验区实行国际贸易“单一窗口”服务模式，促进口岸信息安全共享，研究推广贸易融资、信用保险、出口退税等地方特色应用。", "自贸试验区", "贸易融资 信用保险 出口退税", "单一窗口服务模式下研究推广的地方应用"],
    # 条文补录40701 起
    ["公共服务的适用对象、机构任务与政策范围", "南北格拉球山、卧虎山、笔架山、药泉山、尾山、莫拉布山、东西龙门山、小孤山、东西焦得布山等十二座火山锥及其盾形熔岩台地分布区，头池东西连线以南的石龙分布区，以及药泉山矿水区、焦得布矿水区、火烧山尾山矿水区、五大连池湖泊、河溪等区域是具有重要保护价值的火山遗迹和矿泉水区域，为过渡区。", "药泉山矿水区 焦得布矿水区 火烧山尾山矿水区 五大连池湖泊", "过渡区", "列明的地质公园过渡区部分范围"],
    ["公共服务的适用对象、机构任务与政策范围", "常委会召开分组会议或者联组会议审议专项工作报告，\"一府两院\"负责人或者有关部门主要负责人应当到会听取意见，回答询问。", "分组会议 联组会议", "听取意见 回答询问", "审议专项工作报告时有关负责人到会的任务"],
    ["公共服务的适用对象、机构任务与政策范围", "政府指导价、政府定价的定价权限和具体适用范围，以中央定价目录和本省定价目录为依据。", "政府指导价 政府定价", "中央定价目录 本省定价目录", "确定定价权限和具体适用范围的两级目录"],
    ["公共服务的适用对象、机构任务与政策范围", "国防教育是对公民进行以爱国主义为核心的国防观念、国防理论、国防知识的全民性教育，目的是增强公民国防意识，启发公民自觉履行保卫社会主义祖国和其它国防义务。", "国防教育", "国防观念 国防理论 国防知识", "对公民开展全民教育的内容"],
    ["公共服务的适用对象、机构任务与政策范围", "国防教育是国民教育的重要组成部分，应纳入整个国民教育体系。", "国防教育", "整个国民教育体系", "应纳入的教育体系"],
    ["公共服务的适用对象、机构任务与政策范围", "对拒不接受国防教育的公民应给予批评教育。", "拒不接受国防教育的公民", "批评教育", "个人分支的处理方式"],
    ["公共服务的适用对象、机构任务与政策范围", "调解协议的效力确认适用有关法律的规定。", "调解协议的效力确认", "有关法律", "规范适用事项及所引规范类别"],
    ["公共服务的适用对象、机构任务与政策范围", "城市地铁、隧道、综合管廊等基础设施及其他地下工程的建设，应当兼顾人民防空需要，符合人民防空防护标准。", "城市地铁 隧道 综合管廊", "人民防空需要", "建设时应兼顾的需求"],
    ["公共服务的适用对象、机构任务与政策范围", "各级国家农业技术推广机构属于公共服务机构，除应当履行《中华人民共和国农业技术推广法》规定的公益性职责外，还应当做好下列公益性工作：（一）组织推广农药和化肥减量增效技术、农业面源污染防治技术；", "各级国家农业技术推广机构", "公共服务机构", "首句确定的机构性质"],
    ["公共服务的适用对象、机构任务与政策范围", "地上附着物和青苗等补偿费归地上附着物和青苗等的所有权人所有。", "地上附着物 青苗", "所有权人", "各该对象的补偿费归其所有权人"],
    ["公共服务的适用对象、机构任务与政策范围", "为公民逃避兵役义务或者参军入伍出具虚假材料的，依法予以处理。", "逃避兵役义务 参军入伍", "出具虚假材料", "为公民就所列事项出具虚假材料触发依法处理"],
    ["公共服务的适用对象、机构任务与政策范围", "提倡在扶贫济困、帮老助残、支教助学、公共文化、卫生健康、拥军优属、生态环境保护、治安防范、防灾减灾救灾、赛会服务、科技服务、法律服务、社区服务、文明创建、文明旅游等方面，以及应对突发事件、大型社会活动中开展志愿服务活动。", "志愿服务活动", "扶贫济困 帮老助残 支教助学 公共文化 卫生健康 拥军优属 生态环境保护 防灾减灾救灾 赛会服务 科技服务 法律服务 社区服务 文明创建 文明旅游", "提倡开展的领域"],
    ["公共服务的适用对象、机构任务与政策范围", "发生暴发性、危险性林业有害生物灾害时，实行政府行政领导负责制，按照应急预案启动应急响应，建立临时指挥机构，组织专业除治队伍，采取紧急除治措施，协调解决经费保障、物资采购等重大问题。", "暴发性 危险性", "政府行政领导负责制", "发生相应林业灾害时的行政责任制度"],
    ["公共服务的适用对象、机构任务与政策范围", "法治宣传教育的对象是有接受教育能力的公民，重点对象是担任领导职务的国家工作人员和青少年。", "担任领导职务的国家工作人员 青少年", "法治宣传教育", "重点教育对象，以有接受教育能力为前提"],
    ["公共服务的适用对象、机构任务与政策范围", "法治宣传教育的基本任务是：普及宪法和法律法规知识，宣传立法、执法、司法、守法等法治实践活动，弘扬社会主义法治精神，建设社会主义法治文化，推动全社会树立法治意识，推进科学立法、严格执法、公正司法、全民守法。", "法治实践活动", "立法 执法 司法 守法", "法治宣传教育任务中所列的实践领域"],
    ["公共服务的适用对象、机构任务与政策范围", "危险废物、医疗废物、工业固体废物、建筑垃圾、绿化作业垃圾、农业固体废物、林业生产废弃物的收集、运输和处置按照相关规定执行。", "危险废物 医疗废物 工业固体废物 建筑垃圾 绿化作业垃圾 农业固体废物 林业生产废弃物", "收集 运输 处置", "适用相关规定的废物及环节"],
    ["公共服务的适用对象、机构任务与政策范围", "科协要在科学技术普及工作中发挥主力军的作用，组织科学技术工作者开展科学技术普及工作，弘扬科学精神，传播科学知识、科学思想和科学方法，倡导科学的生活方式，反对迷信，揭露和抵制伪科学、反科学行为。", "科协", "科学知识 科学思想", "组织科技工作者开展科普时传播的内容"],
    ["公共服务的适用对象、机构任务与政策范围", "血防区村（居）民委员会，在政府的指导下，组织村（居）民开展血防工作。", "村（居）民委员会", "组织村（居）民", "血防区内在政府指导下的组织职责"],
    ["公共服务的适用对象、机构任务与政策范围", "官井洋是我国著名的大黄鱼产卵场。", "大黄鱼", "官井洋", "保护对象与原文指明的产卵场"],
    ["公共服务的适用对象、机构任务与政策范围", "单位保卫工作的主要任务是：维护单位治安秩序，预防违法犯罪和治安灾害事故的发生，保护国家、集体和职工生命财产的安全。", "单位保卫工作", "维护单位治安秩序 预防违法犯罪和治安灾害事故的发生", "主要工作目标"],
    ["公共服务的适用对象、机构任务与政策范围", "单位行政领导应结合任期目标责任制，部署保卫工作，做到业务活动与保卫工作同部署、同检查、同考核、同奖惩。", "单位行政领导", "同部署 同检查 同考核 同奖惩", "业务活动和保卫工作应当同步的事项"],
    ["公共服务的适用对象、机构任务与政策范围", "单位行政领导应定期组织人事、劳工、宣传、保卫、保密等部门，对职工进行法纪、安全、保密教育。", "职工", "法纪 安全 保密", "单位行政领导应定期组织开展的教育内容"],
    ["公共服务的适用对象、机构任务与政策范围", "单位保卫人员应忠于职守，履行职责，不徇私情，依法办事。", "单位保卫人员", "忠于职守 履行职责 不徇私情 依法办事", "履职要求"],
    ["公共服务的适用对象、机构任务与政策范围", "单位主管机关应组织单位搞好保卫工作，督促单位建立健全保卫工作制度，完善保卫工作体系。", "单位主管机关", "组织单位搞好保卫工作 督促单位建立健全保卫工作制度", "主管机关的组织及督促职责"],
    ["公共服务的适用对象、机构任务与政策范围", "出租人有依法出租房屋，收取租金，租赁期满收回自用或再出租的权利，有依法纳税及履行租赁合同约定的义务。", "出租人", "依法出租房屋 收取租金 租赁期满收回自用或再出租", "仅指权利事项，不含纳税及履约义务"],
    ["公共服务的适用对象、机构任务与政策范围", "华侨投资者依法获得的税后收益和清算后的资金，可依法汇往境外。", "华侨投资者", "税后收益 清算后的资金", "以依法获得为前提，可依法汇往境外"],
    ["公共服务的适用对象、机构任务与政策范围", "加强全民健身对外交流合作，发挥本省地域优势，推进与港澳台、\"海上丝绸之路\"沿线地区开展特色健身赛事活动。", "港澳台 沿线地区", "特色健身赛事活动", "推进交流的对象，沿线限海上丝绸之路"],
    ["公共服务的适用对象、机构任务与政策范围", "省、设区的市国防教育办公室应当从现役军人、退役军人、国家机关工作人员、离退休干部、宣传理论工作者和院校教师中，聘请国防教育兼职教员和组建国防教育讲师团，为普及和加强国防教育提供师资保障。", "现役军人 退役军人 国家机关工作人员 离退休干部 宣传理论工作者 院校教师", "兼职教员 讲师团", "省与设区市教育办公室的师资选聘范围"],
    ["公共服务的适用对象、机构任务与政策范围", "矿山企业（含厂属矿山，下同）作业场所中的空气温度、噪声及粉尘等有毒有害物质应定期检测，超过国家标准或行业标准时，应采取防护措施。", "矿山企业", "空气温度 噪声 粉尘", "作业场所须定期检测的项目"],
    ["公共服务的适用对象、机构任务与政策范围", "省、设区的市、县（市、区）和乡（镇）、街道机关效能建设领导机构，领导本行政区域机关效能建设工作。", "省 设区的市 县（市、区） 乡（镇） 街道", "机关效能建设工作", "相应领导机构领导本行政区域内该项工作"],
    ["公共服务的适用对象、机构任务与政策范围", "林业生产经营者应当对其所有或者经营管理的林业植物及其产品做好有害生物防治工作，落实\"谁经营、谁防治\"的责任制度。", "林业生产经营者", "林业植物 产品", "对所有或经营管理的对象承担防治责任"],
    ["公共服务的适用对象、机构任务与政策范围", "土地改革、合作化时期和\"四固定\"期间有关林木林地权属的其他有效凭证可以作为处理林木林地权属争议的参考。", "土地改革 合作化时期 四固定", "林木林地权属争议", "相关时期其他有效凭证可以作为参考"],
    ["公共服务的适用对象、机构任务与政策范围", "在武夷山世界遗产保护范围内，具有历史、艺术、科学价值的古建筑、纪念性建筑物、古文化遗址、古窑址、古墓葬、摩崖石刻等各类文物以及民俗、民间音乐舞蹈等传统文化，受本条例保护。", "武夷山世界遗产保护范围", "古建筑 纪念性建筑物 古文化遗址 古窑址 古墓葬 摩崖石刻", "以符合原文价值限定为前提的受保护文物"],
    ["公共服务的适用对象、机构任务与政策范围", "新建、改建公路应当按照规划将固定检测站点、技术监控设备作为公路附属设施一并列入工程预算，与公路主体工程同步设计、同步建设、同步验收运行。", "新建 改建", "工程预算", "按规划把所列公路附属设施列入预算"],
    ["公共服务的适用对象、机构任务与政策范围", "治理城市道路货物运输车辆超限超载适用《中华人民共和国道路交通安全法》《城市道路管理条例》，不适用本条例。", "城市道路货物运输车辆超限超载", "中华人民共和国道路交通安全法 城市道路管理条例", "所列治理事项适用的其他规范，本条例排除"],
    ["公共服务的适用对象、机构任务与政策范围", "渔业船舶经营者对其渔业船舶安全生产全面负责。船长对渔业船舶航行和作业的安全负直接责任。", "船长", "航行 作业", "渔业船舶船长对相应安全负直接责任"],
    ["公共服务的适用对象、机构任务与政策范围", "燃气经营者受理用户用气申请，应当对用户的用气环境进行安全检查，发放用气手册，宣传使用常识，开展使用培训，指导安全使用燃气。", "燃气经营者", "发放用气手册 宣传使用常识 开展使用培训", "受理用气申请时的服务事项"],
    ["公共服务的适用对象、机构任务与政策范围", "爱国卫生工作是增强公众的社会卫生意识，消除危害健康因素，改善环境和生活质量，提高全民卫生素质和健康水平的社会性卫生活动。", "爱国卫生工作", "增强公众的社会卫生意识 消除危害健康因素 改善环境和生活质量", "社会性卫生活动的目标"],
    ["公共服务的适用对象、机构任务与政策范围", "物业服务事项应当包括下列主要内容：（一）物业共用部位和共用设施设备的使用、管理和维护以及车位（库）、电梯、变配电房、发电机房、消防设施的日常安全管理；", "物业共用部位 共用设施设备", "使用 管理 维护", "物业服务主要内容中的事项"],
    ["公共服务的适用对象、机构任务与政策范围", "常务委员会组成人员要努力学习马克思列宁主义、毛泽东思想和邓小平理论，学习党的方针、政策，学习宪法、法律、行政法规及本省地方性法规，掌握行使职权所必备的知识。", "常务委员会组成人员", "宪法 法律 行政法规", "应学习的部分规范类别"],
    ["公共服务的适用对象、机构任务与政策范围", "加强闽台苗种、亲体繁殖和培育方面的合作与交流。鼓励、扶持台湾同胞投资者从事苗种、亲体的繁殖、培育和经营活动。", "台湾同胞投资者", "繁殖 培育 经营活动", "鼓励和扶持的苗种亲体相关投资领域"],
    ["公共服务的适用对象、机构任务与政策范围", "三清山风景名胜区的范围，按照国务院批准的《三清山风景名胜区总体规划》（以下简称《总体规划》）确定的界线坐标划定。", "三清山风景名胜区", "三清山风景名胜区总体规划", "以国务院批准规划确定的界线坐标为准"],
    ["公共服务的适用对象、机构任务与政策范围", "本条例所称历史环境要素，是指反映村落历史风貌、构成村落特征的要素，如塔桥亭阁、井泉沟渠、壕沟寨墙、堤坝涵洞、石阶铺地、码头驳岸、碑幢刻石、庭院园林、古树名木以及传统产业遗存、历史上建造的用于生产、生活、消防、防盗、防御的设施等。", "历史环境要素", "塔桥亭阁 井泉沟渠 壕沟寨墙 堤坝涵洞 石阶铺地", "以反映村落历史风貌并构成其特征为前提的例示"],
    ["公共服务的适用对象、机构任务与政策范围", "鼓励农作物种子生产经营者依法自愿成立种子行业协会，加强行业自律管理，维护成员合法权益，为成员和行业发展提供品种试验、展示示范、信息交流、技术培训、信用建设、市场营销、品牌培育和咨询等服务。", "农作物种子生产经营者", "种子行业协会", "鼓励依法自愿成立的行业组织"],
    ["公共服务的适用对象、机构任务与政策范围", "本条例下列用语的含义是：（一）农作物种子是指粮食、棉花、油料（木本油料除外）、麻类、糖料、蔬菜、果树（干果类除外）、茶、花卉（木本花卉除外）、桑树、烟草、中药材（木本药材除外）、草类（观赏草类除外）、绿肥、食用菌等农作物的籽粒、果实、根、茎、苗、芽、叶、花、孢子等种植材料或者繁殖材料。", "农作物种子", "粮食 棉花 麻类 糖料 蔬菜", "仅列举定义中的部分作物，未含带例外项"],
    ["公共服务的适用对象、机构任务与政策范围", "省、设区的市的人民代表大会代表候选人，按选举单位提名产生。", "省 设区的市", "按选举单位提名产生", "相应层级人大代表候选人提名方式"],
    ["公共服务的适用对象、机构任务与政策范围", "代表候选人名单、正式代表候选人名单和选票上的代表候选人，以姓氏笔画为序排列。", "代表候选人名单 正式代表候选人名单 选票", "姓氏笔画", "候选人排序的适用载体和依据"],
    ["公共服务的适用对象、机构任务与政策范围", "经婚前医学检查，对诊断患医学上认为不宜生育的严重遗传性疾病的，医师应当向男女双方说明情况，提出医学意见。", "医师", "说明情况 提出医学意见", "限原文所列婚检诊断成立，面向男女双方的说明义务"],
    ["公共服务的适用对象、机构任务与政策范围", "本办法所称猎捕，包括捕捉、捕捞、捕杀。", "猎捕", "捕捉 捕捞 捕杀", "本办法列举的行为范围"],
    ["公共服务的适用对象、机构任务与政策范围", "土地改革以前有关山林权属的证据，不能作为现在确定山林权属的依据。", "土地改革以前", "山林权属的证据", "该阶段相关证据不得作为现在确权依据"],
    ["公共服务的适用对象、机构任务与政策范围", "各级广播电视监测台（站）负责监测广播电视的技术质量，检查广播电视频率规划的实施和使用情况。", "广播电视监测台（站）", "技术质量 频率规划", "前者应予监测，后者应检查实施与使用情况"],
    ["公共服务的适用对象、机构任务与政策范围", "庐山风景名胜区（以下简称风景区）的范围按照国务院批准的《庐山风景名胜区总体规划》确定的界线坐标划定。", "庐山风景名胜区", "庐山风景名胜区总体规划", "以国务院批准规划中的界线坐标为范围划定依据"],
    ["公共服务的适用对象、机构任务与政策范围", "保卫祖国、抵抗侵略是每个公民的神圣职责，依法服兵役是公民应尽的义务。", "每个公民", "保卫祖国 抵抗侵略", "本条明确的公民职责"],
    ["公共服务的适用对象、机构任务与政策范围", "鼓励保险机构在林区推行林业有害生物灾害保险，支持林业经营者参加林业有害生物灾害保险。", "林业经营者", "林业有害生物灾害保险", "支持参加的险种"],
    ["公共服务的适用对象、机构任务与政策范围", "本条例所称的森林种类是指《中华人民共和国森林法》规定的以下五类：（一）防护林：以防护为主要目的的森林、林木和灌木丛，包括水源涵养林，水土保持林，防风固沙林，农田、牧场防护林，护岸林，护路林；", "防护林", "森林 林木 灌木丛", "限以防护为主要目的的对象"],
    ["公共服务的适用对象、机构任务与政策范围", "从事水域客运、货运、旅游、餐饮娱乐、加油等经营活动的船舶和渡口的渡船，应当按照规定配备与船舶规模相适应的专职或者兼职治安保卫人员，配置应急照明、应急广播、通信、救生、治安防范等设施，设置紧急疏散指示标志，在醒目位置张贴安全须知，并保障设施正常使用。", "客运 货运 旅游 餐饮娱乐 加油", "张贴安全须知", "相应水域经营活动船舶的公开告知要求，须在醒目位置"],
    ["公共服务的适用对象、机构任务与政策范围", "科普是公益事业，是社会主义物质文明和精神文明建设的重要内容。", "科普", "公益事业", "原文对科普的定性"],
    ["公共服务的适用对象、机构任务与政策范围", "地方性法规一般称为条例、规定、办法、实施办法、规则等。", "地方性法规", "条例 规定 办法 实施办法 规则", "一般采用的名称"],
    ["公共服务的适用对象、机构任务与政策范围", "股份合作企业以其全部资产为限对企业的债务承担责任，投资者以其入股资产对企业承担有限责任。", "股份合作企业", "全部资产", "企业对自身债务承担责任的限度，不处理投资者"],
    ["公共服务的适用对象、机构任务与政策范围", "股份合作企业可采取原有企业改组或者新组建两种方式设立。", "股份合作企业", "原有企业改组 新组建", "企业设立的两种途径"],
    ["公共服务的适用对象、机构任务与政策范围", "股份合作企业不发行股票，只发记名股权证，作为资产证明和分红依据。", "记名股权证", "资产证明 分红依据", "股份合作企业所发证书的用途"],
    ["公共服务的适用对象、机构任务与政策范围", "本条例所称近亲属范围及顺序如下：第一顺序：配偶、子女、父母；", "第一顺序", "配偶 子女 父母", "近亲属的第一顺序成员"],
    ["公共服务的适用对象、机构任务与政策范围", "沂蒙精神的基本内涵是党群同心、军民情深、水乳交融、生死与共。", "沂蒙精神", "党群同心 军民情深 水乳交融 生死与共", "基本内涵"],
    # 条文补录40801 起
    ["地方制度、责任单位和适用事项", "农业技术推广体系的主体由省、市(地)、县(市、区)的农业技术推广中心、乡(镇)农业技术推广综合服务站和村农业技术服务组(队)、科技示范户组成。", "农业技术推广体系", "农业技术推广中心 农业技术推广综合服务站 村农业技术服务组(队) 科技示范户", "推广体系的主体类别"],
    ["地方制度、责任单位和适用事项", "农业技术推广项目经费，按经费管理渠道下达给农业技术推广单位，并按规定用于生产试验、示范，农业技术推广(开发)，技术培训、宣传，农业技术推广体系建设和仪器设备配备。", "农业技术推广项目经费", "生产试验 示范 农业技术推广(开发) 技术培训 宣传 农业技术推广体系建设 仪器设备配备", "依规定使用的经费投向"],
    ["地方制度、责任单位和适用事项", "中国人民解放军驻山东部队代表的选举，应按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》的规定办理。", "驻山东部队代表的选举", "中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法", "地方条文指明的办理依据"],
    ["地方制度、责任单位和适用事项", "国防教育是指通过对公民进行国防知识和国防行为教育，使公民增强国防观念、掌握国防知识、发扬爱国主义精神，自觉履行国防义务。", "国防教育", "增强国防观念 掌握国防知识 发扬爱国主义精神", "定义列举的公民教育目标"],
    ["地方制度、责任单位和适用事项", "城市总体规划、县城总体规划确定的规划建设用地范围内的镇、乡和村庄，按照城市总体规划、县城总体规划、控制性详细规划等进行规划管理，不再编制镇规划、乡规划和村庄规划。", "镇 乡 村庄", "城市总体规划 县城总体规划 控制性详细规划", "限首句城市或县城总体规划确定的建设用地内，依相应规划管理"],
    ["地方制度、责任单位和适用事项", "城市供电、供水、供气、供热、通信等公用基础设施的规划和建设，应当注重开发利用地下空间，采取可靠的防护技术措施，增强防空抗毁能力。", "供电 供水 供气 供热 通信", "规划 建设", "城市公用基础设施应注重开发利用地下空间的阶段"],
    ["地方制度、责任单位和适用事项", "工会动员和组织职工弘扬劳模精神、劳动精神、工匠精神，积极参加经济建设，努力完成生产任务和工作任务；", "工会", "劳模精神 劳动精神 工匠精神", "动员和组织职工弘扬的精神"],
    ["地方制度、责任单位和适用事项", "在鱼、虾、蟹、贝的重要繁殖区和增殖区的幼苗密集期引水、用水时，必须采取防护措施，切实保护幼苗。", "鱼 虾 蟹 贝", "引水 用水", "在重要繁殖和增殖区幼苗密集期需保护幼苗的活动"],
    ["地方制度、责任单位和适用事项", "生产建设项目在建设过程中发生的水土保持费用，从基本建设投资中列支；", "建设过程中", "基本建设投资", "生产建设项目水土保持费用的列支来源"],
    ["地方制度、责任单位和适用事项", "水利、交通运输、电力、生态环境、海洋、地质、气象、地震、安全生产、公共卫生、网络安全等各类专项规划，应当符合应急保障的需要，统筹安排应对相应突发事件所必需的物资、设备和基础设施建设。", "水利 交通运输 电力 生态环境 海洋 地质 气象 地震 安全生产 公共卫生 网络安全", "物资 设备 基础设施建设", "专项规划统筹安排的应急保障内容"],
    ["地方制度、责任单位和适用事项", "精神卫生医疗机构对精神障碍的诊断，应当以精神健康状况为依据，由精神科执业医师做出。", "精神障碍的诊断", "精神科执业医师", "首句以精神健康状况为依据的诊断须由该类医师作出"],
    ["地方制度、责任单位和适用事项", "省红十字会在中国红十字会总会指导下，参与同各国红十字会和红新月会的合作，开展与香港特别行政区、澳门特别行政区红十字会和台湾地区红十字组织的交流与合作，加强与其他省、自治区、直辖市红十字会的协作。", "省红十字会", "香港特别行政区 澳门特别行政区 台湾地区", "在总会指导下开展交流合作的对方红十字组织所在地区"],
    ["地方制度、责任单位和适用事项", "为了鼓励遗体捐献行为，规范遗体捐献工作，发展医学科学事业，造福人类社会，促进社会主义精神文明建设，根据本省实际，指定本条例。", "遗体捐献", "发展医学科学事业 造福人类社会 促进社会主义精神文明建设", "规范捐献工作的立法目的"],
    ["地方制度、责任单位和适用事项", "西海岸新区应当科学规划军民融合创新示范区的产业发展、科教文化聚集、国防教育基地、军地社会化服务等功能分区，形成全要素、多领域、高效益的军民融合发展格局，建设国际知名海军城。", "西海岸新区", "产业发展 科教文化聚集 国防教育基地 军地社会化服务", "示范区须科学规划的功能分区"],
    ["地方制度、责任单位和适用事项", "自贸试验区应当依托国际航空网络和文化旅游优势,吸引国际高端医疗企业和研发机构集聚，以健康检查、慢病治疗康复、中医养生保健、整形美容、先进医疗技术研发和孵化为重点,培育康复、健身、养生与休闲旅游融合发展新业态。", "自贸试验区", "国际高端医疗企业 研发机构", "依托国际航空网络和文旅优势吸引集聚的对象"],
    ["地方制度、责任单位和适用事项", "中原农谷应当引育种业领域高端人才，依托国家、省级重大人才项目，加快引进和培育一批国际学术前沿的科学家、学科领军人才和创新团队；", "中原农谷", "国家 省级", "引育种业高端人才所依托的重大人才项目层级"],
    ["地方制度、责任单位和适用事项", "为了健全我省乡、民族乡、镇（以下简称\"乡镇\"）人民代表大会制度，充分发挥基层国家权力机关的作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。", "乡镇", "乡 民族乡 镇", "省内人大制度规定中的简称范围"],
    ["地方制度、责任单位和适用事项", "代表提出建议、批评和意见，是执行代表职务，反映人民群众的意见和要求，参加管理国家事务、管理经济和文化事业、管理社会事务的重要形式。", "代表", "建议 批评 意见", "提出所列事项属于执行代表职务"],
    ["地方制度、责任单位和适用事项", "本办法各市、县（市、区）人大常委会，乡、民族乡、镇人大主席团可参照执行。", "乡 民族乡 镇", "人大主席团", "核对可参照执行本办法的基层层级及机构"],
    ["地方制度、责任单位和适用事项", "工资集体协商一般采用协商会议的形式。", "工资集体协商", "协商会议", "一般采用的形式，不排除其他形式"],
    ["地方制度、责任单位和适用事项", "公路分为国家干线公路（以下简称国道），省级干线公路（以下简称省道），县道、乡道、村道。", "公路", "国家干线公路 省级干线公路 县道 乡道 村道", "法定道路分类"],
    ["地方制度、责任单位和适用事项", "高速公路的管理办法，另行规定。", "高速公路", "另行规定", "该类道路管理办法的制定安排"],
    ["地方制度、责任单位和适用事项", "省医学科学院设立理事会，实行理事会决策下的院长负责制，采用以研究院所、创新平台、附属医院和基金会等为主体的运行模式。", "省医学科学院", "理事会决策 院长负责制", "前者为决策安排，后者为其下的治理制度"],
    ["地方制度、责任单位和适用事项", "代表视察采取集中视察、专题视察、持证视察等形式进行。", "代表视察", "集中视察 专题视察 持证视察", "视察的可用形式"],
    ["地方制度、责任单位和适用事项", "代表视察时，被视察单位应认真接待，如实汇报情况，回答代表提出的问题。", "被视察单位", "认真接待 如实汇报情况 回答代表提出的问题", "代表视察时的并列职责"],
    ["地方制度、责任单位和适用事项", "出让和转让土地使用权不含地下资源、埋藏物和市政公用设施。", "出让 转让", "地下资源 埋藏物 市政公用设施", "两类土地使用权交易均不包含的对象"],
    ["地方制度、责任单位和适用事项", "土地使用权抵押的，地上建筑物、其他附着物随之抵押。", "土地使用权抵押", "地上建筑物 其他附着物", "首句随之抵押的对象"],
    ["地方制度、责任单位和适用事项", "乡、村、组集体经济组织从其举办企业的以工补农、建农的资金中提取一定数额用于本乡、本村、本组农业技术推广的投入。", "乡 村 组", "农业技术推广", "相应集体经济组织从规定资金中提取的本地投入用途"],
    ["地方制度、责任单位和适用事项", "国家和社会对伤残军人、因公致残人员以及其他为维护国家和人民利益致残的人员实行特别保障，给予优待和抚恤。", "伤残军人 因公致残人员 其他为维护国家和人民利益致残的人员", "优待 抚恤", "国家和社会给予的特别保障"],
    ["地方制度、责任单位和适用事项", "生产建设项目在建设过程中发生的水土流失防治费用，从基本建设投资中列支；", "建设过程中", "基本建设投资", "生产建设项目水土流失防治费用列支"],
    ["地方制度、责任单位和适用事项", "培育和发展矿产资源中介服务组织。", "矿产资源中介服务组织", "培育 发展", "政策支持的发展事项"],
    ["地方制度、责任单位和适用事项", "农村广播电视覆盖网络的建设由县、乡、村三级负责，采取卫星接收、无线转播、有线广播、有线电视等多种技术手段，逐步扩大农村广播电视覆盖面。", "县 乡 村", "农村广播电视覆盖网络", "负责建设的三个层级"],
    ["地方制度、责任单位和适用事项", "本条例关于施工许可、建筑施工企业资质审查和建筑工程发包、承包、禁止转包，以及建筑工程监理、建筑工程安全和质量管理的规定，同时适用于其他专业建筑工程的建筑活动。", "施工许可 建筑施工企业资质审查 禁止转包 建筑工程监理 建筑工程安全和质量管理", "其他专业建筑工程", "相关规定扩展适用的建筑活动"],
    ["地方制度、责任单位和适用事项", "志愿服务的范围主要包括扶贫济困、扶老救孤、恤病助残、应急救援、环境保护、文化体育、法律援助、助医助学、拥军优属、治安防范、科普宣传、乡风文明、社区服务、心理咨询、文明劝导和大型赛会等社会公益服务。", "志愿服务", "扶贫济困 扶老救孤 恤病助残 应急救援 环境保护 文化体育 法律援助 助医助学", "主要范围的部分明列项目"],
    ["地方制度、责任单位和适用事项", "倡导为他人提供必要的帮助或者救助，鼓励具备急救技能的公民，对需要急救的人员实施紧急现场救护。", "具备急救技能的公民", "需要急救的人员", "鼓励现场救护中的主体和对象，非一般强制义务"],
    ["地方制度、责任单位和适用事项", "暂住证为持证人在暂住地合法居住的有效证件。", "暂住证", "暂住地合法居住", "限持证人在暂住地的证明用途"],
    ["地方制度、责任单位和适用事项", "森林、林木、林地的经营单位和个人，在其经营范围内承担森林防灭火责任。", "森林 林木 林地", "森林防灭火责任", "经营单位和个人在其经营范围内承担的责任"],
    ["地方制度、责任单位和适用事项", "森林高火险期内，严禁在林区及其边缘吸烟、野炊、烧荒、燃放烟花爆竹、销售燃放孔明灯、上坟烧纸、祭祀送灯、使用明火照明等一切野外用火。", "林区 边缘", "吸烟 野炊 烧荒 上坟烧纸", "限森林高火险期严禁实施的部分行为"],
    ["地方制度、责任单位和适用事项", "管道燃气经营企业对其供气范围内的燃气设施承担运行、维护、抢修和更新改造的责任。", "管道燃气经营企业", "运行 维护 抢修 更新改造", "限供气范围内燃气设施的责任"],
    ["地方制度、责任单位和适用事项", "爱国卫生工作是增强社会卫生意识，消除危害健康因素，改善环境和生活质量，除害防病，提高全民卫生素质和健康水平的社会性卫生活动。", "爱国卫生工作", "增强社会卫生意识 消除危害健康因素 改善环境和生活质量 除害防病", "定义中的工作目标"],
    ["地方制度、责任单位和适用事项", "查获的赌博财物、非法所得和赌具，一律予以没收。", "赌博财物 非法所得 赌具", "没收", "限查获的相应物品"],
    ["地方制度、责任单位和适用事项", "赌博形成的债权、债务，一律无效。", "债权 债务", "无效", "仅限赌博所形成的关系"],
    ["地方制度、责任单位和适用事项", "露天矿山企业开采矿产资源应当按照有关技术规范、规程等采取以下措施，同步开展污染防治、地质灾害防治、水土保持、风险防范等综合治理：（一）根据实际需要采取遮盖、洒水、密闭、局部抽风和安装除尘装置等措施，控制粉尘、扬尘等污染；", "露天矿山企业", "污染防治 地质灾害防治 水土保持", "开采过程中应同步开展的工作"],
    ["地方制度、责任单位和适用事项", "从事餐饮服务的小经营店，其粗加工、烹饪、餐饮具清洗消毒、食品原材料贮存等场所应当有明确区分，加工生食、熟食的用具和容器应当分开使用。", "餐饮服务", "粗加工 烹饪 餐饮具清洗消毒 食品原材料贮存", "小经营店须明确区分的场所用途"],
    ["地方制度、责任单位和适用事项", "中国(湖北)自由贸易试验区工作办公室（以下简称省自贸办）承担省领导小组的日常工作，组织落实自贸试验区改革试点任务，协调自贸试验区有关事务，履行省领导小组赋予的其他工作职责。", "省自贸办", "省领导小组的日常工作", "工作办公室明示承担的职责"],
    ["地方制度、责任单位和适用事项", "自贸试验区加强与沿海沿江港口、“一带一路”沿线港口合作，建立跨区域港口联盟、港航联盟，增强江海联运服务功能。", "自贸试验区", "跨区域港口联盟 港航联盟", "加强港口合作时建立的联盟"],
    ["地方制度、责任单位和适用事项", "自留地、自留山是集体所有由农户长期占有、使用、收益的农用地，视为家庭承包地。", "自留地 自留山", "家庭承包地", "限集体所有且由农户长期占有使用收益的农用地，按视为规则归类"],
    ["地方制度、责任单位和适用事项", "切实加强贫困地区劳动力职业技能培训和就业指导，组织引导贫困地区农村富余劳动力有序转移，关心、帮助解决贫困地区农民工的实际困难。", "贫困地区劳动力", "职业技能培训 就业指导", "应加强的就业服务"],
    ["地方制度、责任单位和适用事项", "分洪区居民避洪，应主要向附近的安全设施转移。", "分洪区居民", "附近的安全设施", "避洪转移的主要目的地"],
    ["地方制度、责任单位和适用事项", "对全体公民进行以爱国主义为核心内容的有关国防观念、国防法律法规知识、国防知识技能等方面的教育，增强公民履行保卫祖国和其他国防义务的自觉性。", "全体公民", "国防观念 国防法律法规知识 国防知识技能", "所列教育的对象及内容"],
    ["地方制度、责任单位和适用事项", "中外合资、合作经营企业和外商独资企业的中国职工的国防教育，由企业工会负责组织实施。", "中外合资 合作经营企业 外商独资企业", "企业工会", "仅核对这类企业中国职工国防教育的组织实施者"],
    ["地方制度、责任单位和适用事项", "禁止违法生产、销售、使用下列农业投入品：（一）剧毒、高毒、高残留农药（含除草剂）；", "生产 销售 使用", "剧毒 高毒 高残留", "禁令限第一项列举农药的违法行为"],
    ["地方制度、责任单位和适用事项", "市政、供电、供水、燃气、通信、防空、交通、消防、绿化、环卫等设施的设置、维修和养护产生的渣土、淤泥、枝叶及其他废弃物，其作业单位应当及时清除。", "设置 维修 养护", "渣土 淤泥 枝叶", "所列设施作业单位应及时清除的废弃物"],
    ["地方制度、责任单位和适用事项", "为了贯彻实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "结合本省实际贯彻实施的上位法"],
    ["地方制度、责任单位和适用事项", "结合地面建筑修建的防空地下室由建设主体修建，纳入基本建设投资计划。", "建设主体", "纳入基本建设投资计划", "限结合地面建筑修建防空地下室的建设方和投资安排"],
    ["地方制度、责任单位和适用事项", "农民专业合作社从事种植养殖业，其种植、养殖环节用电执行农业生产电价。", "种植 养殖", "农业生产电价", "农民专业合作社从事种养业在相应环节的电价"],
    ["地方制度、责任单位和适用事项", "国防动员建设应当建立健全与国防安全需要相适应、与经济社会发展相协调、与突发事件应急机制相衔接的国防动员体系。", "国防动员体系", "国防安全需要 经济社会发展 突发事件应急机制", "仅核对需分别适应、协调和衔接的事项"],
    ["地方制度、责任单位和适用事项", "教师考核结果分为优秀、合格、基本合格、不合格四个等次，记入教师考核档案，作为受聘任教、晋升工资的重要依据。", "教师考核结果", "优秀 合格 基本合格 不合格", "应当记入考核档案的等次"],
    ["地方制度、责任单位和适用事项", "野生动物的保护管理，应当坚持加强资源保护、积极驯养繁殖、合理开发利用的方针，实行统一领导、分级负责的管理制度。", "野生动物的保护管理", "加强资源保护 积极驯养繁殖 合理开发利用", "应坚持的方针"],
    ["地方制度、责任单位和适用事项", "集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县公安局，城市公安分局。", "集会 游行 示威", "县公安局 城市公安分局", "首句限一般情形下举行地的部分主管机关，跨区另计"],
    ["地方制度、责任单位和适用事项", "民用机场净空保护区域，是指为保障航空器在机场安全起飞和降落，按照民用机场净空障碍物限制图的要求划设的一定空间范围。", "民用机场净空保护区域", "民用机场净空障碍物限制图", "界定区域的依据"],
    ["地方制度、责任单位和适用事项", "生产、储存、经营易燃易爆危险品的场所不得与居住场所设置在同一建筑物内，并应当与居住场所保持安全距离。", "生产 储存 经营", "居住场所", "易燃易爆危险品场所禁止同楼设置的另一用途"],
    ["地方制度、责任单位和适用事项", "省人民政府畜牧兽医行政主管部门设立由专业人员组成的畜禽遗传资源委员会，承担本省畜禽遗传资源的鉴定、评估、保护与利用规划论证及有关咨询工作。", "省人民政府畜牧兽医行政主管部门", "畜禽遗传资源委员会", "由主管部门设立的委员会"],
    ["地方制度、责任单位和适用事项", "同一农作物、林木品种在申请新品种保护和品种审定、登记、认定、引种备案、推广、销售时只能使用同一名称。", "农作物 林木", "申请新品种保护 审定 登记 认定 引种备案 推广 销售", "同一品种在相应环节仅能使用同名"],
    ["地方制度、责任单位和适用事项", "本条例第十八条、第二十条第二款、第二十一条以及第二十二条第（一）、（四）、（六）、（七）项关于邮政企业、邮件和邮政车辆的规定，适用于快递企业、快件和快递车辆。", "邮政企业", "快递企业", "仅译本条列举条款中关于邮政企业的规定扩展适用至快递企业这一对应关系"],
    ["地方制度、责任单位和适用事项", "铁路运输企业应当在车站、列车等场所以及网络等媒体公告国家规定的禁止、限制携带和托运物品目录，依法对旅客及其随身携带、托运的行李物品进行安全检查，并有权拒绝不接受安全检查的旅客进站乘车和托运行李物品。", "铁路运输企业", "车站 列车 网络", "应公告国家规定的禁限携带及托运物品目录的渠道"],
    ["地方制度、责任单位和适用事项", "东江湖流域禁止新建不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电以及其他严重污染水环境的生产项目。", "东江湖流域", "小型造纸 制革 印染 染料 炼焦 电镀 石棉 水泥 玻璃 钢铁 火电", "限不符合国家产业政策的禁止新建项目"],
    ["地方制度、责任单位和适用事项", "向农业生产区域排放废气、粉尘或者其他含有有毒有害物质的气体，不得超过国家规定的保护农作物的大气污染物最高允许浓度标准，防止对农作物造成污染和危害。", "废气 粉尘", "大气污染物最高允许浓度标准", "排向农业生产区域时适用的国家保护农作物限值"],
    ["地方制度、责任单位和适用事项", "矿山、金属冶炼、建筑施工和危险物品的生产、经营、储存、装卸单位应当建立并实施安全生产班前会制度，在班前会上交接当班安全事项，由班组长或者交班人员向作业人员提示安全风险，讲解安全行为规范；", "矿山 金属冶炼 建筑施工", "安全生产班前会制度", "须建立并实施的制度"],
    # 条文补录41101 起
    ["法规适用、工作职责和服务内容", "宗教活动场所应当建立并落实安全防范制度，明确治安保卫人员及其职责，安装符合公共安全相关标准和技术要求的物防、技防设施，并保障设施正常运行。", "宗教活动场所", "建立并落实安全防范制度 明确治安保卫人员及其职责", "只列制度与岗位管理事项"],
    ["法规适用、工作职责和服务内容", "农民专业合作社是在农村家庭承包经营基础上，农产品的生产经营者或者农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。", "农民专业合作社", "农产品的生产经营者 提供者 利用者", "后两项指农业生产经营服务的提供或利用主体"],
    ["法规适用、工作职责和服务内容", "动物饲养场应当按照动物疫病净化计划和净化方案进行动物疫病净化。", "动物饲养场", "动物疫病净化计划 净化方案", "仅核对行政合规依据"],
    ["法规适用、工作职责和服务内容", "高层建筑、易燃易爆物品生产储存场所、重要物资仓库、通信和广播电视设施、电力设施、电子设备等可能遭受雷击的建（构）筑物、场所、设施以及高雷击区，必须安装雷电灾害防护装置。", "高层建筑 重要物资仓库 通信和广播电视设施 电力设施", "雷电灾害防护装置", "限可能遭受雷击的所列对象的法定配置要求"],
    ["法规适用、工作职责和服务内容", "歌舞厅、影剧院、网吧、酒吧等公共娱乐场所根据消防安全管理需要投保火灾公众责任险。", "歌舞厅 影剧院 网吧 酒吧", "火灾公众责任险", "根据消防安全管理需要投保的险种"],
    ["法规适用、工作职责和服务内容", "促进家庭教育发展是政府、学校、社会和家庭的共同责任。", "政府 学校 社会 家庭", "促进家庭教育发展", "承担共同责任的各方"],
    ["法规适用、工作职责和服务内容", "志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、卫生保健、科技推广、环境保护、应急救援、治安防范、法律帮助、心理疏导、大型社会公益活动的服务等社会公益服务。", "志愿服务", "扶贫济困 帮老助幼 帮残助弱 支教助学 卫生保健 科技推广 环境保护 应急救援", "志愿服务主要领域"],
    ["法规适用、工作职责和服务内容", "新型墙体材料的推广应用，以城市为重点，逐步向农村推广。", "城市", "农村", "新型墙体材料从重点应用地区向逐步推广地区的方向"],
    ["法规适用、工作职责和服务内容", "本条例所称的植物保护是指对农业有害生物进行预防、治理和控制的活动。", "植物保护", "预防 治理 控制", "定义中针对农业有害生物的活动类型"],
    ["法规适用、工作职责和服务内容", "不准制造、销售禁用的渔具，不准传授禁用的捕鱼方法，不准宣传禁用的渔具、捕鱼方法。", "禁用的渔具", "制造 销售 宣传", "限本条禁用渔具的禁止行为"],
    ["法规适用、工作职责和服务内容", "小型生猪屠宰场定点屠宰证书和定点屠宰标志牌的管理、生猪进场查验登记、委托屠宰、动物疫病检测、肉品品质检验，以及生猪产品的出场记录、质量安全、召回等依照国务院《生猪屠宰管理条例》有关规定执行。", "出场记录 质量安全 召回", "生猪屠宰管理条例", "小型生猪屠宰场产品的相关制度依据"],
    ["法规适用、工作职责和服务内容", "社会科学普及的主要内容包括:(一)马克思列宁主义、毛泽东思想、邓小平理论、\"三个代表\"重要思想、科学发展观、习近平新时代中国特色社会主义思想;(二)法治观念和法律常识;(三)中华民族优秀传统文化;(四)社会科学其他基本知识。", "社会科学普及", "法治观念和法律常识 中华民族优秀传统文化 社会科学其他基本知识", "第二项至第四项的主要内容"],
    ["法规适用、工作职责和服务内容", "科学技术普及(以下简称科普)工作是一项社会公益事业，是科学技术工作的重要组成部分，是科教兴湘的一项长期战略任务。", "科学技术普及", "社会公益事业 科学技术工作的重要组成部分", "明示的事业性质和工作归属"],
    ["法规适用、工作职责和服务内容", "省网络安全和信息化议事协调机构负责研究制定本省网络安全和信息化发展战略、宏观规划和重大政策，统筹协调本省网络安全和信息化重大事项和重要工作，推进本省网络安全和信息化法治建设。", "省网络安全和信息化议事协调机构", "发展战略 宏观规划 重大政策", "本省网络安全和信息化政策研究制定职责"],
    ["法规适用、工作职责和服务内容", "重要信息系统运营者应当采购安全可信的网络硬件、软件产品和服务，并与网络产品和服务提供者签订安全保密协议，明确提供者的技术支持和安全保密义务与责任。", "重要信息系统运营者", "网络硬件 软件产品 服务", "须采购安全可信产品和服务的类型"],
    ["法规适用、工作职责和服务内容", "开展重要数据处理的网络运营者应当明确数据安全负责人和管理机构，制定实施数据安全保护方案和数据安全事件应急预案，自行或者委托数据安全服务机构每年开展一次数据安全风险评估，并向网信、公安等有关部门报送风险评估报告。", "开展重要数据处理的网络运营者", "数据安全负责人 管理机构", "应明确的人员和组织"],
    ["法规适用、工作职责和服务内容", "禁止违反法律、法规的规定向耕地排放有毒有害工业、生活废水和未经处理的养殖小区的畜禽粪便或者占用耕地倾倒、堆放城乡生活垃圾、建筑垃圾、医疗垃圾、工业废料及废渣等固体废弃物。", "工业 生活", "耕地", "限违反法律法规向耕地排放有毒有害工业或生活废水的禁止情形"],
    ["法规适用、工作职责和服务内容", "自贸试验区在金融、航运、商贸、专业服务、文化服务、社会服务等现代服务业和新一代信息技术、装备制造等先进制造业领域扩大开放，逐步减少或者取消对国内外投资的准入限制。", "自贸试验区", "金融 航运 商贸 专业服务 文化服务 社会服务 新一代信息技术 装备制造", "扩大开放的领域"],
    ["法规适用、工作职责和服务内容", "加强与\"一带一路\"沿线国家自贸园区合作，探索建立自贸试验区片区与\"一带一路\"沿线自贸园区之间税收互惠制度，以及双方口岸执法机构之间以\"信息互换、监管互认、执法互助\"为基本内容的合作机制。", "沿线国家自贸园区", "税收互惠制度", "限一带一路沿线相关合作，制度处于探索阶段"],
    ["法规适用、工作职责和服务内容", "对举报有功者给予奖励。", "举报有功者", "奖励", "核对首句奖励对象，不区分重奖"],
    ["法规适用、工作职责和服务内容", "工会、共产主义青年团、妇女联合会以及其他有关社会团体，结合各自工作对象的特点，协助人民政府开展国防教育。", "工会 共产主义青年团 妇女联合会", "国防教育", "结合工作对象特点协助人民政府开展的教育"],
    ["法规适用、工作职责和服务内容", "国防教育应当向全社会普及，重点对领导干部、青少年学生和民兵、预备役人员开展国防教育。", "领导干部 青少年学生 民兵 预备役人员", "国防教育", "重点教育对象，不限于这些对象"],
    ["法规适用、工作职责和服务内容", "为贯彻实施《中华人民共和国人民防空法》（以下简称《人民防空法》），结合本省实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "本省制定办法所实施的上位法"],
    ["法规适用、工作职责和服务内容", "矿山特种作业人员的考核，按照国家《特种作业人员安全技术考核管理规则》的规定进行，未取得特种作业人员操作资格证书的，不准上岗作业。", "矿山特种作业人员", "特种作业人员安全技术考核管理规则", "考核所依据的规范"],
    ["法规适用、工作职责和服务内容", "封山育林是指对具有天然下种或者萌蘖能力的疏林地、无立木林地、宜林地、灌丛实施封禁，保护植物的自然繁殖生长，并辅以人工促进手段，促使恢复形成森林或者灌草植被；", "封山育林", "疏林地 无立木林地 宜林地 灌丛", "限具有天然下种或萌蘖能力的对象"],
    ["法规适用、工作职责和服务内容", "工伤保险基金存入社会保障基金财政专户并按照同期城乡居民储蓄存款利率计息，所得利息全部转入工伤保险基金。", "所得利息", "工伤保险基金", "存入财政专户的工伤保险基金利息全部转入该基金"],
    ["法规适用、工作职责和服务内容", "发挥优秀企业家示范带动作用，树立企业家先进典型，按照规定表彰优秀企业家，营造尊重企业家价值、鼓励企业家创新、发挥企业家作用的社会氛围，增强企业家的荣誉感和社会价值感。", "优秀企业家", "示范带动作用 按照规定表彰", "发挥示范作用并按规定给予表彰"],
    ["法规适用、工作职责和服务内容", "社会养老保险以中华人民共和国居民身份证号作为被保险人唯一和终身的社会保障号。", "社会养老保险", "中华人民共和国居民身份证号", "被保险人唯一终身社会保障号的来源"],
    ["法规适用、工作职责和服务内容", "对行政执法责任制落实情况的监督，包括行政执法主体资格认证、行政执法人员持证上岗和资格管理、行政裁量权基准等。", "行政执法责任制", "行政执法主体资格认证 行政执法人员持证上岗 资格管理", "对制度落实的监督事项"],
    ["法规适用、工作职责和服务内容", "对行政执法全过程记录制度落实情况的监督，包括行政执法具体操作流程的制定和对登记立案、监督检查、调查取证、行政决定等活动的全过程记录的情况。", "行政执法全过程记录制度", "登记立案 监督检查 调查取证", "所列监督涉及的执法环节"],
    ["法规适用、工作职责和服务内容", "涉密计算机信息系统按照所处理信息的最高密级，由低到高分为秘密、机密、绝密三个等级，并实行涉密计算机信息系统分级保护。", "涉密计算机信息系统", "秘密 机密 绝密", "仅核对以所处理信息最高密级划分的名称"],
    ["法规适用、工作职责和服务内容", "全社会成员应当自觉遵守禁止食用野生动物的规定，移风易俗，养成科学健康文明的生活方式。", "全社会成员", "遵守禁止食用野生动物的规定 移风易俗", "公民生活方式要求"],
    ["法规适用、工作职责和服务内容", "代表提出建议、批评和意见是执行代表职务，参加管理本自治区地方性事务*、*经济和文化事业、社会事务的一项重要工作。", "代表", "建议 批评 意见", "向有关机关提出所列事项系执行代表职务"],
    ["法规适用、工作职责和服务内容", "禁止利用体育经营项目和场所进行宣扬迷信邪说、淫秽色情和渲染恐怖暴力等危害群众身心健康的活动。", "体育经营项目 场所", "宣扬迷信邪说 淫秽色情 渲染恐怖暴力", "禁止利用体育经营项目及场所开展的有害活动"],
    ["法规适用、工作职责和服务内容", "加强农业社会化服务组织培育，支持其开展种苗繁育、鲜叶采摘、茶树修剪、病虫草害防控、农业投入品配送、机械作业等六堡茶产业社会化服务。", "农业社会化服务组织", "鲜叶采摘 茶树修剪 农业投入品配送", "支持开展的服务事项"],
    ["法规适用、工作职责和服务内容", "禁止猎捕、收购、销售国家和自治区明令保护的有利于农作物的动物，并保护其栖息、繁殖场所。", "有利于农作物的动物", "猎捕 收购 销售", "仅对国家和自治区明令保护的对象判断禁止行为"],
    ["法规适用、工作职责和服务内容", "集体资产可以按照所有权和经营权分离的原则，采取多种经营方式，实行有偿使用。", "集体资产", "所有权和经营权分离 有偿使用", "集体资产可以采用的原则和使用方式"],
    ["法规适用、工作职责和服务内容", "下列事项必须经集体经济组织成员大会或者代表大会讨论通过：1.农村集体经济组织年度财务预算、决算；", "年度财务预算 决算", "成员大会 代表大会", "两个议事途径任选其一讨论通过，限农村集体经济组织"],
    ["法规适用、工作职责和服务内容", "北海银滩核心保护区的陆域以建设沿海防护林、滨海景观为主，提高植被覆盖率，保持植物多样性，绿化美化环境。", "北海银滩核心保护区", "沿海防护林 滨海景观", "陆域建设的重点"],
    ["法规适用、工作职责和服务内容", "代表资格审查的主要内容：1.当选代表是否符合宪法、法律规定的代表的基本条件；", "代表资格审查", "宪法 法律", "首项审查当选代表基本条件的依据"],
    ["法规适用、工作职责和服务内容", "新建人民防空工程应当与城市地下空间开发利用相结合，与地面设施建设相衔接。", "新建人民防空工程", "城市地下空间开发利用 地面设施建设", "首句仅核对相结合和相衔接的规划对象"],
    ["法规适用、工作职责和服务内容", "依法应当结合民用建筑修建的防空地下室，建设单位应当将其与主体工程同步修建，其建设规模和投资规模纳入基本建设计划。", "建设单位", "建设规模 投资规模", "依法结合民用建筑修建防空地下室时纳入计划的两项规模"],
    ["法规适用、工作职责和服务内容", "城市人民政府应当组织制定城市人口防空疏散计划。", "城市人民政府", "城市人口防空疏散计划", "首句仅判断组织制定机关"],
    ["法规适用、工作职责和服务内容", "公共服务行业用字以规范汉字为基本的服务用字。", "公共服务行业", "规范汉字", "基本服务用字"],
    ["法规适用、工作职责和服务内容", "申请举行的集会、游行、示威，有下列情形之一的，不予许可：（一）反对宪法所确定的基本原则的；", "集会 游行 示威", "反对宪法所确定的基本原则", "适用不予许可的第一项"],
    ["法规适用、工作职责和服务内容", "举行集会、游行、示威有下列情形之一的，人民警察应当予以制止：（一）未依法申请或者申请未获许可的；", "集会 游行 示威", "未依法申请 申请未获许可", "人民警察应制止的第一项两个分支，指依法须申请的活动"],
    ["法规适用、工作职责和服务内容", "企业单位支付技术贸易费用，按实际发生额计入生产成本。", "企业单位", "生产成本", "支付的技术贸易费用按实际发生额计入的科目"],
    ["法规适用、工作职责和服务内容", "建立自然保护区，要注意保护不同自然地带的典型综合体，以保护热带、亚热带珍稀动植物为重点，为科研、教学提供实验研究基地。", "自然保护区", "热带 亚热带", "建立时重点保护的珍稀动植物所属气候带"],
    ["法规适用、工作职责和服务内容", "本条例具体应用中的问题由广西军区负责解释。", "广西军区", "本条例具体应用中的问题", "负责解释的机关和范围"],
    ["法规适用、工作职责和服务内容", "海洋环境质量评价内容包括海洋化学、海洋生物与生态以及近岸海洋环境状况、主要入海河口和排污口污染物排放等基本情况。", "海洋环境质量评价", "海洋化学 海洋生物与生态 近岸海洋环境状况", "主要内容"],
    ["法规适用、工作职责和服务内容", "禁止在渔港内进行明火作业或者燃放烟花爆竹。", "渔港", "明火作业 燃放烟花爆竹", "港内禁止行为"],
    ["法规适用、工作职责和服务内容", "烟草制品生产企业必须在其生产的卷烟、雪茄烟包装上标明焦油含量等级和\"吸烟有害健康\"中文字样。", "卷烟 雪茄烟", "焦油含量等级 吸烟有害健康", "生产企业须在包装上标注等级及相应中文警语"],
    ["法规适用、工作职责和服务内容", "特种行业经营者法定代表人或者负责人为治安责任人，负责治安防范工作。", "法定代表人 负责人", "治安责任人", "特种行业经营者所列身份对应的责任，不涉及共同责任人分支"],
    ["法规适用、工作职责和服务内容", "新安装的乘客电梯，制造单位应当配备具有运行参数采集和网络远程传输功能的监测装置**，**并提供标准数据接口。", "新安装的乘客电梯", "制造单位", "本条设备配备义务的产品范围和承担主体"],
    ["法规适用、工作职责和服务内容", "自治区拓宽知识产权对外交流合作渠道，推动与共建“一带一路”国家、地区和相关国际组织的交流合作，建设面向东盟国家、区域全面经济伙伴关系协定成员国等的国际知识产权开放合作平台，提升知识产权对外开放合作水平。", "知识产权", "国家 地区 相关国际组织", "共建一带一路交流合作对象范围"],
    ["法规适用、工作职责和服务内容", "自治区、设区的市、县（市、区）科协由所属自然科学、技术科学、工程技术及其相关学科的学会（协会）和下一级科协组成。", "科协", "自然科学 技术科学 工程技术", "组成学会所属的部分学科"],
    ["法规适用、工作职责和服务内容", "计划免疫对象不按规定进行预防接种的，应当责令限期接种。", "不按规定进行预防接种", "责令限期接种", "仅列计划免疫对象违规后的行政处理"],
    ["法规适用、工作职责和服务内容", "农业合作试验区以建立良种引进繁育，农产品生产、加工、销售，农业科学研究、农业科技信息服务体系和标准化示范基地为目标，建设成为海峡两岸农业技术交流与产业、项目合作的平台。", "农业合作试验区", "生产 加工 销售", "农产品相关领域"],
    ["法规适用、工作职责和服务内容", "本省加强与有关省、自治区、直辖市反间谍工作的协作交流，推动实现信息互通、资源共享、处置联动，有效防范、制止和惩治间谍行为，共同维护国家安全。", "有关省 自治区 直辖市", "信息互通 资源共享 处置联动", "地区协作交流的目标"],
    ["法规适用、工作职责和服务内容", "国防教育的主要内容：学习国防理论、国防战略、国防历史、国防时事、国防精神、国防法制、国防体育、国防科技和国防常识等方面的知识，开展国防技能培训。", "国防教育", "国防理论 国防历史 国防时事 国防法制 国防体育", "明列的教育内容范围"],
    ["法规适用、工作职责和服务内容", "省、市、县、自治县、市辖区实行国防教育联席会议制度，负责国防教育的领导、监督和协调工作。", "省 市 县 自治县 市辖区", "国防教育联席会议制度", "实行该制度的层级"],
    ["法规适用、工作职责和服务内容", "革命历史纪念馆(堂)和烈士陵园等，应当作为国防教育活动场所。", "革命历史纪念馆(堂) 烈士陵园", "国防教育活动场所", "应当作为教育场所的机构"],
    ["法规适用、工作职责和服务内容", "鼓励经营者制定严于国家及本办法规定的\"三包\"标准。", "经营者", "三包", "鼓励制定严于国家及本办法规定的标准"],
    ["法规适用、工作职责和服务内容", "集会、游行、示威的主管机关，是集会、游行、示威举行地的市、县、自治县公安局。", "集会 游行 示威", "自治县公安局", "首句一般情形下举行地为自治县时的主管机关"],
    ["法规适用、工作职责和服务内容", "禁止任何人采取暴力、胁迫、收买或其他方法迫使他人参加集会、游行、示威，或阻止他人退出集会、游行、示威。", "暴力 胁迫 收买", "迫使他人参加 阻止他人退出", "限集会游行示威中禁止以所列方法干预他人意愿的行为"],
    # 条文补录41201 起
    ["地方机构、程序依据及政策事项", "省人民政府和海南军区领导本省征兵工作，根据国务院、中央军委的征兵命令，确定市、县、自治县每年征集新兵的数量、范围、时间和其他要求。", "省人民政府 海南军区", "本省征兵工作", "仅核对领导机关归属"],
    ["地方机构、程序依据及政策事项", "本条例所称林木种质资源库，是指收集和保存林木种质资源的场所,包括原地保存、异地保存、设施保存等方式。", "林木种质资源库", "原地保存 异地保存 设施保存", "法定定义所列的方式名称"],
    ["地方机构、程序依据及政策事项", "法制宣传教育的对象是一切有接受教育能力的公民。重点是领导干部、公务员、青少年、农民、社区居民和企业经营管理人员。", "法制宣传教育", "领导干部 公务员 青少年 农民 社区居民 企业经营管理人员", "以有接受教育能力为前提的重点人群"],
    ["地方机构、程序依据及政策事项", "社会治安综合治理的目标是：社会稳定，重大恶性案件和多发性案件得到控制并逐步下降，社会丑恶现象减少，治安秩序良好，群众有安全感。", "社会治安综合治理", "社会稳定 社会丑恶现象减少 治安秩序良好", "列明的部分治理目标"],
    ["地方机构、程序依据及政策事项", "每年从省保险组织的人身意外伤害保险费中提取适当比例，作为支持维护社会治安群防群治工作和同违法犯罪分子作斗争致伤致残人员善后工作的专项开支。", "人身意外伤害保险费", "群防群治工作 致伤致残人员善后工作", "每年适当提取后的专项用途，人员限同违法犯罪分子斗争所致"],
    ["地方机构、程序依据及政策事项", "禁止在红树林湿地内排放有毒有害物质，排放不符合水污染物排放标准的工业废水、生活污水及其他污染湿地的废水、污水，倾倒、堆放、丢弃、遗撒固体废物，或者设置排污口。", "红树林湿地", "工业废水 生活污水", "禁止排放不符合水污染物排放标准的污水类别"],
    ["地方机构、程序依据及政策事项", "船舶载运易散发有毒有害气体、粉尘物质等货物，应当按照规定采取密闭或者其他防护措施。", "船舶", "密闭 其他防护措施", "载运首句所列货物时按规定采用的替代选项"],
    ["地方机构、程序依据及政策事项", "自贸试验区片区管理机构推进改革试点具体工作，决定本片区与自贸试验区改革相关的重大问题；", "自贸试验区片区管理机构", "推进改革试点具体工作 决定本片区与自贸试验区改革相关的重大问题", "首段工作职责"],
    ["地方机构、程序依据及政策事项", "县级和乡级的人民代表大会的代表名额分配到选区，按选区进行选举。", "县级 乡级", "选区", "本级人大代表名额分配与进行选举的单位"],
    ["地方机构、程序依据及政策事项", "根据县域农业产业特色、森林资源、草资源、水域资源和水利设施分布等情况，科学合理、因地制宜设置县、乡（镇）或者区域性国家农业技术推广机构。", "县域农业产业特色 森林资源 草资源 水域资源 水利设施分布", "国家农业技术推广机构", "因地制宜设置推广机构的考虑因素"],
    ["地方机构、程序依据及政策事项", "《四川省人民代表大会常务委员会关于〈四川省《中华人民共和国土地管理法》实施办法〉第八条第一项的解释》同时废止。", "第八条第一项的解释", "同时废止", "仅指本条列明的四川省人大常委会解释，不废止被解释条款"],
    ["地方机构、程序依据及政策事项", "养殖生产者应保护水域生态环境，科学确定养殖密度，合理投饵、施肥、使用渔药和渔饲料，不得使用含有毒有害物质的饵料、渔药和渔饲料。", "养殖生产者", "水域生态环境", "核对保护义务主体及对象"],
    ["地方机构、程序依据及政策事项", "矿山企业安全工作人员应经矿山企业的主管部门培训合格，具备必要的矿山安全专业知识和矿山安全工作经验，胜任现场安全检查工作。", "矿山企业安全工作人员", "培训合格 矿山安全专业知识 矿山安全工作经验", "主管部门培训和知识经验条件"],
    ["地方机构、程序依据及政策事项", "矿山建设工程进行可行性研究和总体设计时，应对矿山开采的安全条件进行论证。", "可行性研究 总体设计", "矿山开采的安全条件", "矿山建设工程要求论证的阶段及对象"],
    ["地方机构、程序依据及政策事项", "损坏草原围栏、牲畜棚圈等设施的，或者破坏人工草地、牧草种子基地和试验示范基地的，应予赔偿。", "草原围栏 牲畜棚圈", "赔偿", "限损坏对应设施的责任"],
    ["地方机构、程序依据及政策事项", "高速公路的交通安全管理另行规定。", "高速公路", "另行规定", "该类道路交通安全管理的规范安排"],
    ["地方机构、程序依据及政策事项", "使用土地的单位和个人，有防止该土地沙化的义务。", "单位 个人", "防止该土地沙化", "使用土地者承担的一般义务"],
    ["地方机构、程序依据及政策事项", "本条例所称中医药，是包括汉族和少数民族医药在内的我国各民族医药的统称，是反映中华民族对生命、健康和疾病的认识，具有悠久历史传统和独特理论及技术方法的医药学体系。", "中医药", "汉族 少数民族", "定义包括的医药来源"],
    ["地方机构、程序依据及政策事项", "省人民代表大会通过的地方性法规，以省人民代表大会公告予以公布。", "省人民代表大会通过的地方性法规", "省人民代表大会公告", "公布方式"],
    ["地方机构、程序依据及政策事项", "禁止向耕地、林地、草地等农用地排放、倾倒、堆存重金属或者其他有毒有害物质含量超标的污水、污泥，以及可能造成土壤污染的清淤底泥、尾矿、矿渣、生活垃圾、工业废弃物等。", "耕地 林地 草地", "排放 倾倒 堆存", "禁止对所列农用地实施相关行为，限超标污水污泥情形"],
    ["地方机构、程序依据及政策事项", "本条例中有关用语的含义为：\"地质灾害\"，是指由于自然产生和人为诱发的崩塌、滑坡、泥石流、地面塌陷、地裂缝、地面沉降等对人民生命和财产安全造成危害的地质现象。", "地质灾害", "崩塌 滑坡 泥石流 地面塌陷 地裂缝 地面沉降", "仅核对定义中的灾害类型"],
    ["地方机构、程序依据及政策事项", "推行房屋建筑和市政基础设施工程施工图设计文件联合审查制度，将消防、人防、雷电防护装置等专项设计的技术审查并入施工图设计文件联合审查，由施工图审查机构统一进行技术审查，分专业出具审查报告，提高审查质量和效率。", "房屋建筑 市政基础设施工程", "消防 人防 雷电防护装置", "施工图联合审查并入的专项设计范围"],
    ["地方机构、程序依据及政策事项", "依托国家统一平台，按照区域应用协同需求，与其他省、自治区、直辖市共同促进公共数据共享交换平台建设，支撑区域公共数据共享共用、业务协同和应用场景开发。", "其他省 自治区 直辖市", "公共数据共享交换平台建设", "依托国家统一平台共同促进的工作"],
    ["地方机构、程序依据及政策事项", "按照国家部署，加快实施\"东数西算\"工程，与重庆市共同建设全国一体化算力网络国家枢纽节点，优化数据中心和存储算力资源布局，培育国家级数据中心集群，引导数据中心集约化、规模化、绿色化发展，推动算力、算法、数据集约化和服务化创新，加快融入全国一体化大数据中心协同创新体系。", "重庆市", "全国一体化算力网络国家枢纽节点", "本省共同建设的合作地区与建设对象"],
    ["地方机构、程序依据及政策事项", "专业标准化技术委员会是在省、市（州）标准化行政主管部门的指导下，在一定专业领域从事标准化工作的技术组织。", "专业标准化技术委员会", "标准化行政主管部门", "专业领域技术组织的指导机关"],
    ["地方机构、程序依据及政策事项", "专业标准化技术委员会的工作任务是：负责组织提出本专业领域标准化工作的建议；参与本专业国家标准、行业标准和地方标准的制订和修订；", "国家标准 行业标准 地方标准", "制订 修订", "技术委员会参与本专业标准的环节"],
    ["地方机构、程序依据及政策事项", "民用航空无线电台（站）电磁环境保护区域，是指为保障民用航空无线电台（站）正常工作，由民用航空无线电台（站）所在地的空中交通管制部门按照国家相关行业标准或者技术规范划定的地域和空间范围。", "空中交通管制部门", "国家相关行业标准 技术规范", "限台站所在地主管部门划定保护区域所依据的规范类别"],
    ["地方机构、程序依据及政策事项", "军民合用机场民用部分的净空及电磁环境保护，适用于本条例。", "军民合用机场民用部分", "净空 电磁环境保护", "本条例适用的保护事项"],
    ["地方机构、程序依据及政策事项", "车辆在公路渡口上、下渡船的过程中发生的事故按照道路交通安全事故处理；公路渡口的渡船在航行、停泊过程中发生的事故按照水上交通安全事故处理。", "航行 停泊", "水上交通安全事故", "限公路渡口渡船所列过程的事故处理类别，不含车辆上下渡船"],
    ["地方机构、程序依据及政策事项", "河道采砂许可证分为正本和副本，正本悬挂在采砂现场或者采砂机具上指定位置，副本留存备查。", "正本", "采砂现场 采砂机具", "该省采砂许可证正本悬挂的备选指定位置"],
    ["地方机构、程序依据及政策事项", "举办商贸、展览、文体、演出等具有火灾危险的大型会议或者群众性活动，承办者应当明确消防安全责任分工，按照消防技术标准和管理规定配置消防设施、器材并组织检验、维修，确保完好有效，制定针对性的灭火和应急疏散预案并专门组织演练，保证疏散通道、安全出口和消防车通道畅通。", "商贸 展览 文体 演出", "消防安全责任分工", "承办具有火灾危险的大型会议或群众性活动时应明确的事项"],
    ["地方机构、程序依据及政策事项", "凡生产经营的蚕种，应当在包装上注明生产单位、生产许可证号、品种、卵量、生产年季、批次、有效期限等，并贴附蚕种质量合格证。", "包装", "生产单位 生产许可证号 品种 卵量 生产年季 批次 有效期限", "生产经营蚕种的包装标注事项"],
    ["地方机构、程序依据及政策事项", "长江防护林体系建设，以长江为主线，以流域水系为单元，通过恢复和增加森林植被，多林种、多树种合理配置，乔灌草并重，网带片点有机结合，建成以防护效益为主的生态经济型林业工程。", "长江防护林体系建设", "流域水系", "建设的组织单元"],
    ["地方机构、程序依据及政策事项", "长江防护林体系建设包括人工造林、飞机播种造林、封山育林和低产低效林改造。", "长江防护林体系建设", "人工造林 飞机播种造林 封山育林 低产低效林改造", "列举建设项目"],
    ["地方机构、程序依据及政策事项", "长江防护林体系建设以县为单位负责实施，以乡为单位实行项目负责人、技术负责人和施工负责人责任制，保证建设进度和质量。", "乡", "项目负责人 技术负责人 施工负责人", "按乡实行责任制的岗位"],
    ["地方机构、程序依据及政策事项", "长江防护林体系建设实行国家投资和群众投资、投劳相结合，鼓励社会团体、经济组织和民间筹资营造长江防护林。", "社会团体 经济组织 民间", "筹资营造长江防护林", "鼓励筹资的主体"],
    ["地方机构、程序依据及政策事项", "在不影响长江防护林功能的前提下，鼓励开展林下种植业、养殖业和森林旅游业等多种经营活动。", "不影响长江防护林功能", "林下种植业 养殖业 森林旅游业", "满足前提时鼓励的经营类型"],
    ["地方机构、程序依据及政策事项", "前条（一）项所称企业劳动标准是指：（一）劳动报酬，包括工资标准、最低工资、工资支付办法和增减幅度、延长工作时间付酬标准及特殊情况下工资标准等；", "劳动报酬", "工资标准 最低工资 工资支付办法 延长工作时间付酬", "企业劳动标准列举的报酬事项"],
    ["地方机构、程序依据及政策事项", "产品质量监督检验所需样品，由质量监督或监督检验人员持产品质量监督检验凭证按规定数量向受检单位随机抽取。", "质量监督 监督检验人员", "产品质量监督检验凭证", "限质量监督或监督检验人员须持有的凭证"],
    ["地方机构、程序依据及政策事项", "常务委员会讨论决定事项，以决议、决定的形式表示；批准地方性法规、自治条例、单行条例，以决议的形式表示。", "地方性法规 自治条例 单行条例", "决议", "常委会批准相应规范须使用的形式"],
    ["地方机构、程序依据及政策事项", "规模化供水工程应当配备净化消毒设施设备。", "规模化供水工程", "净化消毒设施设备", "首句应配备对象"],
    ["地方机构、程序依据及政策事项", "省、设区的市、自治州的人民代表大会的代表候选人，按选举单位提名产生。", "省 设区的市 自治州", "选举单位", "有关层级代表候选人按选举单位提名"],
    ["地方机构、程序依据及政策事项", "医疗废物集中处置设施应当按照规定安装在线监测装置或者监控装置，保证正常运行。", "医疗废物集中处置设施", "在线监测装置 监控装置", "规定应安装并正常运行的两类选项"],
    ["地方机构、程序依据及政策事项", "土地整治资金来源主要包括：新增建设用地土地有偿使用费、耕地开垦费及指标流转价款、土地复垦费和土地出让金收入用于农业土地开发的部分等。", "土地整治资金", "新增建设用地土地有偿使用费 耕地开垦费 指标流转价款 土地复垦费", "主要资金来源中的部分项目"],
    ["地方机构、程序依据及政策事项", "指标流转价款用于新增耕地指标收购储备和实施补充耕地项目，以及土地整治项目库和新增耕地指标库的建设、运行、维护等。", "指标流转价款", "新增耕地指标收购储备 实施补充耕地项目", "明确列举的支出用途"],
    ["地方机构、程序依据及政策事项", "本条例所保护的地质遗迹，是指古生物化石、岩石矿物、宝玉石及其产地，典型地质剖面、地质构造、地质灾害遗迹、冰川遗迹、温泉、瀑布、丹霞以及岩溶洞穴、峡谷、峰林峰丛等珍贵的、不可再生的地质自然遗产。", "地质遗迹", "古生物化石 岩石矿物 典型地质剖面 地质构造 地质灾害遗迹 冰川遗迹", "本条例保护对象举例"],
    ["地方机构、程序依据及政策事项", "下列重要古生物化石不得擅自买卖：（一）正式命名的古生物种属的模式标本；", "正式命名的古生物种属的模式标本", "不得擅自买卖", "限第一项重要化石交易限制"],
    ["地方机构、程序依据及政策事项", "出租汽车客运经营权有偿使用费纳入地方财政预算管理，专项用于公共汽车客运承担社会公益服务成本的支出、城市公共交通设施建设、公共汽车更新等。", "出租汽车客运经营权有偿使用费", "地方财政预算管理", "该项收入纳入的管理体系"],
    ["地方机构、程序依据及政策事项", "燃气居民用户应当对自购的燃气燃烧器具、连接管道、阀门、减压阀、防泄漏安全保护装置等设施进行日常安全检查。", "燃气居民用户", "燃气燃烧器具 连接管道 阀门 减压阀 防泄漏安全保护装置", "仅核对自购设施日常检查责任范围"],
    ["地方机构、程序依据及政策事项", "农村妇女享有与男子平等的宅基地使用权。", "农村妇女", "宅基地使用权", "与男子平等享有的权利"],
    ["地方机构、程序依据及政策事项", "广播电视覆盖网包括广播电视发射台、转播台、广播电视卫星地球站、卫星地面收转站、微波台（站）、收讯台、监测台（站）及有线广播、有线电视传输网络等。", "广播电视覆盖网", "广播电视发射台 转播台 广播电视卫星地球站 卫星地面收转站 微波台（站） 收讯台 监测台（站）", "覆盖网明列的组成类别"],
    ["地方机构、程序依据及政策事项", "一窗通办和全省通办的政务服务事项,受理或者不予受理的书面凭证由办事指南明确的办理机构出具。", "一窗通办 全省通办", "办事指南明确的办理机构", "受理或不予受理书面凭证的出具主体"],
    ["地方机构、程序依据及政策事项", "为保障射电望远镜正常运行必备的电磁环境划定的保护区域为射电望远镜电磁波宁静区（以下简称电磁波宁静区），电磁波宁静区由核心区、中间区和边远区组成。", "射电望远镜", "电磁波宁静区", "保障正常运行所划电磁环境保护区域的名称"],
    ["地方机构、程序依据及政策事项", "网信、公安、教育、文化和旅游、新闻出版、广播电视、电影等部门组织做好未成年人网络保护工作的宣传教育、监督检查，加强对未成年人正确世界观、人生观、价值观的引导，依法惩处利用网络从事危害未成年人身心健康的活动，提升未成年人对网络信息的甄别能力，提高未成年人的网络素养，为未成年人提供安全、健康的网络环境。", "网信 公安 教育 文化和旅游 新闻出版 广播电视 电影", "宣传教育 监督检查", "未成年人网络保护的部门工作范围"],
    ["地方机构、程序依据及政策事项", "农贸市场、废旧物品收购站、旅游景区、餐馆、商店、酒店等场所的管理者、经营者，负责各自范围内的清洁卫生工作。", "农贸市场 废旧物品收购站 旅游景区 餐馆 商店 酒店", "管理者 经营者", "各自在相应场所范围内对清洁卫生负责"],
    ["地方机构、程序依据及政策事项", "禁止毁林开垦，禁止毁林采石、采砂、采土、采种和违反操作技术规程采脂、挖笋、掘根、剥树皮以及过度修枝等毁林行为。", "毁林", "开垦 采石 采砂 采土 采种", "明列禁令所涉行为"],
    ["地方机构、程序依据及政策事项", "森林、林木、林地流转是指森林、林木的所有权人、使用权人或者林地的使用权人，不改变林地所有权性质和用途，依法将森林、林木的所有权、使用权或者林地使用权的全部或者部分转移给他人的行为。", "森林 林木", "所有权人 使用权人", "定义中有权流转的主体类别，不含林地所有权"],
    ["地方机构、程序依据及政策事项", "民兵、预备役人员的政治教育采取集中教育与其他教育方式相结合的办法进行，并保证人员、时间、内容的落实。", "政治教育", "人员 时间 内容", "组织教育时要求落实的事项"],
    ["地方机构、程序依据及政策事项", "地方气象事业主要包括：天气和气候监测、信息收集与传输、加工处理与服务系统，气象灾害防御系统，应对气候变化系统，气候资源开发利用和保护，农村气象科技服务网等。", "地方气象事业", "天气和气候监测 气象灾害防御系统 应对气候变化系统", "地方气象事业的部分主要内容"],
    ["地方机构、程序依据及政策事项", "无偿献血的血液必须用于临床，不得买卖。", "无偿献血的血液", "临床", "唯一法定用途，不涉及具体操作"],
    ["地方机构、程序依据及政策事项", "科普工作的对象是全体公民，重点是青少年、农村干部群众。", "科普工作", "青少年 农村干部群众", "面向全体公民的重点对象"],
    ["地方机构、程序依据及政策事项", "本省将红色资源传承弘扬融入贵州文化品牌建设，利用机场、车站、码头以及行业窗口等公共空间开展红色资源宣传。", "机场 车站 码头 行业窗口", "红色资源宣传", "本省用于宣传的公共空间"],
    ["地方机构、程序依据及政策事项", "节约能源（以下简称节能）是指加强用能管理，采取技术上可行、经济上合理以及环境和社会可以承受的措施，从能源生产到消费的各个环节，降低消耗、减少损失和污染物排放、制止浪费，有效、合理地利用能源。", "节约能源", "技术上可行 经济上合理 环境和社会可以承受", "定义列明的措施条件"],
    ["地方机构、程序依据及政策事项", "国务院规定范围内的信件寄递业务，由邮政企业专营。", "信件寄递业务", "邮政企业", "国务院规定范围内业务的专营主体"],
    ["地方机构、程序依据及政策事项", "三江并流遗产地的保护管理经费及基础设施建设经费，通过政府投入、民间投资、社会捐助、国际援助、门票收入等多种渠道筹集，专款专用。", "保护管理经费 基础设施建设经费", "政府投入 民间投资 社会捐助 国际援助 门票收入", "三江并流遗产地的经费筹集渠道"],
    ["地方机构、程序依据及政策事项", "本条例也适用于民族自治地方以外的民族乡和其他少数民族聚居地方。", "民族乡 其他少数民族聚居地方", "民族自治地方以外", "扩展适用的地区及位置限定"],
    ["地方机构、程序依据及政策事项", "招聘警务辅助人员，同等条件下优先聘用烈士、因公牺牲人民警察和警务辅助人员的配偶、子女，退役军人，退出国家综合性消防救援队伍的救援人员，见义勇为人员等。", "退役军人 见义勇为人员", "优先聘用", "招聘警务辅助人员时同等条件下优先的部分对象"],
    # 条文补录41301 起
    ["制度、人员、事项和地区的法定对应", "促进种业自主创新、原始创新，加强种业知识产权保护，建立健全跨区域、跨部门联动保护和行政司法协同保护机制，维护育种领域知识产权权利人合法权益。", "种业知识产权保护", "跨区域 跨部门", "建立联动保护机制的协作范围"],
    ["制度、人员、事项和地区的法定对应", "农药的经营，按照国务院《农药管理条例》、《危险化学品安全管理条例》的规定办理。", "农药的经营", "农药管理条例 危险化学品安全管理条例", "条文指定的两项办理依据"],
    ["制度、人员、事项和地区的法定对应", "动物疫病预防实行免疫证、卡、免疫标识和免疫档案管理制度。", "动物疫病预防", "免疫证 免疫标识 免疫档案", "明列管理凭证和档案"],
    ["制度、人员、事项和地区的法定对应", "劳动监察采取巡视检查、举报专查、专项监察等方式进行。", "劳动监察", "巡视检查 举报专查 专项监察", "法定监察方式举例"],
    ["制度、人员、事项和地区的法定对应", "地质环境保护工作包括地质环境影响评价，地质环境监测，地质灾害防治，矿山、工程、水文等地质环境治理，地质遗迹和古生物化石保护。", "地质环境保护工作", "地质环境影响评价 地质环境监测 地质灾害防治", "主要工作范围"],
    ["制度、人员、事项和地区的法定对应", "在农村开展农产品加工、保鲜、贮藏、运输以及农田机械作业等技术服务的基础设施用地，纳入农业建设用地的管理。", "加工 保鲜 贮藏 运输 农田机械作业", "农业建设用地", "农村相应农产品等技术服务基础设施用地的管理类别"],
    ["制度、人员、事项和地区的法定对应", "技术经营机构中从事技术贸易工作的专业技术人员，可按其从事技术相对应的职称序列评审、聘任。", "专业技术人员", "评审 聘任", "从事技术贸易时可按相应职称序列处理"],
    ["制度、人员、事项和地区的法定对应", "罚没收入上缴国库。", "罚没收入", "国库", "收入应当上缴的去向"],
    ["制度、人员、事项和地区的法定对应", "民族乡是在少数民族聚居的地方建立的乡级行政区域。", "民族乡", "乡级行政区域", "少数民族聚居地设立的该类区域的层级"],
    ["制度、人员、事项和地区的法定对应", "法制宣传教育工作要总体规划，分步实施；条块结合，以块为主；因地制宜，分类指导；学用结合，注重实效。", "法制宣传教育工作", "总体规划 分步实施 因地制宜 分类指导 学用结合 注重实效", "工作原则"],
    ["制度、人员、事项和地区的法定对应", "拆迁安置房、经济适用住房适用本条例商品房的有关规定。", "拆迁安置房 经济适用住房", "商品房", "两类住房参照的本条例规定范围"],
    ["制度、人员、事项和地区的法定对应", "滇池水质适用国家《地表水环境质量标准》（GB3838—2002）。", "滇池水质", "地表水环境质量标准", "适用原文所列国家标准版本"],
    ["制度、人员、事项和地区的法定对应", "管道燃气经营企业对其供气范围内的市政燃气设施、建筑区划红线内居民用户专有燃气设施以外的燃气设施承担运行、维护、抢修和更新改造的责任。", "市政燃气设施 居民用户专有燃气设施以外的燃气设施", "运行 维护 抢修 更新改造", "限企业供气范围，第二类又限建筑区划红线内"],
    ["制度、人员、事项和地区的法定对应", "人民法院可以通过依法提出司法建议和行政审判白皮书、人民检察院可以通过依法提出检察建议等形式，对执法办案中发现的有关矛盾纠纷化解的问题提出建议。", "人民法院", "司法建议 行政审判白皮书", "依法开展相关工作的选用形式"],
    ["制度、人员、事项和地区的法定对应", "社会治安综合治理的基本任务是：动员和组织社会各方面的力量，运用政治的、法律的、行政的、经济的、文化的、教育的等多种手段，整治社会治安，打击犯罪和预防犯罪，保障社会稳定。", "社会治安综合治理", "政治的 法律的 行政的 经济的 文化的", "动员社会力量运用的手段类别"],
    ["制度、人员、事项和地区的法定对应", "国际道路运输包括国际道路旅客运输（包括定期和不定期）和国际道路货物运输（包括普通货物和危险货物）。", "国际道路运输", "国际道路旅客运输 国际道路货物运输", "运输法定类别"],
    ["制度、人员、事项和地区的法定对应", "本条例第六条第一款、第二十三条关于邮件的规定，适用于快件；", "第六条第一款 第二十三条", "快件", "两条关于邮件的规定延伸适用的对象"],
    ["制度、人员、事项和地区的法定对应", "自治区全面持续巩固拓展脱贫攻坚成果，保持主要帮扶政策总体稳定，确保过渡期政策的连续性，实现巩固拓展脱贫攻坚成果同乡村振兴有效衔接。", "主要帮扶政策", "总体稳定", "巩固脱贫成果的政策连续性要求"],
    ["制度、人员、事项和地区的法定对应", "辅警服装和必要的安全防护装备按照有关配备标准，参照人民警察的配发周期进行配发。", "辅警服装", "人民警察的配发周期", "按有关标准发放时的周期参照"],
    ["制度、人员、事项和地区的法定对应", "自治区应当加强反间谍安全防范军民融合发展，推进基础设施共建共享、社会服务保障统筹、军地公共安全合作、边防民防融合建设，巩固军政军民团结，提高反间谍安全防范综合能力。", "自治区", "基础设施共建共享 社会服务保障统筹", "工作协作涉及的公共事务"],
    ["制度、人员、事项和地区的法定对应", "西藏是青藏高原的主体，是重要的国家生态安全屏障。", "西藏", "青藏高原的主体 国家生态安全屏障", "本条确定的地理和生态定位"],
    ["制度、人员、事项和地区的法定对应", "义务教育阶段，以藏语文和国家通用语言文字作为基本的教育教学用语用字，开设藏语文、国家通用语言文字课程，适时开设外语课程。", "义务教育阶段", "藏语文 国家通用语言文字", "本条规定的基本教育教学用语用字"],
    ["制度、人员、事项和地区的法定对应", "人民防空法规教育和人民防空宣传应纳入国防教育和普法规划。", "人民防空法规教育 人民防空宣传", "国防教育 普法规划", "应当纳入的教育及规划"],
    ["制度、人员、事项和地区的法定对应", "城市居民和农牧民的人民防空教育，由城乡基层人民政府组织实施。", "城市居民 农牧民", "城乡基层人民政府", "教育组织实施机关"],
    ["制度、人员、事项和地区的法定对应", "新闻、出版、广播、电影、电视、文化等部门，应履行人民防空宣传教育的义务。", "新闻 出版 广播 电影 电视 文化", "人民防空宣传教育", "相关部门履行的教育义务"],
    ["制度、人员、事项和地区的法定对应", "市辖区、县、乡、民族乡、镇人民代表大会的代表名额分配到选区，按照选区进行选举。", "市辖区 县 乡 民族乡 镇", "选区", "分配代表名额和开展选举的单位"],
    ["制度、人员、事项和地区的法定对应", "事故调查组必要时应聘请专家对有关问题进行鉴定。", "事故调查组", "专家", "必要时聘请开展鉴定的主体"],
    ["制度、人员、事项和地区的法定对应", "本办法所称的野生动物产品是指：野生动物的任何部分及其衍生物。", "野生动物产品", "任何部分 衍生物", "定义中所列两类对象"],
    ["制度、人员、事项和地区的法定对应", "在本自治区集会、游行、示威的主管机关是集会、游行、示威举行地的地、市、县公安处、局。", "集会 游行 示威", "举行地", "本自治区一般情形下确定主管机关的地域依据"],
    ["制度、人员、事项和地区的法定对应", "自治区通过政策支持、科技支撑、资金保障、监测监管、宣传教育等措施，", "自治区", "政策支持 科技支撑 资金保障 监测监管 宣传教育", "加强保护的措施"],
    ["制度、人员、事项和地区的法定对应", "干旱灾害按照区域耕地和草场等受旱的面积与程度以及因干旱导致饮水困难人口的数量，分为轻度干旱、中度干旱、严重干旱、特大干旱四级。", "干旱灾害", "轻度干旱 中度干旱 严重干旱 特大干旱", "仅核对等级名称，灾情认定另计"],
    ["制度、人员、事项和地区的法定对应", "自治区赋予所有改革发展以彰显中华民族共同体意识的意义，以维护统一、反对分裂的意义，以改善民生、凝聚人心的意义，创建全国民族团结进步模范区、高原经济高质量发展先行区、国家生态文明高地、国家固边兴边富民行动示范区。", "改革发展", "维护统一 反对分裂 改善民生", "自治区列举的改革发展意义"],
    ["制度、人员、事项和地区的法定对应", "鼓励、引导公众聚集场所和生产、储存、运输、销售易燃易爆危险品的企业投保火灾公众责任保险。", "公众聚集场所 企业", "火灾公众责任保险", "鼓励引导投保，企业限原文明列危险品行业"],
    ["制度、人员、事项和地区的法定对应", "自治区社会治安综合治理部门根据本条例制定见义勇为人员评定条件和表彰奖励的具体办法。", "自治区社会治安综合治理部门", "评定条件 表彰奖励", "制定见义勇为人员相关办法的责任"],
    ["制度、人员、事项和地区的法定对应", "邮电运输车辆和供通信用自备发电机所需油料，按用油计划保证供应。", "邮电运输车辆 自备发电机", "用油计划", "保障所需油料供应的依据，自备发电机限供通信用"],
    ["制度、人员、事项和地区的法定对应", "邮电部门在自治区内开办的各种邮电业务，应逐步做到藏汉两种语言文字并用。", "邮电业务", "藏汉两种语言文字并用", "自治区内邮电部门逐步实现的服务要求"],
    ["制度、人员、事项和地区的法定对应", "主席团设办公室，作为主席团的办事机构。", "主席团", "办公室", "主席团设立的办事机构"],
    ["制度、人员、事项和地区的法定对应", "省人民代表大会常务委员会通过的决定和任免职人员名单，在《陕西省人民代表大会常务委员会公报》、《陕西日报》和陕西人大网上公布。", "决定 任免职人员名单", "陕西省人民代表大会常务委员会公报 陕西日报 陕西人大网", "省人大常委会通过后公布的载体"],
    ["制度、人员、事项和地区的法定对应", "鼓励企业在健康监测、康复护理、辅助器具、智能看护、应急救援、食品药品等领域，推进老年人适用产品和技术的研发、创新和应用，提高老年人适用产品的供给质量和水平。", "企业", "健康监测 康复护理 辅助器具 智能看护 应急救援 食品药品", "鼓励开发适老产品和技术的领域"],
    ["制度、人员、事项和地区的法定对应", "碘缺乏病的防治采取食用碘盐为主的措施；", "碘缺乏病", "食用碘盐", "原文首项公共卫生政策对应，不涉及个体建议"],
    ["制度、人员、事项和地区的法定对应", "大骨节病、克山病的防治采取改换水源、改善饮食结构和卫生条件等综合措施。", "大骨节病 克山病", "改换水源 改善饮食结构和卫生条件", "原文公共卫生政策的适用范围"],
    ["制度、人员、事项和地区的法定对应", "饮水型地方性氟、砷中毒的防治采取改水降氟、砷的措施，燃煤污染型地方性氟、砷中毒的防治采取控制高氟、砷石煤生活燃用的措施。", "饮水型", "改水", "限饮水型地方性氟砷中毒防治的治理方向"],
    ["制度、人员、事项和地区的法定对应", "地下管线产权单位和由政府投资建设的管线管理使用单位（以下简称地下管线产权、管理单位），负责所属地下管线及其附属设施的日常管理和维护工作，及时修复破损、老化、缺失的地下管线及其附属设施。", "地下管线产权单位 管线管理使用单位", "日常管理 维护", "对应所属管线及其附属设施，管理使用单位限政府投资管线"],
    ["制度、人员、事项和地区的法定对应", "一九九八年六月三十日以前退休的人员，基本养老金仍按国家和本省原规定的退休费计发标准执行。", "一九九八年六月三十日以前退休的人员", "原规定的退休费计发标准", "基本养老金继续适用的国家及本省计发标准"],
    ["制度、人员、事项和地区的法定对应", "新闻、出版、广播、电影、电视、文化等部门应当协助开展人民防空宣传教育。", "新闻 出版 广播 电影 电视 文化", "人民防空宣传教育", "有关部门承担协助职责"],
    ["制度、人员、事项和地区的法定对应", "未成年人保护相关协会通过建立健全、推广未成年人保护相关标准及培训专业人才等方式，履行未成年人保护的社会责任，提高未成年人保护水平。", "未成年人保护相关协会", "推广未成年人保护相关标准 培训专业人才", "履行社会责任的方式"],
    ["制度、人员、事项和地区的法定对应", "对残疾军人、因公致残人员以及其他为维护国家和人民利益致残的人员实行特别保障，给予抚恤和优待。", "残疾军人 因公致残人员 其他为维护国家和人民利益致残的人员", "抚恤 优待", "享受特别保障的对象"],
    ["制度、人员、事项和地区的法定对应", "高速公路沿车辆行驶方向最右侧车道与护栏之间部分为应急车道。", "最右侧车道与护栏之间部分", "应急车道", "沿高速公路行驶方向的车道归类"],
    ["制度、人员、事项和地区的法定对应", "工程咨询单位受委托单位委托，按合同约定向委托单位提供资料信息和咨询意见。", "工程咨询单位", "资料信息 咨询意见", "接受委托后按合同提供的内容"],
    ["制度、人员、事项和地区的法定对应", "勘察单位在勘察作业现场应当采取有效安全防范措施，保证各类管线、设施和周边建筑物、构筑物的安全。", "勘察单位", "管线 设施 周边建筑物 构筑物", "在勘察作业现场应保障安全的对象"],
    ["制度、人员、事项和地区的法定对应", "对不同自然地带的典型森林生态地区、珍贵动物和植物生长繁殖的林区和具有特殊保护价值的其他天然林区，纳入自然保护地体系管理。", "典型森林生态地区 具有特殊保护价值的其他天然林区", "自然保护地体系管理", "明列纳入管理的部分对象"],
    ["制度、人员、事项和地区的法定对应", "依法参加民兵组织、预备役部队服兵役是适龄公民应尽的义务。", "适龄公民", "民兵组织 预备役部队", "依法参加相应组织服兵役的义务范围"],
    ["制度、人员、事项和地区的法定对应", "民兵、预备役部队政治工作的主要任务是保证中国共产党对民兵、预备役部队的领导，保证民兵、预备役人员政治合格，保证民兵、预备役工作任务的完成。", "民兵 预备役部队", "中国共产党", "政治工作首项任务所涉领导关系，后者领导前者"],
    ["制度、人员、事项和地区的法定对应", "禁止在汉江、丹江流域通过水路运输油类、剧毒化学品和国家规定禁止通过内河运输的其他危险化学品。", "汉江 丹江", "油类 剧毒化学品", "流域禁止水路运输的部分品类"],
    ["制度、人员、事项和地区的法定对应", "**物业服务人应当建立和保存与业主权益相关的下列物业服务档案和资料：（一）小区共有部分经营管理档案；", "物业服务人", "小区共有部分经营管理档案", "应建立并保存的第一类档案"],
    ["制度、人员、事项和地区的法定对应", "社会治安综合治理的基本任务是，动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、文化的、教育的多种手段，整治社会治安，打击犯罪和预防犯罪，保障社会稳定。", "社会治安综合治理", "政治的 法律的 行政的 经济的 文化的", "基本任务涉及的手段类别"],
    ["制度、人员、事项和地区的法定对应", "本省加强军用与民用科学技术协调发展，推动军民共用重大科研基地和基础设施布局建设，支持军民创新资源共享、技术交流和成果双向转化应用。", "重大科研基地 基础设施", "布局建设", "本省推动军民共用的公共建设事项"],
    ["制度、人员、事项和地区的法定对应", "股份合作企业的公积金主要用于弥补亏损或者用于转增企业资本；", "公积金", "弥补亏损 转增企业资本", "股份合作企业公积金主要用途，公益金另计"],
    ["制度、人员、事项和地区的法定对应", "抗震救灾所需资金和物资，通过国家救助、生产自救、社会捐赠、公民互助、保险理赔和自筹、信贷等方式解决。", "资金 物资", "国家救助 生产自救 社会捐赠 公民互助 保险理赔 自筹 信贷", "抗震救灾所需资源的解决渠道"],
    ["制度、人员、事项和地区的法定对应", "违反本条例第十六条第（四）、（五）、（六）项规定的，由敦煌市人民政府有关行政部门或者由其根据敦煌莫高窟保护管理机构的意见予以警告、责令改正或者限期恢复原状、赔偿损失，并可依法予以罚款。", "（四） （五） （六）", "敦煌市人民政府有关行政部门", "违反所引第十六条相应项的处理机关，意见征求及处分种类另计"],
    ["制度、人员、事项和地区的法定对应", "国防教育主要是进行国防精神、国防历史、国防法制、国防常识、国防体育和人民防空等一般性知识的教育，使公民都懂得国防的地位和作用、公民的国防义务和权利。", "国防教育", "国防历史 国防法制 国防常识 国防体育", "一般性知识教育的部分内容"],
    ["制度、人员、事项和地区的法定对应", "本条例所称见义勇为人员家属，包括见义勇为人员的配偶、父母、子女，以及依靠见义勇为人员生活的十八周岁以下的弟妹、见义勇为人员自幼依靠其抚养长大现在又必须依靠见义勇为人员生活的其他人员。", "见义勇为人员家属", "配偶 父母 子女", "首组亲属，不含附条件的其他人员"],
    ["制度、人员、事项和地区的法定对应", "要重视发展师范教育，优先办好高、中等师范院校、教师进修院校，并充分发挥其他院校的潜力，培养、培训义务教育所需师资。", "师范教育", "中等师范院校 教师进修院校", "优先办好的部分院校"],
    ["制度、人员、事项和地区的法定对应", "为了实施《中华人民共和国人民防空法》，结合本省实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "本省制定办法明示实施的上位法"],
    ["制度、人员、事项和地区的法定对应", "禁止制作、复制、出版、发布、传播含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自杀、恐怖主义、分裂主义、极端主义等危害未成年人身心健康内容的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物和网络信息等。", "制作 复制 出版 发布 传播", "图书 报刊 电影 广播电视节目 舞台艺术作品 音像制品 电子出版物 网络信息", "仅限含原文所列危害未成年人身心健康内容的作品"],
    ["制度、人员、事项和地区的法定对应", "本省集会、游行、示威的主管机关，是集会、游行、示威举行地的县（市、区）公安局（公安分局）；", "集会 游行 示威", "县（市、区）公安局（公安分局）", "以举行地确定的一般管辖机关，跨区域另计"],
    ["制度、人员、事项和地区的法定对应", "工程造林应当制定林业有害生物防治方案，实行同步规划、同步实施、同步检查验收的制度。", "工程造林", "同步规划 同步实施 同步检查验收", "防治方案的同步管理要求"],
    ["制度、人员、事项和地区的法定对应", "国有苗圃和林木良种繁育基地要发挥科技示范、辐射带动作用，采用新技术、新设备开展生产活动，保质保量完成育苗生产任务。", "国有苗圃 林木良种繁育基地", "科技示范 辐射带动", "要求发挥的作用"],
    ["制度、人员、事项和地区的法定对应", "民兵、预备役工作应当适应国防建设要求和经济社会发展需要，坚持平战结合、劳武结合、军民融合和注重质量的原则。", "民兵、预备役工作", "平战结合 劳武结合 军民融合 注重质量", "工作应坚持的原则"],
    ["制度、人员、事项和地区的法定对应", "依法参加民兵、预备役组织或者以其他形式服预备役是适龄公民应尽的义务，其合法权益受法律保护。", "适龄公民", "合法权益受法律保护", "依法参加原文所列组织或以其他形式服预备役者的权益"],
    ["制度、人员、事项和地区的法定对应", "对符合条件的救助对象，可采取发放临时救助金、发放实物、提供转介服务等方式实施救助。", "符合条件的救助对象", "发放临时救助金 发放实物 提供转介服务", "救助可选方式"],
    ["制度、人员、事项和地区的法定对应", "列入重点监控用水单位名录的用水单位，应当按照国家技术标准和规程，组织开展水平衡测试，改进用水工艺或者方法，提高水的利用率。", "重点监控用水单位名录", "水平衡测试", "列名单位须按标准规程组织的事项"],
    ["制度、人员、事项和地区的法定对应", "水资源贫乏区域，水土流失易发区、沙化区等生态脆弱区域，历史遗留的挖损、塌陷、压占等造成土地严重损毁且难以恢复的区域，安全利用类耕地，易受自然灾害损毁的区域以及滩涂等区域为高标准农田建设限制区域。", "水资源贫乏区域 安全利用类耕地 易受自然灾害损毁的区域", "高标准农田建设限制区域", "只译限制类别的明确对象，禁止区域另计"],
    ["制度、人员、事项和地区的法定对应", "保护区属国家级森林和野生动物类型自然保护区。", "保护区", "国家级森林和野生动物类型自然保护区", "保护区的法定类别"],
    ["制度、人员、事项和地区的法定对应", "青海湖景区范围以国务院批准的《青海湖国家级风景名胜区总体规划》确定的范围为准。", "青海湖景区", "青海湖国家级风景名胜区总体规划", "范围以国务院批准的规划为准"],
    ["制度、人员、事项和地区的法定对应", "青海湖流域生态环境保护以维护生物多样性和保护自然生态系统为目标，以水体、湿地、植被、野生动物为重点，妥善处理生态环境保护与经济建设和农牧民利益的关系，全面规划，统一领导，分级负责，归口管理。", "青海湖流域生态环境保护", "水体 湿地 植被 野生动物", "保护重点"],
    ["制度、人员、事项和地区的法定对应", "乡、民族乡、镇人民代表大会每次会议举行预备会议，通过会议议程、选举主席团和其他事项。", "乡 民族乡 镇", "通过会议议程 选举主席团", "每次人大会议预备会议列明事项"],
    ["制度、人员、事项和地区的法定对应", "批准撤换西宁市、海东市、各自治州人民法院院长职务。", "西宁市 海东市 各自治州", "人民法院院长职务", "批准撤换职务的对应地区，检察机关另计"],
    ["制度、人员、事项和地区的法定对应", "儿童免疫实行有计划的免疫预防接种和预防接种证制度。", "儿童免疫", "有计划的免疫预防接种 预防接种证制度", "原文明列的行政制度"],
    ["制度、人员、事项和地区的法定对应", "儿童计划免疫专用的冷链设备，列入使用单位的固定资产，必须用于儿童计划免疫工作，严禁挪作他用。", "冷链设备", "固定资产", "专用于儿童计划免疫的设备纳入使用单位的资产类别"],
    ["制度、人员、事项和地区的法定对应", "户籍管理机关、托幼机构、小学在办理儿童落户、入托、入学手续时，应当查验《预防接种证》，发现未按规定接种的儿童，应当通知当地预防保健机构及时补种。", "户籍管理机关 托幼机构 小学", "预防接种证", "分别办理儿童落户入托入学时查验的证件"],
    # 条文补录41401 起
    ["地方制度与区域适用事项", "儿童计划免疫预防接种用疫（菌）苗的运输、贮存和使用，必须按照儿童计划免疫技术管理规程进行。", "运输 贮存 使用", "儿童计划免疫技术管理规程", "仅列原文要求适用规程的环节，未涉及具体技术"],
    ["地方制度与区域适用事项", "各级疾病预防控制机构负责人群中的布鲁氏菌病防治工作，完善监测系统，开展调查、监测和预防控制，提高对布鲁氏菌病的防治水平。", "各级疾病预防控制机构", "人群中的布鲁氏菌病防治工作", "仅列主管机构分工"],
    ["地方制度与区域适用事项", "常务委员会参照监督法第九条规定的途径，每年选择若干关系改革发展稳定大局和群众切身利益、社会普遍关注的重大问题，有计划地对法律、法规实施情况组织执法检查。", "常务委员会", "法律 法规", "按年计划组织执法检查的规范类型"],
    ["地方制度与区域适用事项", "运输、装卸、贮存能够散发有毒有害气体或者粉尘物质和散装物料的机动车辆，必须采取密闭或者覆盖、喷淋等防护措施，防止有毒有害气体和粉尘散发、泄漏、抛洒。", "运输 装卸 贮存", "密闭 覆盖 喷淋", "限原文所列货车活动中按规定采取的防护选项"],
    ["地方制度与区域适用事项", "农村、牧区实行计划生育的独生子女户、双女户，在解决宅基地、医疗、社会保险、社会救济等方面，应予照顾。", "独生子女户 双女户", "宅基地 医疗 社会保险 社会救济", "农村牧区实行计划生育的明列家庭应受照顾的事项"],
    ["地方制度与区域适用事项", "归侨的身份，不因其回国时年龄的大小和何时回国而改变。", "归侨的身份", "年龄的大小 何时回国", "回国年龄和时间不改变身份"],
    ["地方制度与区域适用事项", "河湖管护员承担河湖日常巡查、保洁、管护、宣传等工作，发现问题及时向河长湖长或者河长制湖长制办公室、相关部门报告。", "河湖管护员", "日常巡查 保洁 管护 宣传", "承担的日常事项"],
    ["地方制度与区域适用事项", "婴幼儿照护服务机构、早期教育服务机构、校外培训机构和校外托管机构等参照本章有关规定，根据不同年龄阶段未成年人的成长特点和规律，做好未成年人保护工作。", "婴幼儿照护服务机构 早期教育服务机构 校外培训机构 校外托管机构", "未成年人保护工作", "本章规定参照适用的机构及事项"],
    ["地方制度与区域适用事项", "民兵、预备役工作应当适应国防建设需要。坚持平战结合、劳武结合和加强质量建设的原则。", "民兵、预备役工作", "平战结合 劳武结合 加强质量建设", "原文明列原则"],
    ["地方制度与区域适用事项", "科协组织科学技术工作者参与科学技术政策、法规的制定工作，参与与科学技术有关的地方事务的科学决策、民主监督。", "科协", "科学技术政策 法规", "组织科技工作者参与制定的事项"],
    ["地方制度与区域适用事项", "科协在国民中开展以科学知识、科学方法和科学思想教育为主要内容的经常性、群众性的科学技术普及活动，在青少年中开展适合其特点的科学技术活动。", "科学技术普及活动", "科学知识 科学方法 科学思想", "科协开展的经常性群众性活动内容"],
    ["地方制度与区域适用事项", "绿化规划应当包括：天然林（含灌木林）保护、退耕还林还草、防护林建设、自然保护区建设、“四荒”地治理、城乡绿化、草原建设、荒漠化防治等内容，并与有关规划相协调。", "绿化规划", "天然林（含灌木林）保护 退耕还林还草 防护林建设 自然保护区建设", "规划必须包括的部分内容"],
    ["地方制度与区域适用事项", "绩效运行监控主要采用目标比较法，以定量分析和定性分析相结合的方式，将绩效实现情况与绩效目标进行比较，对目标完成、预算执行、组织实施、资金管理等情况进行分析评判。", "绩效运行监控", "定量分析 定性分析", "目标比较法应结合的两类分析方式"],
    ["地方制度与区域适用事项", "人才资源开发实施公开、平等、竞争、择优的人才培养、选拔、任用、激励等制度。", "培养 选拔 任用 激励", "公开 平等 竞争 择优", "人才资源开发的制度和原则"],
    ["地方制度与区域适用事项", "代表提出建议、批评和意见，是法律赋予代表的权利，是反映人民群众的意愿和要求，代表人民参与管理国家事务、监督国家机关工作的重要形式。", "代表", "建议 批评 意见", "法律赋予的提出事项的权利"],
    ["地方制度与区域适用事项", "自治区人民代表大会通过的法规，以自治区人民代表大会公告予以公布。", "自治区人民代表大会通过的法规", "自治区人民代表大会公告", "公布所用形式"],
    ["地方制度与区域适用事项", "民兵、预备役政治工作的主要任务是保证中国共产党对民兵、预备役部队的绝对领导，保证民兵、预备役人员政治合格，保证民兵、预备役工作任务的完成。", "民兵 预备役部队", "中国共产党", "政治工作首项任务所涉绝对领导关系，后者领导前者"],
    ["地方制度与区域适用事项", "民兵维护社会治安应根据民兵的性质和职能赋予其力所能及的任务，不得用民兵代替其他群众性治安防范组织。", "民兵", "其他群众性治安防范组织", "禁止以前者代替后者"],
    ["地方制度与区域适用事项", "公路按其在公路网中的地位分为国道、省道、县道和乡道，并按技术等级分为高速公路、一级公路、二级公路、三级公路、四级公路。", "公路网中的地位", "国道 省道 县道 乡道", "仅按路网地位分类，不混入技术等级"],
    ["地方制度与区域适用事项", "自然保护区主要保护对象是有代表性的自然生态系统和珍稀、濒危野生动植物物种等。", "自然保护区", "有代表性的自然生态系统 濒危野生动植物物种", "部分主要保护对象"],
    ["地方制度与区域适用事项", "自治区对动物疫病实行区域化管理，建立无规定动物疫病区。", "动物疫病", "区域化管理", "自治区采用的管理方式"],
    ["地方制度与区域适用事项", "本条例所称城镇地下管线（以下简称\"地下管线\"），是指敷设于城镇地面以下的供水、排水、燃气、热力、电力、通信、广播电视、工业等管线及其附属设施，以及用于集中敷设上述管线及其附属设施的综合管廊。", "城镇地下管线", "供水 排水 燃气 热力 电力", "限敷设于城镇地面以下的管线用途"],
    ["地方制度与区域适用事项", "市、县（区）、乡（镇）基本农田数量指标，根据自治区土地利用总体规划逐级分解下达。", "市 县（区） 乡（镇）", "自治区土地利用总体规划", "基本农田指标逐级分解下达的依据"],
    ["地方制度与区域适用事项", "妇女享有与男性平等的婚姻家庭权益，享有婚姻自主权。", "妇女", "婚姻家庭权益 婚姻自主权", "前者与男性平等，后者为自主决定权"],
    ["地方制度与区域适用事项", "信教公民在宗教活动场所内举行的礼拜、聚礼、会礼、诵经、圣纪、经忏、斋醮、弥撒、祷告等常规宗教活动，由宗教活动场所组织，按照教义教规进行。", "礼拜 聚礼 会礼 诵经 圣纪 经忏 斋醮 弥撒 祷告", "宗教活动场所组织", "限信教公民在场所内依法举行的常规宗教活动"],
    ["地方制度与区域适用事项", "城市居民及村民的人民防空教育，由城乡基层人民政府组织实施。", "城市居民 村民", "城乡基层人民政府", "相应宣传教育的组织实施者"],
    ["地方制度与区域适用事项", "矿山建设工程新建、改建、扩建和技术改造工程的安全设施必须和主体工程同时设计，同时施工，同时投入生产和使用。", "新建 改建 扩建 技术改造工程", "同时设计 同时施工 同时投入生产", "矿山建设安全设施与主体工程同步的阶段"],
    ["地方制度与区域适用事项", "矿山开采只限在《采矿许可证》规定的范围内，不准超层、越界开采，相邻矿井不准相互贯通。", "超层 越界", "开采", "采矿许可证范围外禁止的开采情形"],
    ["地方制度与区域适用事项", "矿山安全监督员必须掌握矿山安全的法律、法规，熟悉矿山安全技术知识，具有矿山安全工作经验，能胜任矿山安全检查工作。", "矿山安全监督员", "法律 法规", "须掌握的矿山安全规范"],
    ["地方制度与区域适用事项", "自治区支持民营经济组织加强新技术应用，为民营经济组织在重大工程、重大活动、重大项目中开展新技术、新产品、新服务、新模式应用试验提供便利，推动创新成果的产业孵化和推广应用。", "民营经济组织", "重大工程 重大活动 重大项目", "支持新技术应用的主要场景"],
    ["地方制度与区域适用事项", "禁止携带烟花爆竹乘坐汽车、火车、飞机、轮船等公共交通工具；", "汽车 火车 飞机 轮船", "烟花爆竹", "禁止乘坐时携带的物品"],
    ["地方制度与区域适用事项", "禁止在行驶的车辆中燃放烟花爆竹。", "行驶的车辆", "燃放烟花爆竹", "禁令适用的场所及行为"],
    ["地方制度与区域适用事项", "二次供水设施建设应当符合建设技术规程和卫生规范，配置水质净化消毒设施和电子监控设备，无负压设备安装使用符合国家相关标准、规范。", "二次供水设施建设", "建设技术规程 卫生规范", "建设须符合的规范类别"],
    ["地方制度与区域适用事项", "电力调度设施的保护范围：电力调度场所、电力调度通信、电网调度自动化、电网运行控制等设施及其有关辅助设施。", "电力调度设施", "电力调度场所 电力调度通信 电网调度自动化 电网运行控制", "列入保护范围的设施类型"],
    ["地方制度与区域适用事项", "电力交易场所设施的保护范围：计量、报价、交易、结算、监视、复核、预警、信息发布等设施及其有关辅助设施。", "电力交易场所设施", "计量 报价 交易 结算 监视 复核 预警 信息发布", "保护范围中的设施用途"],
    ["地方制度与区域适用事项", "电力专用通讯设施的保护范围：电力专用通信线路（电缆）、通信光纤、微波塔、微波站、载波站、通讯卫星地面站设施及其有关辅助设施。", "电力专用通讯设施", "电力专用通信线路（电缆） 通信光纤 微波塔 微波站 载波站", "法定保护范围内的部分种类"],
    ["地方制度与区域适用事项", "禁止在架空电力线路保护区内实施下列行为：（一）堆放谷物、草料、垃圾、矿渣和易燃、易爆物品以及其它危及电力设施安全的物品；", "架空电力线路保护区", "谷物 草料 垃圾 矿渣", "第一项明列禁止堆放的物品"],
    ["地方制度与区域适用事项", "社会治安综合治理工作坚持打击和防范并举，治标和治本兼顾，重在治本的方针，实行条块结合，以块为主的领导体制，贯彻谁主管、谁负责、专门工作与群众路线相结合的原则。", "社会治安综合治理工作", "打击和防范并举 治标和治本兼顾 重在治本", "所列工作方针"],
    ["地方制度与区域适用事项", "社会治安综合治理的基本任务是：动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、教育的、文化的等多种手段，预防和减少犯罪，维护社会治安秩序，保障社会稳定，为改革开放和社会主义经济建设创造良好的社会环境。", "社会治安综合治理", "政治的 法律的 行政的 经济的 教育的", "动员社会力量运用的手段类别"],
    ["地方制度与区域适用事项", "公民都负有参与社会治安综合治理的责任，发现违法犯罪行为应及时检举、揭发、制止。", "违法犯罪行为", "检举 揭发 制止", "公民发现时应及时履行的原文事项"],
    ["地方制度与区域适用事项", "自治区建立吸毒人员排查登记、查处执行、入所帮教、出所接管、技能培训和就业扶持等相互衔接的服务管理机制，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施，并对戒毒人员实行分类评估、分级管理、综合干预，帮助戒除毒瘾。", "服务管理机制", "技能培训 就业扶持", "相互衔接的社会服务内容"],
    ["地方制度与区域适用事项", "强制隔离戒毒场所应当与强制隔离戒毒人员户籍所在地或者现居住地有关主管部门和组织开展信息对接、所内帮教、回访评估等活动。", "强制隔离戒毒场所", "户籍所在地 现居住地", "协作部门和组织的所在地区"],
    ["地方制度与区域适用事项", "本条例所称禁牧封育，是指为保护生态植被，在一定时期内对划定的草原（包括草山、草坡、人工草地、河滩草地）和林地等区域围封培育并禁止放养牛、羊等草食动物的管护措施。", "禁牧封育", "草山 草坡 人工草地 河滩草地", "一定期间内依法划定草原的部分类型"],
    ["地方制度与区域适用事项", "食品小作坊从事生产经营活动，应当具备下列条件：（一）具有与生产经营的食品品种、数量相适应的生产加工场所和生产经营设备、设施。", "食品小作坊", "生产加工场所 生产经营设备", "第一项须与生产品种数量匹配的对象"],
    ["地方制度与区域适用事项", "自贸试验区执行国家发布的《自由贸易试验区跨境服务贸易特别管理措施（负面清单）》，扩大优质服务进口，推进服务贸易自由化。", "自贸试验区", "自由贸易试验区跨境服务贸易特别管理措施（负面清单）", "须执行的国家清单"],
    ["地方制度与区域适用事项", "开发区伊尔克什坦口岸园区和喀什主体园区兵团分区，业务接受开发区管委会的指导，并按要求向其报送项目申报、基础经济数据统计等公文、表格、资料。", "伊尔克什坦口岸园区 喀什主体园区兵团分区", "开发区管委会", "业务指导机关"],
    ["地方制度与区域适用事项", "开发区管委会应借助和发挥对口支援机制作用，吸引社会各方力量参与开发建设。", "开发区管委会", "对口支援机制", "吸引社会力量参与开发建设的机制"],
    ["地方制度与区域适用事项", "开发区根据实际发展需要，试行有利于促进对外开放和产业结构优化升级的创新业务。", "开发区", "促进对外开放 产业结构优化升级", "创新业务应有利于实现的目标"],
    ["地方制度与区域适用事项", "试验区与塔城地区、新疆生产建设兵团第九师实行\"区区合一\"、\"师区合一\"管理模式，按照集中式管理、开放式运营、自主式开发、一站式服务机制运行。", "试验区", "塔城地区 新疆生产建设兵团第九师", "实行一体化管理的对应地区和机构"],
    ["地方制度与区域适用事项", "试验区依托园区平台，面向国内外市场，围绕装备制造、生物制造、纺织服装、资源加工等，科学合理布局产业项目，打造以稳定供应链、延伸产业链、提升价值链为核心、联动两个市场两种资源的产业集群。", "试验区", "装备制造 生物制造 纺织服装 资源加工", "依托园区布局产业的方向"],
    ["地方制度与区域适用事项", "专门委员会组成人员适用本守则。", "专门委员会组成人员", "本守则", "守则扩展适用的人员"],
    ["地方制度与区域适用事项", "常务委员会举行全体会议、联组会议、分组会议使用国家通用语言，根据需要翻译维吾尔语。", "全体会议 联组会议 分组会议", "国家通用语言", "常委会会议的用语，翻译另计"],
    ["地方制度与区域适用事项", "常务委员会会议文件以国家通用文字、维吾尔文字印发或者传送。", "国家通用文字 维吾尔文字", "印发 传送", "常委会会议文件使用的文字及方式"],
    ["地方制度与区域适用事项", "本条例所称便民警务站是公安派出所担负街面巡逻防控、应急处突、治安防范、服务群众等职责任务的工作单元。", "便民警务站", "公安派出所", "依法界定工作的组织归属"],
    ["地方制度与区域适用事项", "便民警务站应当建立健全值班备勤、装备管理、内部安全防范、保密责任等工作制度。", "便民警务站", "值班备勤 保密责任", "应当建立健全的工作制度类别"],
    ["地方制度与区域适用事项", "支持网络安全研究机构、网络安全服务机构建设和发展，鼓励网络安全服务机构开展关键信息基础设施规划设计、建设实施、运行维护、安全咨询、安全防护、安全检查、风险评估和应急响应等技术服务。", "网络安全研究机构 网络安全服务机构", "建设和发展", "政策支持的机构范围"],
    ["地方制度与区域适用事项", "自治区应当健全完善网络安全军民融合工作机制，推动军地协同保护关键信息基础设施安全。", "自治区", "网络安全军民融合工作机制", "应健全完善的工作机制"],
    ["地方制度与区域适用事项", "网信部门会同通信、公安、工业和信息化等有关部门建立健全关键信息基础设施安全监测和信息通报工作制度，加强网络安全技术能力建设，及时发现、预警和通报网络安全威胁和隐患。", "网信部门", "通信 公安 工业和信息化", "共同建立健全制度的部门分工"],
    ["地方制度与区域适用事项", "农机事故根据人身伤亡或财产损失的程度和数额，分为特别重大农机事故、重大农机事故、较大农机事故和一般农机事故四种。", "农机事故", "特别重大农机事故 重大农机事故 较大农机事故 一般农机事故", "法定分类，具体程度与数额由外部判断"],
    ["地方制度与区域适用事项", "农机事故责任按农机事故责任人违章情节及造成的后果认定，分为全部责任、主要责任、同等责任、次要责任和无责任五种。", "农机事故责任", "全部责任 主要责任 同等责任 次要责任", "部分责任等级，具体过错认定另计"],
    ["地方制度与区域适用事项", "自治区发挥中国（新疆）自由贸易试验区，喀什、霍尔果斯经济开发区，沿边重点开发开放试验区，综合保税区、边境经济合作区、跨境经济合作区、跨境电商综合试验区、农业对外开放合作试验区等开发开放平台政策优势，吸引加工贸易、保税物流、跨境电商、外贸综合服务等领域的企业和项目落地发展，促进口岸经济由通道经济向产业经济转型。", "开发开放平台", "加工贸易 保税物流 跨境电商 外贸综合服务", "吸引企业和项目的领域"],
    ["地方制度与区域适用事项", "国防教育贯彻着眼长期、讲求实效、稳步发展的方针，坚持集中教育与经常教育、重点教育与普及教育、理论教育与实际训练相结合的原则，充分调动专门机构和社会各界的积极性，运用多种形式和方法因地制宜地进行。", "国防教育", "着眼长期 讲求实效 稳步发展", "教育工作方针"],
    ["地方制度与区域适用事项", "采矿权人应当对存放有毒、有害物质的场地采取永久性防护措施，完成地质环境恢复治理。", "采矿权人", "完成地质环境恢复治理", "存放有毒有害物质场地的治理职责"],
    ["地方制度与区域适用事项", "为实施《中华人民共和国人民防空法》，结合自治区实际，制定本办法。", "本办法", "中华人民共和国人民防空法", "自治区制定办法所实施的上位法"],
    ["地方制度与区域适用事项", "教育改造、教育转化、安置教育、社区矫正等工作部门应当开展国家通用语言文字、法律法规、职业技能、思想道德、心理健康、先进文化、科学知识、宗教正信引导等教育活动，做好去极端化工作，为受教育培训人员回归社会、回归家庭创造条件。", "教育改造 教育转化 安置教育 社区矫正", "国家通用语言文字 法律法规 职业技能", "各工作部门开展的教育内容"],
    ["地方制度与区域适用事项", "对完成教育培训的人员，由县级职业技能教育培训中心等教育转化机构和管理部门提出意见，逐级报自治区有关部门审核认定。", "完成教育培训的人员", "自治区有关部门", "提出意见后应逐级上报的审核认定机关"],
    ["地方制度与区域适用事项", "自治区预防化解经济安全风险，保障石油石化、煤炭煤化工、电力、旅游、纺织服装、硅基、光伏、生物医药、农副加工产品、特色农牧业等关系国计民生的行业领域和丝绸之路经济带核心区建设的重大项目、重要产业及其产业链、供应链安全。", "自治区", "石油石化 煤炭煤化工 电力 旅游 纺织服装 光伏", "列举的经济风险治理领域"],
    ["地方制度与区域适用事项", "自治区对影响或者可能影响国家安全的外商投资、特定物项和关键技术、网络信息技术产品和服务、涉及国家安全事项的建设项目以及其他重大事项和活动进行安全审查，防范和化解国家安全风险。", "影响或者可能影响国家安全", "外商投资 特定物项和关键技术 网络信息技术产品和服务", "涉及该条件应开展审查的部分事项"],
    ["地方制度与区域适用事项", "道路交通安全协管员协助交通警察维护道路交通秩序，对道路交通违法行为进行劝阻，但不得行使交通警察的行政执法权。", "道路交通安全协管员", "行政执法权", "仅核对不得行使的交通警察职权"],
    ["地方制度与区域适用事项", "自治区、州（市、地）、县（市、区）、乡镇（街道）每年对双联户先进集体和先进个人开展评选表彰。", "自治区 州（市、地） 县（市、区） 乡镇（街道）", "先进集体 先进个人", "每年开展双联户评选表彰的层级和对象"],
    ["地方制度与区域适用事项", "民族团结进步事业是中国特色社会主义伟大事业的重要组成部分，是社会稳定和长治久安的根基，是促进经济社会发展的基础，是推进经济、政治、文化、社会、生态文明建设的重要保障。", "民族团结进步事业", "社会稳定 长治久安", "仅译条文所列基础作用"],
    ["地方制度与区域适用事项", "新疆是中华人民共和国不可分割的一部分，自古以来就是多民族聚居地区，新疆各民族是中华民族血脉相连的家庭成员。", "新疆", "中华人民共和国不可分割的一部分 多民族聚居地区", "条文列明的地区属性"],
    ["地方制度与区域适用事项", "按照河道整治规划修筑的两岸堤防之间的区域为河道行洪区。", "两岸堤防之间的区域", "河道行洪区", "以按照河道整治规划修筑堤防为前提"],
    ["地方制度与区域适用事项", "法治宣传教育的基本任务是：贯彻习近平法治思想和社会主义法治理念，普及以宪法为核心的中国特色社会主义法律体系和法律制度，弘扬社会主义核心价值观，宣传立法、执法、司法、法律服务等法治实践，建设社会主义法治文化，推动全社会尊法学法守法用法，推进社会治理体系和治理能力现代化。", "法治宣传教育", "习近平法治思想 社会主义法治理念", "基本任务中应贯彻的内容"],
    ["地方制度与区域适用事项", "监狱、看守所、拘留所、强制隔离戒毒所、社区矫正机构、司法所应当对服刑、被羁押、被拘留、被强制隔离戒毒人员和社区矫正对象、安置帮教对象等，有针对性地开展法治宣传教育，增强法治意识，引导崇德向善、尊法守法。", "监狱 看守所 拘留所 强制隔离戒毒所 社区矫正机构 司法所", "法治宣传教育", "按照各自对象有针对性地开展教育"],
    ["地方制度与区域适用事项", "本条例所称环境，是指影响人类生存和发展的各种天然的和经过人工改造的自然因素的总体，包括大气、水、土地、", "环境", "大气 水 土地", "定义列举的自然因素"],
    ["地方制度与区域适用事项", "矿产资源属于国家所有，地表或者地下矿产资源的国家所有权，不因其所依附土地的所有权或者使用权的不同而改变。", "地表 地下", "国家所有", "矿产资源所有权不因土地权利不同而改变"],
    ["地方制度与区域适用事项", "自治区加强兵地、军民科技协调发展，构建兵地、军民协同创新体系，推动兵地、军民科技协同创新平台建设，支持兵地、军民创新资源共享、技术交流和成果双向转化应用。", "兵地 军民", "协同创新体系", "自治区科技协调发展要求"],
    ["地方制度与区域适用事项", "本条例第十九条第一款、第二十条、第二十一条、第二十八的规定，适用于快递企业。", "第十九条第一款 第二十条 第二十一条", "快递企业", "仅列三项完整引用，第四项文字不全暂不判断"],
    # 条文补录41701 起
    ["公共政策、机构分工与行政管理事项", "基层单位民兵组织和预备役部队营、连应当会同当地有关部门，对民兵、预备役人员进行入队前的政治审查和平时的政治考察，以保持民兵、预备役组织的纯洁。", "入队前", "政治审查", "仅判断入队前政治审查的工作阶段"],
    ["公共政策、机构分工与行政管理事项", "血站是不以营利为目的的公益性组织，负责献血者招募、血液采集与制备、临床用血供应及其业务指导等工作。", "血站", "不以营利为目的 公益性组织", "机构的法定性质"],
    ["公共政策、机构分工与行政管理事项", "自治区加强铸牢中华民族共同体意识理论研究，传承好各族人民始终心向党、心向党中央的红色基因，传承好各族人民识大体、顾大局、讲风格、求奉献、有担当的宝贵品质。", "自治区", "铸牢中华民族共同体意识理论研究", "原文明列加强的研究工作"],
    ["公共政策、机构分工与行政管理事项", "技防产品和技防系统的使用单位，应当建立落实公共安全技术防范装置的使用、维护制度，保障技防产品、技防系统的正常运行。", "使用单位", "使用 维护", "仅限依法建立落实的制度范围"],
    ["公共政策、机构分工与行政管理事项", "未列入国家非主要农作物登记目录的品种在推广应用前，种子生产经营者必须在推广地区经过试验，证明其具有适用性和安全性，在推广过程中应当提供配套的栽培技术和风险提示。", "推广过程中", "配套的栽培技术 风险提示", "限未列入所述登记目录品种推广过程中的信息提供责任"],
    ["公共政策、机构分工与行政管理事项", "交通运输、人民防空、邮政、网络通信、无线电、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、电力供应、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，组织训练、演练。", "依法担负国防勤务的单位", "专业对口 人员精干 应急有效", "仅列组建工作应遵循的组织原则"],
    ["公共政策、机构分工与行政管理事项", "群众防空组织的训练，依据人民防空主管部门制定的训练大纲和训练计划进行，由组建单位组织实施，并接受人民防空主管部门的指导和检查。", "组建单位", "组织实施", "本条的组织责任主体，不处理具体训练"],
    ["公共政策、机构分工与行政管理事项", "献血者及其配偶、直系亲属医疗临床用血时，自献血之日起三个月后按照下列规定供血：（一）献血者本人五年内医疗临床用血时，无限量免费用血。", "献血者 配偶 直系亲属", "医疗临床用血", "亲属和本人可涉及的待遇事项，起算及限额另核"],
    ["公共政策、机构分工与行政管理事项", "公民临床用血时只交付用于血液采集、储存、分离、检验等费用。", "血液采集 储存 分离 检验", "费用", "公民临床用血的费用类别，不处理医疗程序"],
    ["公共政策、机构分工与行政管理事项", "无线电管理机构所属的无线电监测站负责对无线电信号实施监测，对设置、使用的无线电发射设备进行测定，对电磁环境进行测试。", "无线电监测站", "无线电信号 电磁环境", "限所属机构依法承担的监测和测试对象"],
    ["公共政策、机构分工与行政管理事项", "公民献血，由依法成立并取得《采供血许可证》的血站（含血液中心、中心血站、基层血站或者中心血库，下同）进行采集。", "血液中心 中心血站 基层血站 中心血库", "采供血许可证", "仅列依法成立的机构类别及许可证要求"],
    ["公共政策、机构分工与行政管理事项", "加强对林业有害生物天敌资源的保护，营造有利于林业有害生物天敌栖息的林分环境，抑制林业有害生物发生。", "林业有害生物天敌资源", "保护", "核对生态政策中明确加强保护的对象"],
    ["公共政策、机构分工与行政管理事项", "本条例下列用语的含义是：（一）林木种子，是指林木的种植材料或者繁殖材料，包括籽粒、果实、根、茎、苗、芽、叶、花等；", "林木种子", "籽粒 果实 根 茎 苗 芽 叶 花", "仅列作为林木种植或繁殖材料时的定义举例"],
    ["公共政策、机构分工与行政管理事项", "现役军人的国防教育，按中国人民解放军总政治部规定的国防教育大纲进行。", "现役军人", "国防教育大纲", "该类对象教育应依照的大纲"],
    ["公共政策、机构分工与行政管理事项", "采供血机构分为血液中心、中心血站、基层血站或中心血库，其职责是:\\（一）血液的采集、分离、储存、包装、运输;\\（二）血液的统一检测和质量管理;\\（三）供应本区域内的临床用血;\\（四）输血医学科学的研究和技术指导。", "采供血机构", "血液中心 中心血站 基层血站 中心血库", "仅核对机构分类"],
    ["公共政策、机构分工与行政管理事项", "动员和组织农民无偿献血。在应急情况下，组织农民献血，采供血机构可视其交通、食宿、误工情况给予适当补贴。", "交通 食宿 误工", "适当补贴", "限应急组织农民献血情形，三项为酌情补贴考虑因素"],
    ["公共政策、机构分工与行政管理事项", "开展国防教育可以运用院校、民兵预备役训练基地、革命历史纪念馆、革命历史旧址、烈士陵园、体育场馆等场所。", "国防教育", "院校 革命历史纪念馆 革命历史旧址 烈士陵园 体育场馆", "可供开展教育活动的部分场所"],
    ["公共政策、机构分工与行政管理事项", "本条例规定处理土地权属争议时间界限的依据是：一九六二年九月二十七日为《农村人民公社工作条例修正草案》实施之日；", "一九六二年九月二十七日", "农村人民公社工作条例修正草案", "本地处理土地权属争议采用的第一项实施日期"],
    ["公共政策、机构分工与行政管理事项", "交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，定期组织训练、演练，配备相关专业技术装备器材，提高快速动员和遂行国防勤务能力。", "依法担负国防勤务的单位", "专业对口 人员精干 应急有效", "仅核对法律明列的组织原则"],
    ["公共政策、机构分工与行政管理事项", "生育过严重遗传性疾病或者严重缺陷患儿的妇女再次妊娠前，夫妻双方应当到取得产前诊断和遗传病诊断许可证的医疗、保健机构接受医学检查。", "夫妻双方", "产前诊断 遗传病诊断", "仅列原文适用情形中医疗保健机构应具备的许可类别"],
    ["公共政策、机构分工与行政管理事项", "建设农业有害生物监测预报站点，需要在农田、果园或者其他农业生产场所安装监测预报设施，或者植物保护人员因监测和预报防治需要，进入农田、果园或者其他农业生产场所，农民和农业生产经营组织应当配合，不得阻挠。", "农民 农业生产经营组织", "配合 不得阻挠", "本条指定情形下的协助义务"],
    ["公共政策、机构分工与行政管理事项", "鼓励单位将设置的火灾自动报警系统与城市消防远程监控系统联网。鼓励、引导公众聚集场所和生产、储存、运输、销售易燃易爆危险品的企业投保火灾公众责任保险。", "公众聚集场所", "火灾公众责任保险", "仅指保险政策鼓励对象"],
    ["公共政策、机构分工与行政管理事项", "分洪区围堤、涵闸、泵站、排灌沟渠、安全区（台）、避水楼、转移公路（桥涵）、码头、转移安置房、专用通信、报警设施、升船机、救生设备、防护林、分洪标志及安全区围堤、抽水机台、临时避洪预留地等，均属水工程的分洪保安设施。", "围堤 涵闸 泵站 排灌沟渠 避水楼 码头 转移安置房", "分洪保安设施", "限指定分洪区内列明设施的法定归类"],
    ["公共政策、机构分工与行政管理事项", "交通运输、邮政、电信、医药卫生、食品和粮食供应、工程建筑、能源化工、大型水利设施、民用核设施、新闻媒体、国防科研生产和市政设施保障等依法担负国防勤务的单位，应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，定期进行训练、演练，配备相关专业技术装备器材，提高专业保障队伍快速动员和遂行国防勤务能力。", "依法担负国防勤务的单位", "专业对口 人员精干 应急有效", "仅列组建应遵循的原则"],
    ["公共政策、机构分工与行政管理事项", "公民临床用血，只交付国家规定的有关费用。", "公民临床用血", "国家规定的有关费用", "付费范围限于国家规定"],
    ["公共政策、机构分工与行政管理事项", "基干民兵、预备役部队、国防动员各专业保障队伍应当统筹规划，分别编组。", "基干民兵 预备役部队 国防动员各专业保障队伍", "统筹规划 分别编组", "明确规划和组织原则"],
    ["公共政策、机构分工与行政管理事项", "列入国家级和省级畜禽遗传资源保护名录的保种场、保护区、基因库，应当保存畜禽优良基因，依法利用畜禽遗传资源，不得擅自处理受保护的畜禽遗传资源。", "保种场 保护区 基因库", "不得擅自处理", "限列入所列名录的机构与受保护资源管理禁令"],
    ["公共政策、机构分工与行政管理事项", "畜禽养殖禁止使用国家明令禁止的违禁物、激素类药品、人药、假劣兽药以及其他对动物和人体具有直接或者潜在危害的物质。", "畜禽养殖", "违禁物 激素类药品 人药 假劣兽药", "禁止使用的部分物质类别，违禁物限国家明令禁止"],
    ["公共政策、机构分工与行政管理事项", "鼓励在细胞和基因临床研究中推动真实世界数据有效积累，提升真实世界数据的适用性，为细胞和基因产品注册提供安全性和有效性证据，或者为已上市产品的说明书变更提供证据。", "真实世界数据", "安全性 有效性", "鼓励数据积累的注册评价目的"],
    ["公共政策、机构分工与行政管理事项", "支持企业、科研机构、高等学校、医疗机构开展细胞和基因技术的相关研究以及应用，开发具有核心知识产权的细胞和基因技术以及配套设备、软件和数据库等。", "企业 科研机构 高等学校 医疗机构", "相关研究 应用", "科技政策支持对象及事项，不处理具体研究"],
    ["公共政策、机构分工与行政管理事项", "鼓励金融机构为细胞和基因产业发展提供金融支持，加大信贷支持力度，降低企业融资成本。", "金融机构", "金融支持 信贷支持", "对产业发展的鼓励性金融政策"],
    ["公共政策、机构分工与行政管理事项", "鼓励建设和引进具有资质的专业检验检测机构提供细胞和基因产品检验检测服务。", "具有资质的专业检验检测机构", "建设 引进", "原文鼓励的机构发展方式"],
    ["公共政策、机构分工与行政管理事项", "受理举报机关工作人员滥用职权、徇私舞弊、包庇被举报人打击报复举报人的，依法从重处罚。", "受理举报机关工作人员", "依法从重处罚", "仅限本条所列包庇打击报复等构成事实已查明情形"],
    ["公共政策、机构分工与行政管理事项", "禁止在本省种植、生产、加工或者经营未经批准的转基因农作物，禁止为种植者提供未经批准的转基因农作物种子。", "未经批准的转基因农作物", "种植 生产 加工 经营", "禁止在本省从事的活动范围"],
    ["公共政策、机构分工与行政管理事项", "本条例下列用语的含义是：（一）农作物种质资源是指选育农作物新品种的基础材料，包括各种农作物的栽培种、野生种和濒危稀有种的繁殖材料以及利用上述繁殖材料人工创造的各种农作物的遗传材料。", "农作物种质资源", "栽培种 野生种", "原文定义的部分材料类别"],
    ["公共政策、机构分工与行政管理事项", "血站是不以营利为目的的公益性组织，负责采集、提供临床用血。血站建设和开展无偿献血的费用由同级政府核拨。", "血站建设 开展无偿献血", "同级政府", "相关费用的核拨机关"],
    ["公共政策、机构分工与行政管理事项", "无偿献血的公民本人临床需要用血时，凭无偿献血证书和身份证明享有下列优惠：（一）献血之日起三年内可无偿享用献血量三倍的医疗用血；", "无偿献血的公民本人", "无偿献血证书 身份证明", "本人临床需要用血享受优惠所需凭证"],
    ["公共政策、机构分工与行政管理事项", "血站应做好血液的储备、管理工作，保障医疗用血的需求，确保供血的质量。", "血站", "保障医疗用血的需求 确保供血的质量", "仅列机构的公共服务责任"],
    ["公共政策、机构分工与行政管理事项", "本条例所称南繁，是指利用我国南方特别是海南岛南部地区冬季特有的光温资源，缩短育种年限，加快繁育进程，开展农作物种子科研育种及加代、种植鉴定和种子生产等活动。", "南繁", "缩短育种年限 加快繁育进程", "法定定义所明确的目的"],
    ["公共政策、机构分工与行政管理事项", "民航空中交通管理和机场管理部门在保证飞行安全的前提下，为实施人工影响天气作业提供时间、导航、机场机位等保障。", "民航空中交通管理 机场管理部门", "时间 导航 机场机位", "保证飞行安全前提下提供的行政服务事项"],
    ["公共政策、机构分工与行政管理事项", "本条例下列用语的含义：（一）畜禽新品种，是指通过人工选育，主要遗传性状具备一致性和稳定性，并具有一定经济价值的畜禽群体；", "畜禽新品种", "一致性 稳定性", "定义所列主要遗传性状的两项属性，其他条件另计"],
    ["公共政策、机构分工与行政管理事项", "生育过严重遗传性疾病或严重缺陷患儿的妇女再次妊娠前，夫妻双方应当到县级以上医疗、保健机构进行医学检查。", "县级以上", "医疗 保健机构", "仅核对原文所列检查机构的层级类别"],
    ["公共政策、机构分工与行政管理事项", "自治区联合驻地解放军和武警部队开展国防教育和拥军优属拥政爱民活动，支持开展军地民族团结进步模范创建工作，促进军民融合，共同守护边境安全。", "自治区", "国防教育 拥军优属拥政爱民活动", "实行联合开展的工作类别"],
    ["公共政策、机构分工与行政管理事项", "血站是不以营利为目的的公益性组织，其职责是：（一）血液的采集、分离、储存、包装、运输；", "血站", "不以营利为目的 公益性组织", "仅译法律规定的组织性质"],
    ["公共政策、机构分工与行政管理事项", "各地、各单位除坚持经常性国防教育外，可利用党校、干部学校、职工学校、民兵预备役训练基地和其他文化体育活动场所集中进行国防教育。", "各地 各单位", "党校 干部学校 职工学校 其他文化体育活动场所", "可利用场所的部分类型"],
    ["公共政策、机构分工与行政管理事项", "经营者不得采用下列手段侵犯商业秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密；", "商业秘密", "盗窃 利诱 胁迫", "禁止以所列不正当手段获取"],
    ["公共政策、机构分工与行政管理事项", "开展国防教育可以利用爱国主义教育基地、民兵、预备役训练中心、革命历史纪念馆(址)、烈士陵园、体育馆和部队荣誉室、民兵活动室等场所进行。", "国防教育", "爱国主义教育基地 革命历史纪念馆(址) 烈士陵园 体育馆", "仅列可利用的部分公共场所"],
    ["公共政策、机构分工与行政管理事项", "自治区支持种子企业与科研机构、高等学校在育种关键共性技术创新、优异基因挖掘、新种质创制、新品种培育等方面开展联合攻关，建立以市场为导向、保障安全、利益共享、风险共担的产学研相结合的创新合作机制。", "种子企业", "科研机构 高等学校", "自治区支持联合攻关的参与者"],
    ["公共政策、机构分工与行政管理事项", "自治区加强与其他省、自治区、直辖市的禁毒协作，建立健全禁毒情报信息互通、数据资源共享、执法联动等工作机制。", "其他省 自治区 直辖市", "禁毒协作", "跨行政区协作的对象和事项"],
    # 条文补录41901 起
    ["地方条文中可独立核对的职责、事项和对象", "自贸试验区建立跨部门、跨区域的信息互换、监管互认和执法互助机制，", "跨部门 跨区域", "信息互换 监管互认 执法互助", "自贸试验区建立机制的范围和事项"],
    ["地方条文中可独立核对的职责、事项和对象", "自贸试验区推进实体经济创新发展，探索产业转型升级和开放合作新模式，", "自贸试验区", "产业转型升级 开放合作", "探索新模式的两个方向"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育教员应当热爱国防教育事业，具有基本国防知识", "国防教育教员", "热爱国防教育事业 基本国防知识", "任教要求中的部分条件"],
    ["地方条文中可独立核对的职责、事项和对象", "本办法所指森林资源，包括森林、林木和林地，", "森林资源", "森林 林木 林地", "本办法列举的资源范围"],
    ["地方条文中可独立核对的职责、事项和对象", "娱乐场所以及酒吧、网吧、旅馆、会所、俱乐部、洗浴店、按摩店、美容美发室等服务场所应当依法落实禁毒防范措施，公布举报电话，", "酒吧 网吧 旅馆 会所 俱乐部 洗浴店 按摩店 美容美发室", "公布举报电话", "所列服务场所应履行的公开告知事项"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称红色资源，是指中国共产党领导全国各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的，", "红色资源", "新民主主义革命时期 社会主义革命和建设时期 改革开放和社会主义现代化建设新时期 中国特色社会主义新时代", "定义的历史时期范围，价值条件另计"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称的艾滋病（AIDS），是指获得性免疫缺陷综合症。", "艾滋病（AIDS）", "获得性免疫缺陷综合症", "按原文用语核对所称疾病的全称"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育是全民性终身教育。", "国防教育", "全民性终身教育", "首句明列教育属性"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵、预备役人员的国防教育，结合政治教育、组织整顿、", "民兵 预备役人员", "政治教育 组织整顿", "对上述人员开展国防教育相结合的部分事项"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育教员应当热爱国防教育事业，具有基本的国防知识", "国防教育教员", "热爱国防教育事业 基本的国防知识", "核对任教的部分条件"],
    ["地方条文中可独立核对的职责、事项和对象", "本省推进政治安全体系和能力建设，维护国家政权安全、制度安全和意识形态安全，", "本省", "国家政权安全 制度安全 意识形态安全", "推进政治安全体系建设的维护对象"],
    ["地方条文中可独立核对的职责、事项和对象", "受灾地区人民政府应当妥善做好灾民安置、灾后救助、", "受灾地区人民政府", "灾民安置 灾后救助", "政府妥善办理的部分事项"],
    ["地方条文中可独立核对的职责、事项和对象", "支持建设石家庄进口药品口岸，", "石家庄", "进口药品口岸", "原文支持建设口岸的城市与类型"],
    ["地方条文中可独立核对的职责、事项和对象", "职工方与企业应当每年就下列事项进行集体协商，签订工资专项集体合同：", "职工方 企业", "集体协商 签订工资专项集体合同", "按年协商签约的双方职责"],
    ["地方条文中可独立核对的职责、事项和对象", "文职辅警可以协助人民警察从事下列行政管理、技术支持、警务保障等工作：（一）文书助理、接线查询、窗口服务、证件办理、信息录入等行政管理工作；", "文职辅警", "文书助理 接线查询 窗口服务 证件办理 信息录入", "依法可协助人民警察办理的行政管理事项"],
    ["地方条文中可独立核对的职责、事项和对象", "普及教育的对象应当了解公民的国防义务和权利，", "普及教育的对象", "国防义务和权利", "应当了解的公民权利义务事项"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵、预备役工作的主要任务是：（一）建立和巩固民兵、预备役组织；（二）开展民兵、预备役人员政治思想工作；", "民兵、预备役工作", "政治思想工作", "限原文第二项任务"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵、预备役人员外出三十天以上的，应当向所在民兵、预备役组织请假，并由所在民兵、预备役组织报上一级民兵、预备役组织备案。", "外出三十天以上", "请假 备案", "限本人向所在组织请假、所在组织向上一级备案两项程序"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称种质资源包括农作物、林木、水产、", "种质资源", "农作物 林木 水产", "本条例所列举的资源类别"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称红色文化遗址，是指下列反映中国共产党领导各族人民进行新民主主义革命，具有历史价值、教育意义、纪念意义的遗址、旧址和纪念设施等：", "红色文化遗址", "遗址 旧址 纪念设施", "限所列革命时期且符合原文价值条件的载体"],
    ["地方条文中可独立核对的职责、事项和对象", "取得执业医师资格的中医从业人员，在执业范围内可以运用相关的现代医学诊疗技术", "取得执业医师资格的中医从业人员", "现代医学诊疗技术", "限执业范围内可运用的相关技术类别，不涉及临床判断"],
    ["地方条文中可独立核对的职责、事项和对象", "医疗机构内部科室不得私设药房，", "医疗机构内部科室", "私设药房", "科室设置禁令"],
    ["地方条文中可独立核对的职责、事项和对象", "鼓励开展中医药对外合作、文化传播、推广应用和服务贸易，", "中医药", "对外合作 文化传播 推广应用 服务贸易", "鼓励开展的领域"],
    ["地方条文中可独立核对的职责、事项和对象", "动物养殖场等单位内部设置的兽医室应当具备下列执业条件：（一）具有执业兽医；", "兽医室", "执业兽医", "单位内部设置兽医室的第一项人员条件"],
    ["地方条文中可独立核对的职责、事项和对象", "企业方和职工方应当就本企业下列劳动报酬等内容进行协商：", "企业方 职工方", "劳动报酬", "本企业协商的主体与议题"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育是使公民增强国防观念，掌握基本的国防知识，", "国防教育", "增强国防观念 掌握基本的国防知识", "教育目标"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育的内容应当弘扬社会主义核心价值观，突出爱国主义，", "国防教育", "弘扬社会主义核心价值观 突出爱国主义", "教育内容要求"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育教师应当具备下列基本条件:（一）具有较高的思想政治素质，热爱国防教育事业；", "国防教育教师", "较高的思想政治素质 热爱国防教育事业", "第一项基本条件"],
    ["地方条文中可独立核对的职责、事项和对象", "评审机构和评审专家评审矿产资源储量应当依据下列规定:（一）国家发布的矿产资源储量分类标准和技术标准；", "评审机构 评审专家", "矿产资源储量分类标准 技术标准", "限国家已经发布对应标准的矿种的储量评审"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育的内容包括:国防理论、国防法制、国防地理、国防经济、", "国防教育", "国防理论 国防法制 国防地理 国防经济", "本条明列的部分教育内容"],
    ["地方条文中可独立核对的职责、事项和对象", "支持民营经济组织通过加强技能培训、扩大吸纳就业、", "民营经济组织", "加强技能培训 扩大吸纳就业", "支持的政策措施"],
    ["地方条文中可独立核对的职责、事项和对象", "禁止在风景区内从事下列活动：\\（一）开山、采石、开矿、开荒、修坟立碑等破坏景观、植被和地形地貌的活动，擅自挖沙、取土；\\（二）烧砖瓦、烧石灰；", "风景区", "烧砖瓦 烧石灰", "区域内禁止的第二项所列活动"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育的师资可从下列人员中选任：（一）各级领导干部、理论宣传工作者、学校教师；", "国防教育的师资", "各级领导干部 理论宣传工作者 学校教师", "第一项可供选任的人员范围"],
    ["地方条文中可独立核对的职责、事项和对象", "劳动者在生产经营过程中，必须遵守劳动安全卫生制度", "劳动者", "劳动安全卫生制度", "在生产经营过程中必须遵守的制度"],
    ["地方条文中可独立核对的职责、事项和对象", "自贸试验区内海关特殊监管区域与境外之间为\"一线\"管理，区内海关特殊监管区域与境内区外之间为\"二线\"管理，", "境内区外", "二线", "限区内海关特殊监管区域与境内区外之间的管理分类"],
    ["地方条文中可独立核对的职责、事项和对象", "自贸试验区支持企业发展跨境电子商务，", "自贸试验区", "跨境电子商务", "支持企业发展的业务类型"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育是使公民增强国家意识、忧患意识和国防观念，", "国防教育", "国家意识 忧患意识 国防观念", "教育要求增强的内容"],
    ["地方条文中可独立核对的职责、事项和对象", "沿海设区的市、县（市、区）人民政府优先发展海洋工程装备、海洋能源、", "沿海设区的市 县（市、区）", "海洋工程装备 海洋能源", "相应沿海地方政府优先发展的部分领域"],
    ["地方条文中可独立核对的职责、事项和对象", "患者及其近亲属或者其代理人，有权查阅、复印或者复制患者门（急）诊病历和住院病历中的体温单、医嘱单、住院志（入院记录）、手术同意书、", "患者 近亲属 代理人", "体温单 医嘱单 住院志（入院记录） 手术同意书", "可依法查阅、复印或复制的部分病历资料，代理须有相应资格"],
    ["地方条文中可独立核对的职责、事项和对象", "禁止在武夷山国家公园内设立各类开发区，开发或者变相开发房地产，", "武夷山国家公园", "设立各类开发区 开发或者变相开发房地产", "园内禁止的开发活动"],
    ["地方条文中可独立核对的职责、事项和对象", "推动建立中日、中韩通关合作机制，加强中日、中韩海关间经认证的经营者互认合作，", "中日 中韩", "通关合作机制 经认证的经营者互认合作", "通关与海关合作的双边范围"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育内容包括时事政策、爱国主义、革命传统、法律法规、公民的权利和义务、", "国防教育", "时事政策 爱国主义 革命传统 法律法规 公民的权利和义务", "教育的部分明列内容"],
    ["地方条文中可独立核对的职责、事项和对象", "无偿献血者自献血之日起五年内免费享受五倍无偿献血量的医疗用血，五年后免费享受与无偿献血量等量的医疗用血，或者其配偶和直系亲属自献血三十日起免费享受与无偿献血量等量的医疗用血。", "配偶 直系亲属", "自献血三十日起", "仅核对亲属优惠规定的相对起点，不折算具体日期"],
    ["地方条文中可独立核对的职责、事项和对象", "人体器官捐献协调员负责人体器官捐献的知识普及、宣传咨询、信息报送，", "人体器官捐献协调员", "知识普及 宣传咨询 信息报送", "协调员的行政事务"],
    ["地方条文中可独立核对的职责、事项和对象", "普及教育的内容主要包括国防历史和现状、公民的国防权利和义务、", "普及教育", "国防历史和现状 公民的国防权利和义务", "普及教育明列事项"],
    ["地方条文中可独立核对的职责、事项和对象", "禁止在地质遗迹保护区内进行采石、取土、采矿、放牧、砍伐、采砂、", "地质遗迹保护区", "采石 取土 采矿 放牧 砍伐 采砂", "明列的区内禁止活动"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育的基本内容包括国防理论、国防历史、国防法律法规、国防形势与任务、", "国防教育", "国防理论 国防历史 国防法律法规 国防形势与任务", "基本教育内容中的部分事项"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称红色资源，是指新民主主义革命以来，包括新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设时期、新时代中国特色社会主义时期，", "红色资源", "新民主主义革命时期 社会主义革命和建设时期 改革开放和社会主义现代化建设时期 新时代中国特色社会主义时期", "定义列举的时期范围，不单凭年代认定资源"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育应当因地制宜，创新方法，可以采用下列形式：（一）出版报刊、书籍、电子读物；", "国防教育", "报刊 书籍 电子读物", "可采用的出版传播载体"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵、预备役人员的国防教育应当结合政治教育、组织整顿、", "民兵 预备役人员", "政治教育 组织整顿", "国防教育应结合的其他工作"],
    ["地方条文中可独立核对的职责、事项和对象", "自贸试验区应当积极与“一带一路”沿线国家和地区开展海关监管、认证认可、标准计量、运输安全、环境保护、", "自贸试验区", "海关监管 认证认可 标准计量 运输安全 环境保护", "与一带一路沿线国家及地区开展交流的领域"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称工资集体协商，是指职工方和企业方", "工资集体协商", "职工方 企业方", "定义明列的协商双方"],
    ["地方条文中可独立核对的职责、事项和对象", "文职警务辅助人员可以协助从事下列工作：（一）文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；", "文职警务辅助人员", "文书助理 档案管理 接线查询 窗口服务 证件办理 信息采集与录入", "可协助办理的行政管理事项"],
    ["地方条文中可独立核对的职责、事项和对象", "森林防火区的森林、林木、林地经营单位和个人，按照谁经营谁负责的原则，承担其经营范围内的森林防火责任。", "森林 林木 林地", "森林防火责任", "限森林防火区经营单位和个人在经营范围内承担的责任"],
    ["地方条文中可独立核对的职责、事项和对象", "鼓励森林防火区的村（居）民委员会以及森林、林木、林地的经营单位和个人组建群众性森林防火协作组织，", "村（居）民委员会 经营单位和个人", "群众性森林防火协作组织", "限森林防火区内村居组织和林业经营主体，属于鼓励组建"],
    ["地方条文中可独立核对的职责、事项和对象", "禁止向漓江源头、干流、支流和水库等水体倾倒矿渣、有毒有害物质、垃圾、农业投入品废弃物以及其他污染水体的废弃物，", "漓江源头 干流 支流 水库", "矿渣 有毒有害物质 垃圾 农业投入品废弃物", "禁止向相应水体倾倒的废弃物"],
    ["地方条文中可独立核对的职责、事项和对象", "森林、林木、林地的经营单位和个人按照谁经营、谁负责的原则，承担其经营范围内的森林防火责任；", "森林 林木 林地", "森林防火责任", "经营单位和个人按谁经营谁负责承担相应责任"],
    ["地方条文中可独立核对的职责、事项和对象", "专利权人及其利害关系人对涉嫌侵犯专利权的进出口货物，", "专利权人 利害关系人", "涉嫌侵犯专利权的进出口货物", "就所列货物提出请求的主体"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称酒类，是指酒精度（乙醇含量）大于0.5%vol的饮料酒，包括发酵酒、蒸馏酒、", "酒类", "发酵酒 蒸馏酒", "仅在酒精度大于原文门槛时列举的饮料酒"],
    ["地方条文中可独立核对的职责、事项和对象", "城市（城镇）、近郊区、工矿区、游览区、港口、码头、车站和机场为犬只限养区。", "城市（城镇） 近郊区 工矿区 游览区 港口 码头 车站 机场", "犬只限养区", "首句法定区域分类"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育是使公民增强国防观念和忧患意识,掌握基本的国防知识", "国防教育", "增强国防观念和忧患意识 掌握基本的国防知识", "教育目的"],
    ["地方条文中可独立核对的职责、事项和对象", "违反本条例第二十条、第三十三条规定的，给予警告，", "第二十条 第三十三条", "警告", "违反所列条文时的警告处理，其他后果另计"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育应当按照下列规定组织实施：（一）对国防教育的普及对象，主要利用新闻媒体和国防教育日、重要节日、纪念日等时机进行宣传、普及；", "普及对象", "国防教育日 重要节日 纪念日", "面向普及对象开展宣传的时机"],
    ["地方条文中可独立核对的职责、事项和对象", "公民是自己健康的第一责任人，应当主动了解防艾知识，培养健康文明的生活方式，提高自我防范意识，", "公民", "主动了解防艾知识 培养健康文明的生活方式 提高自我防范意识", "公民健康责任明列的事项"],
    ["地方条文中可独立核对的职责、事项和对象", "促进畜牧业高质量发展，应当坚持市场主导、政策引导、因地制宜、科学规划、绿色发展、", "畜牧业高质量发展", "市场主导 政策引导 因地制宜 科学规划 绿色发展", "应坚持的部分发展原则"],
    ["地方条文中可独立核对的职责、事项和对象", "国防教育教员应当热爱国防教育事业，具有系统的国防知识、", "国防教育教员", "热爱国防教育事业 系统的国防知识", "任教所需的部分条件"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵分为基干民兵和普通民兵。", "民兵", "基干民兵 普通民兵", "本条规定的分类"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵事业费按照省财政预算拨付，", "民兵事业费", "省财政预算", "事业费用的拨付依据"],
    ["地方条文中可独立核对的职责、事项和对象", "支持符合条件的秦腔院团和专业院校通过委托培养、短期培训、合作办学等形式开展人才培养，", "秦腔院团 专业院校", "委托培养 短期培训 合作办学", "支持符合条件的单位开展人才培养的途径"],
    ["地方条文中可独立核对的职责、事项和对象", "疾病预防控制及鼠疫防控机构承担鼠疫预防和控制的日常工作，", "疾病预防控制 鼠疫防控机构", "鼠疫预防和控制的日常工作", "仅核对两类机构的行政分工"],
    ["地方条文中可独立核对的职责、事项和对象", "民兵事业费由省财政按预算拨付省军区。", "省财政", "省军区", "按预算拨付民兵事业费的双方"],
    ["地方条文中可独立核对的职责、事项和对象", "旅馆、洗浴、会所、茶馆、酒吧、歌舞厅、网吧等服务和娱乐场所应当在显著位置设立禁毒警示标识，公布举报方式，张贴或者摆放禁毒宣传教育资料，", "旅馆 洗浴 会所 茶馆 酒吧 歌舞厅 网吧", "公布举报方式 张贴或者摆放禁毒宣传教育资料", "明列场所应履行的告知义务"],
    ["地方条文中可独立核对的职责、事项和对象", "养老服务设施的规划和建设应当充分考虑老年人口数量、服务便利性和服务半径等因素，", "养老服务设施", "老年人口数量 服务便利性 服务半径", "规划和建设须考虑的因素"],
    ["地方条文中可独立核对的职责、事项和对象", "监狱、劳教、看守所等场所应当加强对羁押场所人员结核病的防治，做到早发现、早隔离、早治疗，并应当及时向所在地的市、县（市辖区）结核病防治机构报告。", "监狱 劳教 看守所", "结核病防治机构报告", "仅表示所列单位向所在地市县级防治机构及时报告的行政职责"],
    ["地方条文中可独立核对的职责、事项和对象", "禁止伪造、倒卖、转让特许猎捕证、狩猎证、", "伪造 倒卖 转让", "特许猎捕证 狩猎证", "明令禁止的证件行为"],
    ["地方条文中可独立核对的职责、事项和对象", "试验区建立与国际国内贸易发展需求相适应的监管模式，优化贸易监管和许可要求，", "试验区", "贸易监管 许可要求", "应优化的监管与许可事项"],
    ["地方条文中可独立核对的职责、事项和对象", "普及教育的主要内容包括国防历史和现状、国防法律法规、公民的国防权利和义务、", "普及教育", "国防历史和现状 国防法律法规 公民的国防权利和义务", "主要教育内容"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称母婴保健是指为了保证母亲和婴幼儿的健康而进行的婚前保健、", "母婴保健", "婚前保健", "首项列明的服务类型"],
    ["地方条文中可独立核对的职责、事项和对象", "教师是履行教育教学职责的专业人员，", "教师", "履行教育教学职责的专业人员", "条文首句的职业身份"],
    ["地方条文中可独立核对的职责、事项和对象", "为发展专业技术人员继续教育事业，不断提高专业技术人员的科学技术水平，推动我省经济建设和社会发展，", "专业技术人员继续教育", "提高专业技术人员的科学技术水平 经济建设和社会发展", "立法目的的两项内容"],
    ["地方条文中可独立核对的职责、事项和对象", "本条例所称地质灾害，是指自然因素或者人为活动引发的危害人民生命和财产安全的山体崩塌、", "地质灾害", "山体崩塌", "限自然因素或人为活动引发且危害人民生命财产安全的情形"],
    # 条文补录43101 起
    ["地方机构职责与政策事项的具体对应", "加强动植物检疫工作，防止危险性病、虫、草害的传播和蔓延。", "动植物检疫工作", "传播 蔓延", "核对加强动植物检疫工作须防止的危险性病、虫、草害传播和蔓延两种情形"],
    ["地方机构职责与政策事项的具体对应", "动物饲养场（养殖小区）和隔离场所，动物屠宰加工厂（场），以及动物和动物产品无害化处理场所，应当符合《中华人民共和国动物防疫法》规定的动物防疫条件，取得动物防疫条件合格证。", "动物饲养场（养殖小区） 隔离场所 动物屠宰加工厂（场） 动物和动物产品无害化处理场所", "符合《中华人民共和国动物防疫法》规定的动物防疫条件 取得动物防疫条件合格证", "仅译首句所列场所并列的资格与证书义务，合格与否按外部认定"],
    ["地方机构职责与政策事项的具体对应", "动物饲养场（养殖小区）、动物隔离场所、动物屠宰加工厂（场）、经营动物的集贸市场应当按照重大动物疫情应急预案的要求，制定重大动物疫情应急工作方案，确定重大动物疫情应急预备人员，储备必要的应急处理所需物资。", "动物饲养场（养殖小区） 动物隔离场所 动物屠宰加工厂（场） 经营动物的集贸市场", "制定重大动物疫情应急工作方案 确定重大动物疫情应急预备人员", "按预案要求核对组织与人员安排"],
    ["地方机构职责与政策事项的具体对应", "为了预防、控制和消除传染病的发生与流行，保障人体健康，根据《中华人民共和国传染病防治法》（以下简称《传染病防治法》）和《中华人民共和国传染病防治法实施办法》（以下简称《传染病防治法实施办法》）的规定，结合本省实际，制定本实施办法。", "《中华人民共和国传染病防治法》 《中华人民共和国传染病防治法实施办法》", "保障人体健康", "仅译本实施办法的两项依据与共同立法目的"],
    ["地方机构职责与政策事项的具体对应", "各级各类卫生防疫机构按照专业分工，承担责任范围内的传染病监测管理工作，并对下级卫生防疫机构进行业务指导。", "各级各类卫生防疫机构", "承担责任范围内的传染病监测管理工作 对下级卫生防疫机构进行业务指导", "限按专业分工在责任范围内履职"],
    ["地方机构职责与政策事项的具体对应", "本省推进与长江三角洲等区域相关省市林业有害生物防治协作，建立重大林业有害生物防治数据共享机制，开展联合监测、检疫、除治。", "本省", "林业有害生物防治协作 建立重大林业有害生物防治数据共享机制", "核对与长江三角洲等区域相关省市协作和数据共享的制度安排"],
    ["地方机构职责与政策事项的具体对应", "民兵、预备役工作应当适应新时期军事战略方针的要求，适应社会主义市场经济的需要，坚持平战结合，军民结合，注重质量建设。", "预备役工作", "适应社会主义市场经济的需要 注重质量建设", "仅列预备役工作的经济适应与质量建设要求"],
    ["地方机构职责与政策事项的具体对应", "病媒生物预防控制措施应当符合国家、省技术标准和操作规程，保障人身安全，避免和减少环境污染。", "病媒生物预防控制措施", "保障人身安全 避免和减少环境污染", "仅译安全和环保目标"],
    ["地方机构职责与政策事项的具体对应", "设区的市应当设置或者确定戒毒药物维持治疗机构，县（市）可以根据戒毒工作需要设置或者确定戒毒药物维持治疗机构。", "设区的市", "设置 确定", "设区的市负有安排戒毒药物维持治疗机构的职责，任一所列方式均可，不涉及县级裁量"],
    ["地方机构职责与政策事项的具体对应", "支持省产业技术研究院、省实验室以及省级技术创新中心、产业创新中心、制造业创新中心和工程技术创新平台等成为战略科技力量，与在苏国家实验室、国家科学技术研究开发机构和高水平研究型大学、科技领军企业等国家战略科技力量共同服务国家重大战略需要，全面提升江苏在国家创新体系中的地位。", "省产业技术研究院 省实验室 省级技术创新中心 产业创新中心 制造业创新中心 工程技术创新平台", "成为战略科技力量 共同服务国家重大战略需要", "政策支持对象与任务，不认定机构已有相应资格"],
    ["地方机构职责与政策事项的具体对应", "支持企业建立重点实验室、工程（技术）研究中心、企业技术中心、院士工作站、博士后工作站、研究生工作站等企业科学技术研究开发机构。", "企业", "重点实验室 工程（技术）研究中心 企业技术中心 院士工作站 博士后工作站 研究生工作站", "列出支持企业建立的研发机构类型"],
    ["地方机构职责与政策事项的具体对应", "艾滋病病人及病毒感染者的合法权益受法律保护。", "艾滋病病人 病毒感染者", "合法权益受法律保护", "限本条语境中的艾滋病患者与感染者的权益保护"],
    ["地方机构职责与政策事项的具体对应", "出入境检验检疫机构负责对出入境人员及国境口岸相关人员实施艾滋病监测工作。", "出入境人员 国境口岸相关人员", "出入境检验检疫机构", "仅核对艾滋病监测职责对应的法定机构"],
    ["地方机构职责与政策事项的具体对应", "行政机关作出行政决定，依法需要听证、招标、拍卖、检验、检测、检疫、勘验、鉴定、专家评审和公示的，所需时间不计算在规定的期限内。", "听证 招标 拍卖 检验 检测 检疫 勘验 鉴定 专家评审 公示", "所需时间不计算在规定的期限内", "限行政机关作出行政决定时依法需要的程序"],
    ["地方机构职责与政策事项的具体对应", "自贸试验区应当建设生物医药公共技术服务平台和开放性专业实验室，为生物医药相关技术研究提供服务和技术支撑。", "自贸试验区", "生物医药公共技术服务平台 开放性专业实验室", "仅列应当建设的两类服务设施"],
    ["地方机构职责与政策事项的具体对应", "学校组织学生军事训练活动，应当根据学生的生理、心理特点，合理安排军事训练的时间、科目和强度，制定安全预案，采取安全防护措施，保障学生的人身安全。", "学校组织学生军事训练活动", "制定安全预案 采取安全防护措施 保障学生的人身安全", "只译学校对学生的保护义务"],
    ["地方机构职责与政策事项的具体对应", "全省每年征兵的人数、次数、时间和要求，按照国务院、中央军事委员会的征兵命令执行。", "人数 次数 时间 要求", "征兵命令", "全省年度征兵所列事项均按照国务院、中央军事委员会的征兵命令执行"],
    ["地方机构职责与政策事项的具体对应", "专职人民武装干部应当从下列人员中选配：（一）军队转业军官；（二）人民武装学校毕业学员；（三）优秀退伍军人；（四）优秀民兵干部；（五）其他适合做人民武装工作的人员。", "专职人民武装干部", "军队转业军官 人民武装学校毕业学员 优秀退伍军人 优秀民兵干部 其他适合做人民武装工作的人员", "选配来源列举，是否优秀或适合另行认定"],
    ["地方机构职责与政策事项的具体对应", "民兵、预备役人员参加军事训练期间的待遇，是农村村民和企业事业单位职工的，依照《民兵工作条例》第二十四条规定执行；", "农村村民 企业事业单位职工", "《民兵工作条例》第二十四条", "限民兵、预备役人员参加军事训练期间的待遇依据"],
    ["地方机构职责与政策事项的具体对应", "畜禽定点屠宰厂（点）屠宰的畜禽，应当依法经动物卫生监督机构检疫合格，并附有检疫证明。", "畜禽定点屠宰厂（点）屠宰的畜禽", "依法经动物卫生监督机构检疫合格 附有检疫证明", "所列检疫资格与证明要求均须满足"],
    ["地方机构职责与政策事项的具体对应", "本条例规定的货值金额按照肉品品质检验合格和检疫合格的同类畜禽、畜禽产品的市场价格计算。", "畜禽 畜禽产品", "市场价格", "本条例货值金额的取价对象须同类且肉品品质检验和检疫均合格"],
    # 条文补录43201 起
    ["所在地适用对象与文件或任务的关系", "申报动物产地检疫的，应当申明动物种类、来源、数量、接收单位和调出时间，并提供下列材料：（一）养殖档案或者免疫档案；", "申报动物产地检疫", "动物种类 来源 数量 接收单位 调出时间", "核对申报时须申明的五类事项，证明材料另计"],
    ["所在地适用对象与文件或任务的关系", "以非食用为目的，出售、利用省重点和有重要生态、科学、社会价值的陆生野生动物的，应当提供狩猎、进出口等合法来源证明以及检疫证明。", "出售 利用", "合法来源证明 检疫证明", "限以非食用为目的的本条陆生野生动物，两项证明均应提供"],
    ["所在地适用对象与文件或任务的关系", "鼓励和支持数字经济领域实验室、技术创新中心、新型研发机构等科技创新平台建设，创建数字经济领域科技企业孵化器、大学科技园和众创空间等线上线下创业平台，推动数字经济科技成果转移转化。", "数字经济领域", "实验室 技术创新中心 新型研发机构", "鼓励和支持建设的科技创新平台"],
    ["所在地适用对象与文件或任务的关系", "跨县以上行政区域调运林木种子应当附有植物检疫证书、质量检验合格证书、林木种子生产经营许可证，并附有标签和使用说明。", "跨县以上行政区域调运林木种子", "植物检疫证书 质量检验合格证书 林木种子生产经营许可证 标签 使用说明", "仅译调运时列明的应附文件"],
    ["所在地适用对象与文件或任务的关系", "本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。", "畜禽 畜禽产品", "市场价格", "货值金额所用市场价格限同类且检疫和肉品品质检验均合格的对象"],
    ["所在地适用对象与文件或任务的关系", "农村牧区公路养护应当按照相关技术规范和操作规程进行，保持路基、边坡稳定，路面、构造物完好，保持农村牧区公路处于良好技术状态。", "农村牧区公路养护", "技术规范 操作规程", "核对养护须遵循的两类依据"],
    ["所在地适用对象与文件或任务的关系", "动物卫生监督机构依法对动物、动物产品实施检疫，签发检疫合格证明，加施检疫标志。", "动物 动物产品", "动物卫生监督机构", "仅译法定检疫机构的管辖对象"],
    ["所在地适用对象与文件或任务的关系", "畜禽定点屠宰厂（场）屠宰的畜禽，应当依法经动物卫生监督机构检疫合格，并附有检疫证明。", "畜禽定点屠宰厂（场）屠宰的畜禽", "依法经动物卫生监督机构检疫合格 附有检疫证明", "检疫合格与随附证明均为要求"],
    ["所在地适用对象与文件或任务的关系", "加强沿海经济带口岸设施和功能建设，推动海关、边检、海事、检验检疫等口岸查验部门实行便利通关服务，提高通关服务的质量和效率。", "海关 边检 海事 检验检疫", "实行便利通关服务", "限沿海经济带口岸查验部门的通关便利政策"],
    ["所在地适用对象与文件或任务的关系", "屠宰、经营、运输以及参加展览、演出和比赛的动物，应当附有检疫证明。", "屠宰 经营 运输 展览 演出 比赛", "检疫证明", "只列首句中动物应当附有证明的活动"],
    ["所在地适用对象与文件或任务的关系", "禁止转让、伪造、变造检疫证明、检疫标志、畜禽标识。", "转让 伪造 变造", "检疫证明 检疫标志 畜禽标识", "禁止的行为与对象交叉核对"],
    ["所在地适用对象与文件或任务的关系", "产地检疫合格的，由林业防治检疫机构签发产地检疫合格证。", "产地检疫合格", "由林业防治检疫机构签发产地检疫合格证", "限产地检疫合格后的签发义务，不涉及调运检疫"],
    ["所在地适用对象与文件或任务的关系", "畜禽屠宰厂（点）应当在畜禽进场时，查验检疫证明、畜禽标识；", "畜禽屠宰厂（点）", "检疫证明 畜禽标识", "限畜禽进场时的两项查验义务"],
    ["所在地适用对象与文件或任务的关系", "畜禽定点屠宰厂、点屠宰的畜禽，应当持有畜禽产地动物卫生监督机构出具的检疫合格证明和畜禽标识。", "畜禽定点屠宰厂", "检疫合格证明 畜禽标识", "仅译在该厂屠宰的畜禽须持有的证明和标识，检疫证明须由产地动物卫生监督机构出具"],
    ["所在地适用对象与文件或任务的关系", "常委会组成人员要强化党的创新理论武装，深入学习习近平新时代中国特色社会主义思想，特别是将学习贯彻习近平法治思想、习近平总书记关于坚持和完善人民代表大会制度的重要思想作为必修课和基本功，不断提升政治站位和理论水平。", "常委会组成人员", "习近平法治思想 习近平总书记关于坚持和完善人民代表大会制度的重要思想", "仅核对本条列为必修课和基本功的学习事项"],
    ["所在地适用对象与文件或任务的关系", "工资集体协商是调整和确定企业收入分配制度和分配标准等工资事项的基本形式。", "工资集体协商", "企业收入分配制度 分配标准", "核对作为调整和确定企业工资事项基本形式的集体协商"],
    ["所在地适用对象与文件或任务的关系", "生产种子应当执行种子生产技术操作规程和种子检验、检疫规程，保证种子符合净度、纯度、发芽率等质量要求和检疫要求。", "生产种子", "净度 纯度 发芽率", "仅核对法定质量要求的列举项目"],
    ["所在地适用对象与文件或任务的关系", "军事机关负责民兵、预备役人员的国防教育工作，协调驻地部队、军事院校参与当地的国防教育，为当地开展国防教育活动提供师资、场地以及其他便利条件。", "民兵 预备役人员", "军事机关", "核对国防教育工作的对象及负责机关"],
    ["所在地适用对象与文件或任务的关系", "人民防空战备仓库用地属于国防用地，其设备、设施属国防资产，不得侵占和破坏。", "设备 设施", "国防资产", "仅核对人民防空战备仓库有关资产的归类"],
    ["所在地适用对象与文件或任务的关系", "依法核定作为文物保护的建筑物、抢险救灾和其他临时性房屋建筑、农民自建低层住宅、涉及保密、军事等国家规定工程的建筑市场活动，以及既有住宅室内装饰装修等活动不适用本条例。", "依法核定作为文物保护的建筑物 农民自建低层住宅 既有住宅室内装饰装修", "不适用本条例", "限各项相应的建筑市场或装修活动"],
    ["所在地适用对象与文件或任务的关系", "国有林保护中心、国有林业局、森林经营局和具有森林管理职能的自然保护地等单位，负责本经营管理区域的林业有害生物防治工作，建立健全森防检疫机构，由其履行第五条第一款规定的森防检疫机构的职责。", "国有林保护中心 国有林业局 森林经营局 具有森林管理职能的自然保护地", "负责本经营管理区域的林业有害生物防治工作 建立健全森防检疫机构", "限这些单位经营管理区域的工作和机构职责"],
    ["所在地适用对象与文件或任务的关系", "具备开放条件的旧址、遗址、纪念设施，党史馆、军事馆、档案馆、博物馆、方志馆、纪念馆、美术馆、图书馆等收藏研究单位，应当按照有关规定，免费或者优惠向社会公众开放，并利用收藏的红色资源，为公众提供陈列展览、展示体验、公益讲解等服务，开展公益讲座、媒体宣传、阅读推广等传承弘扬活动。", "党史馆 军事馆 档案馆 博物馆 方志馆 纪念馆 美术馆 图书馆", "陈列展览 展示体验 公益讲解", "限具备开放条件并利用所藏红色资源面向公众的服务"],
    ["所在地适用对象与文件或任务的关系", "本条例所称辐射是指放射性辐射和电磁辐射。", "辐射", "放射性辐射 电磁辐射", "核对本条例首句的定义范围"],
    ["所在地适用对象与文件或任务的关系", "鼓励数据价值评估机构从实时性、时间跨度、样本覆盖面、完整性、数据种类级别和数据挖掘潜能等方面，探索构建数据资产定价指标体系，推动制定数据价值评估准则。", "数据价值评估机构", "实时性 时间跨度 样本覆盖面 完整性 数据种类级别 数据挖掘潜能", "鼓励探索定价指标体系的考虑因素"],
    ["所在地适用对象与文件或任务的关系", "农村公路养护应当按照技术规范和操作规程进行，做到路基稳定，路面、路肩整洁，构造物完好，排水畅通，并采取综合治理措施保证公路正常、安全使用。", "农村公路养护", "路基稳定 构造物完好 排水畅通", "仅列养护中的三项要求"],
    ["所在地适用对象与文件或任务的关系", "其他公民结合思想政治教育、拥军优属、征兵、人防战备建设、重大节日、军民共建精神文明活动等接受国防教育。", "其他公民", "思想政治教育 拥军优属 征兵 人防战备建设 重大节日 军民共建精神文明活动", "列明结合哪些活动接受国防教育"],
    ["所在地适用对象与文件或任务的关系", "从事实验动物工作的单位应当设立实验动物管理机构，配备专业技术人员，负责对实验动物项目管理和伦理审查工作。", "从事实验动物工作的单位", "设立实验动物管理机构 配备专业技术人员", "核对组织和人员配置义务，伦理审查另计"],
    ["所在地适用对象与文件或任务的关系", "从事实验动物工作的单位应当组织专业技术人员和技术工人参加与实验动物相关专业的继续教育；", "专业技术人员 技术工人", "继续教育", "限从事实验动物工作的单位应组织参加的相关专业教育"],
    ["所在地适用对象与文件或任务的关系", "本省实行实验动物许可证制度。实验动物许可证包括实验动物生产许可证和实验动物使用许可证。", "实验动物许可证", "实验动物生产许可证 实验动物使用许可证", "仅核对本省许可制度中的证件分类"],
    ["所在地适用对象与文件或任务的关系", "因采血、输血引起的纠纷，按照国家有关医疗事故处理的规定处理。", "采血 输血", "国家有关医疗事故处理的规定", "限由这两类事项引起的纠纷处理依据"],
    ["所在地适用对象与文件或任务的关系", "畜禽屠宰的检疫及其监督，依照《中华人民共和国动物防疫法》和国务院的有关规定执行。", "检疫 监督", "《中华人民共和国动物防疫法》 国务院的有关规定", "限畜禽屠宰检疫及其监督的依据"],
    ["所在地适用对象与文件或任务的关系", "经营者凭动物卫生监督机构出具的动物产品检疫证明、加施的检疫标志和畜禽定点屠宰厂（场）出具的肉品品质检验合格验讫印章、肉品品质检验合格证（标志）销售畜禽产品。", "经营者", "动物产品检疫证明 检疫标志 肉品品质检验合格验讫印章 肉品品质检验合格证（标志）", "限销售畜禽产品，前两项由动物卫生监督机构出具或加施，后两项由定点屠宰厂场出具"],
    ["所在地适用对象与文件或任务的关系", "用于农作物种植、畜禽饲养、水产养殖、绿色食品生产的种子、种畜、种禽、种苗、食用菌种等，应当是经省级以上品种鉴定机构鉴定的优良品种。", "种子 种畜 种禽 种苗 食用菌种", "经省级以上品种鉴定机构鉴定的优良品种", "限列举的种植、饲养、养殖及绿色食品生产用途"],
    ["所在地适用对象与文件或任务的关系", "自贸试验区应当积极参与并支持建设国家实验室、合肥综合性国家科学中心、合肥滨湖科学城、合芜蚌国家自主创新示范区、全面创新改革试验省等创新平台，探索科技创新、制度创新和开放创新相互促进、融通发展的新路径、新模式。", "自贸试验区", "国家实验室 合肥综合性国家科学中心 合肥滨湖科学城 合芜蚌国家自主创新示范区 全面创新改革试验省", "积极参与并支持建设的创新平台"],
    ["所在地适用对象与文件或任务的关系", "驻本省的人民解放军和人民武装警察部队，应当支持和配合地方开展国防教育。", "人民解放军 人民武装警察部队", "支持 配合", "限驻本省部队对地方国防教育的职责"],
    ["所在地适用对象与文件或任务的关系", "中国人民解放军和人民武装警察部队驻皖部队，按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》进行选举。", "中国人民解放军 人民武装警察部队", "《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》", "仅核对驻皖部队选举所依据的文件"],
    ["所在地适用对象与文件或任务的关系", "畜禽屠宰场（厂、点）和肉类加工企业应当具备国家规定的卫生条件和动物防疫条件，并按照操作规程和技术要求屠宰、加工。", "畜禽屠宰场（厂、点） 肉类加工企业", "卫生条件 动物防疫条件", "仅列须符合的国家规定资格要求"],
    ["所在地适用对象与文件或任务的关系", "具备开放条件的旧址、遗址、纪念设施或者场所，党史馆、军事馆、档案馆、博物馆、纪念馆、美术馆、图书馆等收藏研究单位应当按照有关规定，免费或者优惠向社会公众开放，并利用收藏的红色资源，开展公益讲座、媒体宣传、阅读推广等传承活动。", "党史馆 军事馆 档案馆 博物馆 纪念馆 美术馆 图书馆", "公益讲座 媒体宣传 阅读推广", "按具备开放条件、利用所藏红色资源的前提核对传承活动"],
    # 条文补录44101 起
    ["地方行政责任与适用对象的列举", "从事梅毒、淋病、麻风病、血吸虫病、疟疾、丝虫病、包虫病、肺结核病的专业防治机构应当按照规定定期向所在地卫生防疫机构报告汇总的疫情。", "梅毒 淋病 麻风病 血吸虫病 疟疾 丝虫病 包虫病 肺结核病", "定期向所在地卫生防疫机构报告汇总的疫情", "限首句所列各病种的专业防治机构按规定承担的汇总报告责任"],
    ["地方行政责任与适用对象的列举", "农业技术是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括：（一）良种繁育、栽培、肥料施用和养殖技术；", "种植业 林业 畜牧业 渔业", "科研成果 实用技术", "仅核对农业技术定义的应用行业与成果类别，不作具体技术认定"],
    ["地方行政责任与适用对象的列举", "医疗机构因应急用血需临时采集血液的，应当符合国家有关医疗机构临床用血管理规定，并确保采血用血安全。", "医疗机构", "符合国家有关医疗机构临床用血管理规定 确保采血用血安全", "仅限医疗机构因应急用血需临时采集血液的管理与安全责任"],
    ["地方行政责任与适用对象的列举", "动物饲养场、屠宰企业的执业兽医或者动物防疫技术人员应当协助官方兽医做好动物临床健康检查、动物疫病检测、动物屠宰同步检疫、动物检疫标识加施等检疫协助工作。", "动物饲养场 屠宰企业", "执业兽医 动物防疫技术人员", "仅译应当协助官方兽医的单位与人员范围"],
    ["地方行政责任与适用对象的列举", "禁止在下列海域内开采海砂：（一）军事管理区、国防设施保护范围；（二）海底电缆、管道保护范围；（三）航道、锚地、船舶定线制海区；", "航道 锚地 船舶定线制海区", "开采海砂", "仅译第三项海域与被禁止活动的对应"],
    ["地方行政责任与适用对象的列举", "鼓励改造提升食用菌菌种生产设施，引导企业运用现代化设备和先进技术，推进规范化、集约化生产经营。", "企业", "现代化设备 先进技术", "只核对引导企业采用的两类投入，不推定特定生产工艺"],
    ["地方行政责任与适用对象的列举", "铁路、公路、电力、石油、燃气、化工管道的管理单位、工矿企业在野外施工作业，应当在易引发火灾的地段和地带，设置防火隔离带和防火警示宣传标志，并做好防扑火工作。", "铁路 公路 电力 石油 燃气 化工管道", "防火隔离带 防火警示宣传标志", "限各项管理单位在野外施工时对易引发火灾地段所负的设置义务"],
    ["地方行政责任与适用对象的列举", "在湖面区严禁从事下列活动：（一）埋放和倾倒放射性物体、有害矿物原料及废弃物；", "湖面区", "埋放 倾倒", "只列首项禁止的行为，限所列放射性物体、有害矿物原料及废弃物"],
    ["地方行政责任与适用对象的列举", "监管场所应当对监管场所内的艾滋病病毒感染者和艾滋病病人采取防治措施，防止艾滋病的传播。", "监管场所", "艾滋病病毒感染者 艾滋病病人", "只核对监管场所对场所内人员负有防治责任的对象"],
    ["地方行政责任与适用对象的列举", "监管场所医疗机构或者承担监管场所医疗职责的医疗机构，应当按规定程序对监管场所内符合抗病毒治疗条件的艾滋病病毒感染者和艾滋病病人开展抗病毒治疗;及时将解除监管的艾滋病病毒感染者和艾滋病病人的有关信息告知监管场所所在地和其户籍地或者居住地的疾病预防控制机构。", "监管场所医疗机构 承担监管场所医疗职责的医疗机构", "告知", "只译解除监管时这两类机构对所列人员信息的及时告知职责，受领机关另核"],
    ["地方行政责任与适用对象的列举", "鼓励医疗机构根据本医疗机构临床用药需要配制和使用中药制剂，支持应用传统工艺配制中药制剂，支持以中药制剂为基础研制中药新药，促进中医药发展。", "医疗机构", "配制 使用", "限本机构临床用药需要下对中药制剂的鼓励性规定"],
    ["地方行政责任与适用对象的列举", "放射性工作场所应当实行分区管理，划分为控制区和监督区，严格控制污染扩散，保障环境安全。", "放射性工作场所", "控制区 监督区", "仅译分区管理的两类法定区域"],
    ["地方行政责任与适用对象的列举", "生产、销售、使用、贮存、处置放射性物质和射线装置的场所以及运输放射性物质和含放射源的射线装置的工具，应当设置明显的放射性标识、标志和中文警示说明。", "生产 销售 使用 贮存 处置", "放射性标识 标志 中文警示说明", "限涉及放射性物质和射线装置的对应场所应当设置的明显提示"],
    ["地方行政责任与适用对象的列举", "运输动物或者动物产品的，货主以及承运人应当按照《动物检疫合格证明》填写的目的地运抵，中途不得转运、销售、更换动物或者动物产品。", "货主 承运人", "转运 销售 更换", "限运输动物或者动物产品的途中禁止行为"],
    ["地方行政责任与适用对象的列举", "运输、携带、寄递国家重点保护野生动物或者其制品出县境的，应当持有或者附有特许猎捕证、人工繁育许可证、批准文件的副本或者专用标识，以及检疫证明。", "运输 携带 寄递", "检疫证明", "限将国家重点保护野生动物或者其制品带出县境时需持有或附有的共同证明，其他凭据另计"],
    ["地方行政责任与适用对象的列举", "鼓励党史馆、军事馆、档案馆、博物馆、纪念馆、美术馆、图书馆等收藏研究单位开展红色资源保护和传承的业务交流，探索成立馆际联盟，推动在资源共享、展览展示、保护利用等领域的合作。", "党史馆 军事馆 档案馆 博物馆 纪念馆 美术馆 图书馆", "资源共享 展览展示 保护利用", "鼓励所列收藏研究单位推动的红色资源合作领域"],
    ["地方行政责任与适用对象的列举", "劳动报酬主要包括：（一）工资分配制度、工资标准和工资支付办法；", "劳动报酬", "工资分配制度 工资标准 工资支付办法", "仅核对第一项的工资事项"],
    ["地方行政责任与适用对象的列举", "平时训练、演练、遂行非战争军事行动征用民用资源的，由使用单位按照租用方式计价结算补偿费用。", "平时训练 演练 遂行非战争军事行动", "使用单位 租用方式", "限征用民用资源时负责计价结算补偿费用的单位及计价方式"],
    ["地方行政责任与适用对象的列举", "驻军利用符合国土空间规划的自用土地建设供部队使用的住房的，执行军队和当地人民政府住房建设有关规定，并享受相应的优惠政策。", "军队 当地人民政府", "住房建设有关规定", "限驻军用符合国土空间规划的自用土地为部队建设住房应遵循的两方规定"],
    ["地方行政责任与适用对象的列举", "产地检疫、调运检疫或者复检，应当按照有关技术规程实施。", "产地检疫 调运检疫 复检", "有关技术规程", "只列三类工作共同遵循的依据"],
    ["地方行政责任与适用对象的列举", "鼓励发展和引进高新水产养殖技术，开发名特优养殖新品种和出口创汇产品；", "发展 引进", "高新水产养殖技术", "所列为鼓励性政策"],
    ["地方行政责任与适用对象的列举", "本条例规定的货值金额按照同类检疫合格及肉品品质检验合格的牲畜、牲畜产品的市场价格计算。", "牲畜 牲畜产品", "市场价格", "货值金额以同类且检疫和肉品品质检验均合格的对象为取价依据"],
    ["地方行政责任与适用对象的列举", "本办法适用于中国人民武装警察部队。军队离休、退休干部和退休士官的抚恤优待，按照本办法有关现役军人抚恤优待的规定执行。", "退休干部 退休士官", "本办法有关现役军人抚恤优待的规定", "仅译军队退休干部和退休士官的抚恤优待适用依据"],
    ["地方行政责任与适用对象的列举", "驻省人民解放军和人民武装警察部队要大力支持、配合地方开展国防教育工作，积极开展国防教育的理论研究活动。", "驻省人民解放军 人民武装警察部队", "支持 配合", "限驻省部队对地方国防教育工作的职责"],
    ["地方行政责任与适用对象的列举", "鼓励有条件的地区对其他畜禽实行集中屠宰、集中检疫制度，参照本条例进行管理，具体办法由设区的市根据实际情况制定。", "有条件的地区", "集中屠宰 集中检疫制度", "限对其他畜禽的鼓励性制度安排"],
    ["地方行政责任与适用对象的列举", "本条例规定的货值金额按照肉品品质检验合格和检疫合格的同类家畜、家畜产品的市场价格计算。", "家畜 家畜产品", "市场价格", "本条例货值金额使用肉品品质检验和检疫合格的同类对象市场价格"],
    ["地方行政责任与适用对象的列举", "逐步推行政府向具备专业技术条件的社会化防治组织购买林业有害生物疫情除治、疫情调查等服务。", "政府", "疫情除治 疫情调查", "逐步推行向具备专业技术条件的社会化防治组织购买的林业有害生物防治服务"],
    # 条文补录44401 起
    ["适用对象与法定事项的地方条文列举", "发生林业检疫性有害生物危害时，由林业生产经营者在当地人民政府支持指导下负责除治。", "林业生产经营者", "负责除治", "只列首句林业检疫性有害生物危害发生时在当地政府支持指导下的责任，特定区域另计"],
    ["适用对象与法定事项的地方条文列举", "在调处山林权属争议时，按中国人民解放军最新版军事地形图所划的县界确定山林坐落地，但前述县界不能代替山林权属界线，也不作为法定的行政区划界线。", "县界", "山林权属界线 法定的行政区划界线", "调处山林权属争议时，所引图示县界不能替代前者也不能作为后者"],
    ["适用对象与法定事项的地方条文列举", "本条例所称植物保护，是指对农业有害生物实施监测、预报、预防、治理、控制和农业植物检疫，以及相关技术和产品的研究、试验、示范与推广的行为。", "植物保护", "研究 试验 示范 推广", "仅译本条纳入定义的相关技术和产品活动类别"],
    ["适用对象与法定事项的地方条文列举", "农村公路养护应当按照技术规范和操作规程进行，保持路基、路面、桥梁涵洞、隧道和附属设施处于良好技术状态，保证农村公路正常使用。", "农村公路养护", "路基 路面 桥梁涵洞 隧道 附属设施", "所列部分均须保持良好技术状态"],
    ["适用对象与法定事项的地方条文列举", "动物、动物产品的检疫信息，应当与动物检疫合格证明标注的数量、种类、标识、用途、生产单位、启运地、到达地等信息一致。", "动物 动物产品", "数量 种类 标识 用途 生产单位 启运地 到达地", "检疫信息与合格证明须一致的列举字段"],
    ["适用对象与法定事项的地方条文列举", "动物卫生监督检查站对经过的动物、动物产品，应当按照下列规定查验相关资料：（一）运输动物的,查验动物检疫合格证明、畜禽标识;（二）运输动物产品的,查验动物检疫合格证明、检疫标志。", "运输动物的", "动物检疫合格证明 畜禽标识", "仅译动物卫生监督检查站查验运送动物时的两项资料"],
    ["适用对象与法定事项的地方条文列举", "禁止在南水北调工程保护范围内生产、加工、储存易燃、易爆、剧毒、放射性等危险物品，倾倒废液、废渣等有毒有害物质，以及实施影响工程运行、危害工程安全和供水安全的其他行为。", "南水北调工程保护范围", "废液 废渣", "只核对禁止倾倒的有毒有害物质示例"],
    ["适用对象与法定事项的地方条文列举", "运输、邮寄、携带省重点保护野生动物及其制品出县境的，应当持有狩猎、人工繁育、进出口等合法来源证明，以及检疫证明。", "运输 邮寄 携带", "合法来源证明 检疫证明", "限将省重点保护野生动物及其制品带出县境，所列证明均须持有"],
    ["适用对象与法定事项的地方条文列举", "军事建设工程、抢险救灾及其他临时性建筑和农民宅基地自建两层以下住宅的勘察设计活动，不适用本条例。", "军事建设工程 抢险救灾及其他临时性建筑 农民宅基地自建两层以下住宅", "不适用本条例", "仅限所列项目的勘察设计活动"],
    ["适用对象与法定事项的地方条文列举", "支持国家生物育种产业创新中心、神农种业实验室、中国农业科学院中原研究中心、种质资源库（圃、场）等发挥公益属性，为中原农谷的种业科技成果转化提供数据开放、技术验证、检验检测、示范应用等服务，为中原农谷科技成果的落地推广提供便利。", "国家生物育种产业创新中心 神农种业实验室 中国农业科学院中原研究中心 种质资源库（圃、场）", "数据开放 技术验证 检验检测 示范应用", "只列政策支持所列单位为中原农谷成果转化提供的公益服务类别"],
    ["适用对象与法定事项的地方条文列举", "中原农谷应当根据种业研发实际需要，完善隔离检疫、冷链物流、电商仓储等配套设施，建设标准化种子、种苗、种畜（禽）交易市场，为种业产业发展提供基础支撑。", "中原农谷", "隔离检疫 冷链物流 电商仓储", "按种业研发实际需要完善的配套设施类别"],
    ["适用对象与法定事项的地方条文列举", "支持农业资源综合开发，推行绿色生产方式，采用节水、节肥、节药、节能等先进种植养殖技术和设备，发展高效生态循环农业。", "绿色生产方式", "节水 节肥 节药 节能", "支持农业资源综合开发中所列的资源节约目标"],
    ["适用对象与法定事项的地方条文列举", "交通、气象、环保、卫生防疫、社会保障和公用事业等社会公共服务单位应当准确、及时、全面地提供与群众生产生活相关的信息服务，逐步应用信息技术开展业务。", "交通 气象 环保 卫生防疫 社会保障 公用事业", "准确 及时 全面", "所列公共服务单位对群众生产生活相关信息服务的三项要求"],
    ["适用对象与法定事项的地方条文列举", "经检疫合格的动物、动物产品，由动物防疫监督机构出具检疫证明，动物产品同时加盖或者加封动物防疫监督机构统一使用的验讫标志。", "动物 动物产品", "动物防疫监督机构", "仅核对检疫合格后出具证明的机关，产品验讫标志另计"],
    ["适用对象与法定事项的地方条文列举", "农民自建三层以下住宅、抢险救灾及其他临时性房屋建筑和军事等国家规定的工程等建筑市场活动不适用本条例。", "农民自建三层以下住宅 抢险救灾及其他临时性房屋建筑", "不适用本条例", "限上述建筑市场活动"],
    ["适用对象与法定事项的地方条文列举", "植物检疫人员在执行植物检疫任务时，应穿着植物检疫制服和佩带检疫标志，出示植物检疫员证和行政执法证件。", "植物检疫人员", "植物检疫员证 行政执法证件", "执行任务时应当出示的两种证件"],
    ["适用对象与法定事项的地方条文列举", "各级植物检疫机构对本地区的种子、苗木等繁殖材料的繁育、生产基地，应当实施产地检疫。", "种子 苗木", "产地检疫", "各级植物检疫机构对本地区所列繁殖材料繁育生产基地的职责"],
    ["适用对象与法定事项的地方条文列举", "专职人民武装干部应当优先从人民武装学校毕业学员、军队转业军官和其他大中专院校毕业生中选配；", "专职人民武装干部", "人民武装学校毕业学员 军队转业军官 其他大中专院校毕业生", "列明优先选配来源，不排除后续列举的其他来源"],
    ["适用对象与法定事项的地方条文列举", "河南省科学院设立理事会，实行院长负责制，采用以研究所、实验室、产业研究院、中试基地、实验装置等为主体的运行模式。", "河南省科学院", "设立理事会 实行院长负责制", "核对组织管理体制"],
    ["适用对象与法定事项的地方条文列举", "农村公路养护应当按照技术规范和操作规程进行，做到路基、边坡稳定，路面、构造物完好，排水畅通，保证公路处于良好的技术状态。", "农村公路养护", "技术规范 操作规程", "限养护遵循的两类依据"],
    ["适用对象与法定事项的地方条文列举", "建立、完善自然灾害的监测和防控体系，加强应急救援、卫生防疫、转移安置等防灾减灾知识普及、技能培训和设施建设，提高贫困地区防灾减灾能力。", "应急救援 卫生防疫 转移安置", "知识普及 技能培训 设施建设", "核对提高贫困地区防灾减灾能力的工作范围"],
    ["适用对象与法定事项的地方条文列举", "驻鄂人民解放军和人民武装警察部队应当支持和配合地方开展国防教育。", "驻鄂人民解放军 人民武装警察部队", "支持 配合", "限驻鄂部队对地方开展国防教育的职责"],
    ["适用对象与法定事项的地方条文列举", "鼓励和扶持社会化防治组织开展林业有害生物调查监测、灾害鉴定、风险评估、疫情治理及其监理等活动。", "社会化防治组织", "调查监测 灾害鉴定 风险评估 疫情治理", "仅列鼓励和扶持开展的林业有害生物防治服务类别"],
    ["适用对象与法定事项的地方条文列举", "民兵、预备役部队军事训练经费，以上级下达的年度训练任务及人均开支标准为基数计算。", "民兵 预备役部队", "年度训练任务 人均开支标准", "仅核对军事训练经费计算采用的两项基数，不推定支出金额"],
    ["适用对象与法定事项的地方条文列举", "流动人口在传染病防治、儿童规划免疫、妇幼保健、计划生育等方面，享受与居住地户籍人口同等的免费服务和优惠政策。", "传染病防治 儿童规划免疫 妇幼保健 计划生育", "免费服务 优惠政策", "流动人口与居住地户籍人口享受同等待遇的领域和项目"],
    ["适用对象与法定事项的地方条文列举", "职工方和企业方可以就工资分配制度以及下列内容进行集体协商：（一）本企业最低工资标准；", "职工方 企业方", "工资分配制度 本企业最低工资标准", "仅译双方可以集体协商的两类事项，不赋予单方决定权"],
    ["适用对象与法定事项的地方条文列举", "军事港口和渔业港口不适用本办法。", "军事港口 渔业港口", "不适用本办法", "本条明列的适用排除对象"],
    ["适用对象与法定事项的地方条文列举", "鼓励和支持林业有害生物防治检疫科学研究，引进、推广和应用先进技术，提高防治检疫科技水平。", "林业有害生物防治检疫", "引进 推广 应用", "只表示对先进技术引进、推广和应用的鼓励与支持"],
    ["适用对象与法定事项的地方条文列举", "科研开发机构、高等院校应当通过举办讲座、开放实验室、提供咨询等形式，向社会宣传科学思想、科学方法和科学知识。", "科研开发机构 高等院校", "举办讲座 开放实验室 提供咨询", "条列机构面向社会开展科普的示例形式"],
    ["适用对象与法定事项的地方条文列举", "鼓励企业建立有利于技术创新的分配制度，对科学技术人员及有关管理人员实行高薪聘任、技术入股、股权奖励等激励机制。", "科学技术人员 有关管理人员", "高薪聘任 技术入股 股权奖励", "鼓励企业实行的激励机制及适用人员"],
    ["适用对象与法定事项的地方条文列举", "为了保护和合理利用野生动植物资源，拯救濒临灭绝的物种，保持自然生态平衡，维护生物安全和生态安全，切实保障人民群众生命健康安全，根据宪法和法律的有关规定，结合我省实际情况，制定本条例。", "宪法 法律", "拯救濒临灭绝的物种 保持自然生态平衡 维护生物安全和生态安全", "仅列本条例制定依据及部分共同立法目的"],
    ["适用对象与法定事项的地方条文列举", "医疗废物集中处置设施建设的标准，医疗废物集中处置中的技术要求、安全防护、突发事故的预防和应急措施，重大疫情期间医疗废物管理、人员培训等，应当符合国家医疗废物集中处置技术规范的要求。", "设施建设的标准 人员培训", "国家医疗废物集中处置技术规范", "只核对医疗废物集中处置应遵循的文件"],
    ["适用对象与法定事项的地方条文列举", "承担国防教育军事训练的单位，应当根据参训人员的生理、心理特点，合理安排军事训练的时间、科目和强度，制定安全预案，采取安全防护措施，保障参训人员的人身安全。", "承担国防教育军事训练的单位", "制定安全预案 采取安全防护措施 保障参训人员的人身安全", "限参训人员的安全保护责任"],
    ["适用对象与法定事项的地方条文列举", "从事实验动物保种、繁育、供应等生产活动的单位和个人，应当取得由省人民政府科学技术主管部门颁发的实验动物生产许可证。", "单位 个人", "实验动物生产许可证", "限首句生产活动，发证机关为省人民政府科学技术主管部门"],
    ["适用对象与法定事项的地方条文列举", "实验动物的生产、使用许可证不得转借、转让、出租或者超许可范围使用。", "生产 使用", "转借 转让 出租 超许可范围使用", "限实验动物两类许可证禁止的行为"],
    ["适用对象与法定事项的地方条文列举", "鼓励共享实验动物的实验数据和资源，倡导减少、替代使用实验动物和优化动物实验方法。", "实验动物", "实验数据 资源", "限鼓励共享的两项对象"],
    ["适用对象与法定事项的地方条文列举", "从事实验动物工作的人员在生产、使用和运输过程中应当维护实验动物福利，关爱实验动物，不得虐待实验动物。", "生产 使用 运输", "维护实验动物福利 关爱实验动物 不得虐待实验动物", "仅译从业人员在三个环节的动物福利义务"],
    ["适用对象与法定事项的地方条文列举", "实验动物的检测工作应当科学、公正、准确，检测报告应当内容齐全，数据准确，结论明确。", "检测报告", "内容齐全 数据准确 结论明确", "实验动物检测报告须同时具备的要求"],
    ["适用对象与法定事项的地方条文列举", "军事建设工程、抢险救灾及其他临时性建筑和农民宅基地自建两层以下住宅的勘察、设计活动，不适用本条例。", "军事建设工程 抢险救灾及其他临时性建筑 农民宅基地自建两层以下住宅", "不适用本条例", "限所列项目的勘察、设计活动"],
    ["适用对象与法定事项的地方条文列举", "抢险救灾工程、临时性建设工程、军事建设工程、农民自建低层房屋建筑工程，不适用本条例。", "抢险救灾工程 临时性建设工程 军事建设工程 农民自建低层房屋建筑工程", "不适用本条例", "核对排除适用的四类工程"],
    ["适用对象与法定事项的地方条文列举", "从事销售进口食品、食品添加剂、食品相关产品的经营者应当查验所经营的进口食品、食品添加剂、食品相关产品的入境货物检验检疫证明，核对产品名称及生产批号、生产日期与入境货物检验检疫证明的一致性。", "进口食品 食品添加剂 食品相关产品", "产品名称 生产批号 生产日期", "销售进口产品的经营者应与入境货物检验检疫证明核对的项目"],
    ["适用对象与法定事项的地方条文列举", "农村公路养护应当按照国家和自治区技术规范和操作规程进行，做好路基、路面、桥梁、隧道、涵洞以及有关设施的养护工作。", "农村公路养护", "路基 路面 桥梁 隧道 涵洞", "须按国家和自治区技术规范及操作规程养护的部分对象"],
    ["适用对象与法定事项的地方条文列举", "屠宰、经营或者运输动物和动物产品的货主或者承运人，应当持有有效的检疫证明、检疫标志或者畜禽标识。禁止转让、伪造、变造、冒用检疫证明、检疫标志或者畜禽标识。", "转让 伪造 变造 冒用", "检疫证明 检疫标志 畜禽标识", "仅译第二句所列禁止行为和对应的证明标识"],
    ["适用对象与法定事项的地方条文列举", "本办法所称农业技术，是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括良种繁育、施用肥料、病虫草鼠害防治、饲料加工、栽培和养殖技术，捕捞技术，农副产品加工、保鲜、贮运技术，农业机械技术和农用航空技术，农田水利、土壤改良与水土保持技术，农村供水、农村能源利用和农业环境保护技术，农业气象技术以及农业经营管理技术等。", "种植业 林业 畜牧业 渔业", "科研成果 实用技术", "农业技术定义的适用行业和成果类型"],
    # 条文补录44501 起
    ["行政主体与所列义务或权限的对应范围", "对民兵、预备役人员实行人民武装、国防后备力量培训和民兵训练制度。自治区人民武装学校负责培训乡镇新招收的专职人民武装干部，并负责轮训县（市、区）人民武装部团以上干部；", "自治区人民武装学校", "乡镇新招收的专职人民武装干部", "仅译第二句中自治区学校对应的培训对象，不包括轮训"],
    ["行政主体与所列义务或权限的对应范围", "鼓励和支持建设南繁国家实验室、南繁科技城、南繁国际种业贸易中心等高端南繁产业研发与贸易组织，推动种业创新、资源集聚，促进南繁产业化、市场化、专业化、集约化、国际化发展。", "南繁国家实验室 南繁科技城 南繁国际种业贸易中心", "种业创新 资源集聚", "仅列鼓励建设的研发与贸易组织和共同政策目的"],
    ["行政主体与所列义务或权限的对应范围", "驻琼人民解放军和人民武装警察部队按照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》选举产生出席不设区的市、市辖区、县、自治县人民代表大会的代表。", "驻琼人民解放军 人民武装警察部队", "不设区的市 市辖区 县 自治县", "限驻琼部队按所引办法选举出席相应地方人民代表大会的代表"],
    ["行政主体与所列义务或权限的对应范围", "驻琼人民解放军、人民武装警察部队应当支持并指导驻地开展国防教育。", "驻琼人民解放军 人民武装警察部队", "支持 指导", "限驻琼部队对驻地国防教育的职责"],
    ["行政主体与所列义务或权限的对应范围", "军事系统的无线电监督管理，按照国家和军队有关规定执行。", "军事系统的无线电监督管理", "国家 军队", "仅核对所适用规定的来源"],
    ["行政主体与所列义务或权限的对应范围", "林木种子生产应当执行种子生产技术规程、种子标准和种子检验、检疫规程。", "林木种子生产", "种子生产技术规程 种子标准", "只列首句的部分法定依据，其余检验检疫规程另计"],
    ["行政主体与所列义务或权限的对应范围", "自然保护区、风景名胜区和森林公园、重点生态公益林区等应当根据森林防火工作需要，加强森林防火基础设施建设，配备必要的森林防火设备。", "自然保护区 风景名胜区 森林公园 重点生态公益林区", "加强森林防火基础设施建设 配备必要的森林防火设备", "根据森林防火工作需要所负的两项保障责任"],
    ["行政主体与所列义务或权限的对应范围", "公共场所、场站码头、公共交通工具在疫情防控期间应当落实日常清洁、通风消毒等卫生措施。", "公共场所 场站码头 公共交通工具", "日常清洁 通风消毒", "限疫情防控期间的场所卫生责任"],
    ["行政主体与所列义务或权限的对应范围", "驻本省的人民解放军、人民武装警察部队应当加强对官兵的法制教育，增强维护社会治安的责任感，协助地方政府做好社会治安综合治理工作，开展军、警、民治安联防和军、警、民共建文明单位活动，维护社会治安。", "人民解放军 人民武装警察部队", "加强对官兵的法制教育 协助地方政府做好社会治安综合治理工作", "仅查驻本省部队的法制教育与协助职责"],
    ["行政主体与所列义务或权限的对应范围", "人工繁育国家重点保护野生动物和有重要生态、科学、社会价值的陆生野生动物以及省重点保护野生动物的，其场所、设施、技术等应当符合有关标准和防疫要求，并按照相关规定建立物种系谱、繁育档案和个体数据，保证动物来源合法，可追溯。", "国家重点保护野生动物 省重点保护野生动物", "物种系谱 繁育档案 个体数据", "人工繁育上述保护动物时应按规定建立的溯源资料"],
    ["行政主体与所列义务或权限的对应范围", "农药生产企业、农药经营者、专业化病虫害防治服务组织等行业的协会应当宣传普及农药管理知识，提供行业相关信息、技术、安全用药培训等服务。", "农药生产企业 农药经营者 专业化病虫害防治服务组织", "宣传普及农药管理知识 行业相关信息", "只译相应行业协会宣传管理知识并提供信息服务的责任，义务主体为协会"],
    ["行政主体与所列义务或权限的对应范围", "各级植物检疫机构根据工作需要，可以建立健全植物检疫实验室或检验室，配备必要的检验、监测设备。", "各级植物检疫机构", "植物检疫实验室 检验室", "限按工作需要可以建立健全的机构设施类别"],
    ["行政主体与所列义务或权限的对应范围", "各级植物检疫机构，应对本地区的种子、苗木和其他繁殖材料的繁育单位和应施检疫的植物、植物产品的生产、经营单位进行植物检疫登记。", "种子 苗木 其他繁殖材料", "植物检疫登记", "限各级植物检疫机构对本地区列举材料繁育单位的登记职责"],
    ["行政主体与所列义务或权限的对应范围", "植物检疫对象和应施检疫的植物、植物产品名单内的检疫分工，按国务院《植物检疫条例》的规定执行。", "植物检疫对象 应施检疫的植物", "国务院《植物检疫条例》", "只译所列名单内检疫分工的依据"],
    ["行政主体与所列义务或权限的对应范围", "省内调运应施检疫的植物、植物产品，由县级以上植物检疫机构检疫。", "植物 植物产品", "县级以上植物检疫机构", "仅核对在省内调运应施检疫对象的管辖机关"],
    ["行政主体与所列义务或权限的对应范围", "对可能被检疫对象污染的包装材料、运载工具、场地、仓库等应实施检疫；", "包装材料 运载工具 场地 仓库", "应实施检疫", "限可能受到检疫对象污染的情形，是否存在该可能性取外部判断"],
    ["行政主体与所列义务或权限的对应范围", "进出境植物的检疫，按照《中华人民共和国进出境动植物检疫法》及其实施条例的规定执行。", "进出境植物的检疫", "《中华人民共和国进出境动植物检疫法》 实施条例", "仅译本地条文指定适用的文件"],
    ["行政主体与所列义务或权限的对应范围", "生产、销售、使用放射性同位素和射线装置的单位应当建立辐射监测制度，组织对从业人员个人辐射剂量、工作场所及周围环境进行监测，并建立相应档案。", "生产 销售 使用", "建立辐射监测制度 建立相应档案", "限涉及放射性同位素和射线装置的单位，仅译制度和记录义务"],
    ["行政主体与所列义务或权限的对应范围", "使用工业废渣、石材加工的建筑材料和装饰材料应当符合国家建筑材料放射性核素控制标准。", "建筑材料 装饰材料", "国家建筑材料放射性核素控制标准", "仅译使用工业废渣或石材加工的两类材料对应的法定标准"],
    ["行政主体与所列义务或权限的对应范围", "放射性固体废物处置设施和铀（钍）矿的尾矿库等依法退役后，运行管理单位应当按规定对退役后的场所进行安全监护、监测，确保辐射环境安全。", "运行管理单位", "安全监护 监测", "限所列场所依法退役后按规定承担的管理职责"],
    ["行政主体与所列义务或权限的对应范围", "三江新区应当推动国家级和省级重点实验室、技术创新中心、新兴产业创新中心、制造业创新中心等科技创新平台的布局建设，依托相关科技创新中心和园区打造科技创新体集群。", "三江新区", "国家级和省级重点实验室 技术创新中心 新兴产业创新中心 制造业创新中心", "仅核对新区应推动布局建设的创新平台类别"],
    ["行政主体与所列义务或权限的对应范围", "本条例所称农业技术，是指应用于种植业、林业、畜牧业、渔业的科研成果和实用技术，包括良种繁育、施用肥料、病虫害防治、栽培和养殖技术，农副产品加工、保鲜、贮运技术，农业机械技术，农田水利、土壤改良和水土保持技术，农村供水、能源利用和农业环境保护技术，农业气象技术以及农业经营管理技术等。", "种植业 林业 畜牧业 渔业", "科研成果 实用技术", "仅列农业技术定义中的行业对应和成果类型"],
    ["行政主体与所列义务或权限的对应范围", "屠宰、经营、运输的动物，以及用于科研、教学、药用、展示、演出和比赛等非食用性利用的动物，应当附有检疫证明；", "科研 教学 药用 展示 演出 比赛", "检疫证明", "限所列非食用性利用的动物应附的证明"],
    ["行政主体与所列义务或权限的对应范围", "销售动物以及动物产品实行检疫证明明示制度，经营者应当将销售的动物以及动物产品检疫证明明示，接受社会监督。", "动物 动物产品", "检疫证明明示 接受社会监督", "仅译销售时经营者的证明公示和接受监督义务"],
    ["行政主体与所列义务或权限的对应范围", "按照德才兼备的标准，配备基层专职人民武装干部。基层专职人民武装干部主要从人民武装院校毕业学员中选拔和军队转业干部中选配，也可以从地方大专院校毕业生和地方党政干部中选配。", "人民武装院校毕业学员 军队转业干部", "基层专职人民武装干部", "仅核对两类主要选拔选配来源，不排除其他法定来源"],
    ["行政主体与所列义务或权限的对应范围", "支持赤水河流域酱香型白酒生产企业、行业协会、科研机构及高等院校开展酿造环境生态结构、酿造微生物结构、酒体风味结构等内在机理研究，加强活性物质、理化指标、质量谱系、酒体风味等智能识别和数据分析应用，建立赤水河流域酱香型白酒微生物菌种资源库。", "行业协会 科研机构 高等院校", "酿造环境生态结构 酒体风味结构", "仅核对支持开展赤水河流域酱香型白酒相关机理研究的部分主体和主题"],
    ["行政主体与所列义务或权限的对应范围", "军事禁区外围安全控制范围内的土地及其附着物，不因划入控制范围而改变原所有权、使用权。", "土地 附着物", "所有权 使用权", "仅确认划入本条范围本身不改变原有两类权利"],
    ["行政主体与所列义务或权限的对应范围", "动物、动物产品在县内经营的，须有产地检疫证明；", "动物 动物产品", "产地检疫证明", "仅列县内经营应有的证明"],
    ["行政主体与所列义务或权限的对应范围", "动物的屠宰检疫由动物防疫监督机构实施。", "动物的屠宰检疫", "动物防疫监督机构", "仅核对首句规定的实施机关"],
    ["行政主体与所列义务或权限的对应范围", "动物防疫监督工作人员执行动物防疫和动物防疫监督任务时，应当佩戴标志，出示执法证件，依法行政，文明执法。", "动物防疫监督工作人员", "佩戴标志 出示执法证件 依法行政 文明执法", "限执行动物防疫和动物防疫监督任务时的要求"],
    ["行政主体与所列义务或权限的对应范围", "从事实验动物工作的单位应当设立实验动物管理机构，配备专业技术人员，负责对实验动物项目的管理和对动物实验伦理审查。", "从事实验动物工作的单位", "设立实验动物管理机构 配备专业技术人员", "仅列组织管理和人员配备要求"],
    ["行政主体与所列义务或权限的对应范围", "从事实验动物工作的单位应当组织专业技术人员和技术工人参加实验动物相关专业的继续教育；", "专业技术人员 技术工人", "继续教育", "核对单位应组织参加实验动物相关专业继续教育的人员范围"],
    ["行政主体与所列义务或权限的对应范围", "从事实验动物工作的单位应当对从事实验动物的工作人员采取安全防护措施，每年组织身体健康检查，确保工作人员的安全。", "从事实验动物工作的单位", "采取安全防护措施 每年组织身体健康检查", "限对相关工作人员的安全保障和年度健康检查义务"],
    ["行政主体与所列义务或权限的对应范围", "猪、牛、羊等牲畜应当实行定点交易、屠宰、检疫、检验。", "猪 牛 羊", "交易 屠宰 检疫 检验", "只核对各类牲畜须实行定点管理的事项"],
    ["行政主体与所列义务或权限的对应范围", "全社会大力营造人文关怀的社会氛围，不得歧视艾滋病病毒感染者和艾滋病病人（以下简称感染者和病人）。感染者和病人及其家庭成员的婚姻、就业、就医、入学、入托、抚养、赡养等合法权益受法律保护。", "感染者 病人 家庭成员", "婚姻 就业 就医 入学 入托 抚养 赡养", "限第二句中艾滋病病毒感染者和病人及其家庭成员受法律保护的合法权益"],
    ["行政主体与所列义务或权限的对应范围", "鼓励企业、院校、科研机构驯化、培育、示范和推广花卉新品种，开展花卉生产技术以及产品标准、土壤治理、病虫害防治、采后处理、贮藏运输等技术的研究和推广应用。", "企业 院校 科研机构", "示范 推广", "仅译鼓励参与花卉新品种示范推广的主体"],
    ["行政主体与所列义务或权限的对应范围", "驻藏人民解放军、武装警察部队依照国家和军队的有关规定，协助、支持地方人民政府开展国防教育，并根据需要，为驻地有组织的国防教育活动选派军事教员，提供军事训练场地及其他便利条件。", "驻藏人民解放军 武装警察部队", "协助 支持", "限驻藏部队按国家和军队规定就地方政府开展国防教育承担的职责"],
    ["行政主体与所列义务或权限的对应范围", "血站是采集、提供临床用血的机构，是不以营利为目的的公益性组织。", "血站", "不以营利为目的 公益性组织", "只核对临床用血机构的非营利性和公益性质"],
    ["行政主体与所列义务或权限的对应范围", "自贸试验区与\"一带一路\"沿线国家开展海关、检验检疫、认证认可、标准计量等方面的合作与交流，探索与\"一带一路\"沿线国家开展贸易供应链安全与便利合作，逐步实现信息互换、标准互认、执法互助。", "自贸试验区", "海关 检验检疫 认证认可 标准计量", "限与一带一路沿线国家开展合作交流的列举领域"],
    ["行政主体与所列义务或权限的对应范围", "公路养护应当按照技术规范和操作规程作业，保证公路路基稳定，路面平整，桥隧构造物和附属设施完好。", "公路养护", "公路路基稳定 路面平整", "只列公路养护须保证的两项结果"],
    ["行政主体与所列义务或权限的对应范围", "学校以及承担学生军事训练的单位，应当针对不同年龄段的学生科学制定军事训练方案、军事体验方案，建立安全制度，制定安全预案，防止事故发生。", "学校 承担学生军事训练的单位", "建立安全制度 制定安全预案 防止事故发生", "仅译对学生的安全保护义务"],
    ["行政主体与所列义务或权限的对应范围", "为了实施《中华人民共和国动物防疫法》，结合本省实际，制定本办法。", "制定本办法", "实施《中华人民共和国动物防疫法》 结合本省实际", "只列本省实施办法的制定目的与地方依据"],
    ["行政主体与所列义务或权限的对应范围", "军事建设工程、抢险救灾工程、农民自建低层住宅以及其他临时性建筑，不适用本条例。", "军事建设工程 抢险救灾工程 农民自建低层住宅 其他临时性建筑", "不适用本条例", "核对本条所列不适用范围"],
    ["行政主体与所列义务或权限的对应范围", "放射性物质和射线装置应当按照国家标准设置放射性标识和中文警示说明。", "放射性物质 射线装置", "放射性标识 中文警示说明", "首句要求按国家标准设置的标识和说明"],
    ["行政主体与所列义务或权限的对应范围", "林业植物及其产品的加工经营单位或者个人，应当将产品来源、产地检疫或者调运检疫等相关信息资料，向当地县级林检机构备案。", "单位 个人", "产品来源 产地检疫 调运检疫", "限林业植物及其产品的加工经营者向当地县级林检机构备案的资料类别"],
    ["行政主体与所列义务或权限的对应范围", "专职人民武装干部应当从符合任职条件的军队转业军官、人民武装学校毕业学员、退伍军人、民兵干部中选配。", "专职人民武装干部", "军队转业军官 人民武装学校毕业学员 退伍军人 民兵干部", "限符合任职条件的人员，年龄规定另计"],
    ["行政主体与所列义务或权限的对应范围", "民兵、预备役人员的政治教育，以国防教育为重点，进行民兵性质任务、优良传统、爱国主义、革命英雄主义、形势战备和法制教育，增强国防观念，自觉履行兵役义务。", "民兵 预备役人员", "国防教育", "核对两类人员政治教育的法定重点"],
    # 条文补录44801 起
    ["地方管理事项的主体与适用清单", "禁止屠宰、经营、运输、遗弃下列动物和生产、经营、加工、贮藏、运输、丢弃下列动物产品:（一）封锁疫区内与所发生动物疫病有关的;（二）疫区内易感染的;（三）依法应当检疫而未经检疫或者检疫不合格的;（四）染疫或者疑似染疫的;（五）病死或者死因不明的。", "屠宰 经营 运输 遗弃", "染疫或者疑似染疫 病死或者死因不明", "只核对所列动物的禁止行为与第四第五项情形，不扩展到动物产品"],
    ["地方管理事项的主体与适用清单", "基层人民武装部和民兵营、连可因地制宜地组织民兵、预备役人员开展以劳养武活动，其收入主要用于民兵、预备役工作。", "民兵 预备役人员", "以劳养武活动", "限基层人民武装部等条列组织可以因地制宜组织参加的人员范围"],
    ["地方管理事项的主体与适用清单", "驻本省行政区域的中国人民解放军、武装警察部队和国防科技工业系统的质量检验机构从事军品研制、开发、生产的质量检验，不适用本条例。", "中国人民解放军 武装警察部队 国防科技工业系统", "不适用本条例", "仅指上述系统驻本省行政区域的质量检验机构开展本条军品质量检验时的排除"],
    ["地方管理事项的主体与适用清单", "禁止转让、伪造或者变造检疫证明、检疫标志或者畜禽标识。", "转让 伪造 变造", "检疫证明 检疫标志 畜禽标识", "仅译第一句禁止行为和对象"],
    ["地方管理事项的主体与适用清单", "林业有害生物除治应当推广新技术、新药剂、新器械，提倡使用生物、仿生物等无公害制剂，保证人畜安全，保护有益生物，防止污染环境。", "林业有害生物除治", "保证人畜安全 保护有益生物 防止污染环境", "仅核对所列三项环境与安全目标"],
    ["地方管理事项的主体与适用清单", "民兵、预备役人员参加军事演习、军事训练和执行任务期间，专职人民武装干部工作期间，应当按照规定着装，佩戴国家统一的符号、标志。", "军事演习 军事训练 执行任务", "按照规定着装 佩戴国家统一的符号", "仅译民兵、预备役人员在所列期间的着装和佩戴规定"],
    ["地方管理事项的主体与适用清单", "销售动物以及动物产品实行检疫证明明示制度。经营者应当将销售的动物以及动物产品检疫证明明示，接受社会监督。", "动物 动物产品", "检疫证明明示 接受社会监督", "只核对销售时经营者承担的证明公示和接受监督义务"],
    ["地方管理事项的主体与适用清单", "动物防疫监督机构、农（牧）场和畜产品生产加工单位应当配合疾病预防控制机构开展布鲁氏菌病的监测工作。", "动物防疫监督机构 农（牧）场 畜产品生产加工单位", "疾病预防控制机构", "只译应当配合布鲁氏菌病监测工作的责任单位及协作对象"],
    ["地方管理事项的主体与适用清单", "民兵、预备役人员的军事训练，由县（市、区）人民武装部、预备役部队组织实施。", "民兵 预备役人员", "组织实施", "限县级人民武装部和预备役部队依本条组织实施军事训练所涉人员，职责分工另计"],
    ["地方管理事项的主体与适用清单", "基层人民武装部和民兵组织可以因地制宜地组织民兵、预备役人员开展以劳养武活动，其收入应用于民兵、预备役工作。", "基层人民武装部 民兵组织", "以劳养武活动", "限因地制宜组织民兵和预备役人员开展的活动，不推定义务"],
    ["地方管理事项的主体与适用清单", "禁止在高速公路行车道、桥梁、匝道和隧道内停放、检修车辆，因车辆发生故障需要停车排除故障的，或者发生交通事故的，驾驶人应当迅速开启危险报警闪光灯，将车辆移入紧急停车带，设置警示标志；", "高速公路行车道 桥梁 匝道 隧道", "停放 检修", "仅译高速公路上述部位的一般车辆禁令，先排除故障停车、事故等另有处置要求的情形"],
    ["地方管理事项的主体与适用清单", "各级疾病预防控制机构承担鼠疫疫情监测、检测、流行病学调查、预测、疫情报告以及其他预防、控制工作。", "各级疾病预防控制机构", "流行病学调查 预测 疫情报告", "仅列防控机构对本条疫情应承担的公共管理事项"],
    ["地方管理事项的主体与适用清单", "本条例所称人民武装是指民兵组织和预备役部队。", "人民武装", "民兵组织 预备役部队", "本条例术语定义明列的两类组织"],
    ["地方管理事项的主体与适用清单", "人民武装工作应当适应高技术条件下局部战争和社会主义现代化建设的需要，坚持平战结合、劳武结合和加强质量建设的原则。", "人民武装工作", "平战结合 劳武结合 加强质量建设", "只译工作原则"],
    ["地方管理事项的主体与适用清单", "开办动物饲养场和隔离场所、动物屠宰加工场所以及动物和动物产品无害化处理场所，应当符合动物防疫法规定的动物防疫条件，取得动物防疫条件合格证。", "动物饲养场 隔离场所 动物屠宰加工场所 动物和动物产品无害化处理场所", "符合动物防疫法规定的动物防疫条件 取得动物防疫条件合格证", "限开办所列场所，两类资格条件均须具备"],
    ["地方管理事项的主体与适用清单", "自治区对猪、牛、羊等动物实行定点屠宰、集中检疫制度。", "猪 牛 羊", "定点屠宰 集中检疫", "自治区明列实行两项制度的动物种类"],
    ["地方管理事项的主体与适用清单", "各级各类实验室及其设立单位应当对实验室产生的废药剂、废试剂、实验动物尸体以及其他实验室废物进行分类登记、分类暂存；", "各级各类实验室 设立单位", "分类登记 分类暂存", "仅译实验室及其设立单位对实验室废物的管理职责"],
    ["地方管理事项的主体与适用清单", "建立结核病疫情登记制度。市、县（市辖区）结核病防治机构为本地区中心登记单位。", "市 县（市辖区）", "结核病防治机构", "仅核对本地区中心登记单位的层级和机构"],
    ["地方管理事项的主体与适用清单", "自治区发展和改革、经济和信息化、商务、国土资源、环境保护、工商行政、质监、地税、国税、海关、检验检疫、边防、金融监管、公安、道路运输、路政海事、消防等主管部门可以在开发区设立机构或派驻监管人员，办理业务，实施监督管理。", "发展和改革 经济和信息化 商务 国土资源 环境保护 工商行政 质监 地税 国税 海关 检验检疫 边防 金融监管 公安 道路运输 路政海事 消防", "设立机构 派驻监管人员", "仅核对自治区相关主管部门在开发区办理业务和实施监管的两种可选方式"],
    ["地方管理事项的主体与适用清单", "自治区人民政府、新疆军区领导全区人民防空工作。", "自治区人民政府 新疆军区", "领导全区人民防空工作", "仅译首句的共同领导主体，未列具体工作内容"],
    ["地方管理事项的主体与适用清单", "本条例规定的货值金额按照同类检疫合格以及肉品品质检验合格的畜禽、畜禽产品的市场价格计算。", "畜禽 畜禽产品", "市场价格", "限同类且检疫以及肉品品质检验合格的取价对象"],
    ["地方管理事项的主体与适用清单", "自治区加强国家实验室（基地）、全国重点实验室、新疆实验室、高水平科学技术研究开发机构和研究型大学、科技领军企业等战略科技力量建设，提升核心竞争力和支持保障能力。", "国家实验室（基地） 全国重点实验室 新疆实验室 高水平科学技术研究开发机构 研究型大学 科技领军企业", "核心竞争力 支持保障能力", "自治区加强战略科技力量建设的对象和两项提升目标"],
    ["地方管理事项的主体与适用清单", "艾滋病病毒感染者和艾滋病病人原则上在其住所地接受随访、治疗与救助。", "艾滋病病毒感染者 艾滋病病人", "随访 治疗 救助", "仅核对原则上在住所地接受各项服务的对象，不排除例外"],
    # 条文补录45001 起
    ["地方民生与行业管理的明确范围及对应职责", "人民防空通信、警报等设施，平时应当为抢险救灾及应对突发事件服务。", "平时", "抢险救灾 应对突发事件", "仅译民防设施平时服务用途"],
    ["地方民生与行业管理的明确范围及对应职责", "在海塘保护范围内，禁止从事影响海塘安全的爆破、打井、采石、取土、挖砂、挖塘、开矿等活动。", "海塘保护范围", "打井 采石 取土 挖砂 挖塘 开矿", "只核对在该范围内影响海塘安全的列举活动所受禁令"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品、烟草制品、电子烟油等物品中添加罂粟、大麻等毒品原植物、种子及其非法制品；", "食品 烟草制品 电子烟油", "毒品原植物 种子 非法制品", "第一项禁止添加的对象限条文所列原植物及其种子和非法制品"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在配套工程保护范围内实施影响工程运行、危害工程安全和供水安全的爆破、打井、采矿、取土、采石、采砂、钻探、挖塘、挖沟等行为。", "配套工程保护范围", "打井 采矿 取土 采石 采砂 钻探 挖塘 挖沟", "限影响工程运行、危害工程安全和供水安全的相应行为，危害事实外部认定"],
    ["地方民生与行业管理的明确范围及对应职责", "人民防空通信、警报设备设施，平时应为抢险救灾、突发事件服务。", "平时", "抢险救灾 突发事件", "仅核对平时民事公益服务范围"],
    ["地方民生与行业管理的明确范围及对应职责", "军事设施、抢险救灾及其他临时性建筑和农民自建两层以下住宅的勘察、设计活动，不适用本条例。", "抢险救灾及其他临时性建筑 农民自建两层以下住宅", "勘察 设计", "仅核对本条例排除的两类建筑的勘察设计活动"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品和食品添加剂中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物及其种子、幼苗或者其他含有毒品成分的物质。", "食品 食品添加剂", "毒品原植物 种子 幼苗", "仅译首句禁止添加的原植物及其种子和幼苗"],
    ["地方民生与行业管理的明确范围及对应职责", "在工程保护范围内从事下列活动，不得危害工程安全运行：（一）在输水隧洞保护范围内，爆破、钻探、采矿（石、砂）、挖塘；", "输水隧洞保护范围", "钻探 采矿（石、砂） 挖塘", "限第一项，不得危害工程安全运行，不推定行为本身当然违法"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品中添加罂粟壳（籽、苗）等毒品原植物及其非法制品。", "食品", "毒品原植物 非法制品", "仅指本条所列原植物及其非法制品，不得添加到食品"],
    ["地方民生与行业管理的明确范围及对应职责", "各种易燃、易爆、剧毒、强腐蚀和放射性等危险物品的试验、生产、使用、运输和贮存，应当有安全防护和紧急处置措施。", "试验 生产 使用 运输 贮存", "安全防护 紧急处置", "限原文危险物品相关活动应具备的两类措施"],
    ["地方民生与行业管理的明确范围及对应职责", "人民防空通信、警报设备设施、疏散地、掩蔽场所平时应当为抢险救灾等应急管理服务。", "平时", "抢险救灾 应急管理", "限条文所列设施和场所的平时公益服务"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物及其制品。", "食品", "毒品原植物 制品", "只核对禁止添加条列原植物及其制品的范围"],
    ["地方民生与行业管理的明确范围及对应职责", "来自疫情发生港口的船舶，需要处理的垃圾、生活污水、压舱水、洗舱水，应当经出入境检验检疫部门卫生处理后，方可委托接收单位接收。", "垃圾 生活污水 压舱水 洗舱水", "出入境检验检疫部门", "仅限来自疫情发生港口的船舶需要处理的事项，对应委托接收前的卫生处理部门"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品中添加罂粟壳、罂粟籽、罂粟苗等毒品原植物及其非法制品。", "食品", "毒品原植物 非法制品", "不得添加条列原植物及其非法制品，其他物品另计"],
    ["地方民生与行业管理的明确范围及对应职责", "驻赣武装警察森林部队执行森林火灾扑救任务，由省人民政府森林防火指挥机构统一调动，并接受火灾发生地森林防火指挥机构的统一指挥。", "驻赣武装警察森林部队", "省人民政府森林防火指挥机构 火灾发生地森林防火指挥机构", "仅译森林火灾扑救职责，前者统一调动，后者统一指挥"],
    ["地方民生与行业管理的明确范围及对应职责", "煤矿、非煤矿山、建筑施工、危险化学品、海上交通、渔业生产等高危行业应当建立灾害性天气预警信号接收与应急处置责任制度，畅通灾害性天气预警信号接收渠道，做好气象灾害防御工作。", "煤矿 非煤矿山 建筑施工 危险化学品 海上交通 渔业生产", "建立灾害性天气预警信号接收与应急处置责任制度 畅通灾害性天气预警信号接收渠道", "仅列气象灾害防御的行业行政责任"],
    ["地方民生与行业管理的明确范围及对应职责", "在胶东调水工程保护范围内，不得从事下列行为：（一）建造或者设立生产、加工、储存、销售具有放射性或者易燃、易爆、剧毒等危险物品的场所、仓库；", "胶东调水工程保护范围", "场所 仓库", "第一项仅限建造或设立用于生产、加工、储存、销售所列危险物品的场所或仓库时适用禁止规定"],
    ["地方民生与行业管理的明确范围及对应职责", "对受威胁区，动物防疫监督机构应当密切监视疫病或者疫情的动态，并可以采取必要的限制、隔离等预防性措施，防止动物疫病的传入和扩散。", "动物防疫监督机构", "传入 扩散", "限本条受威胁区，核对法定防范动物疫病的两项目的"],
    ["地方民生与行业管理的明确范围及对应职责", "动物防疫监督机构依法对动物防疫工作进行监督。", "动物防疫监督机构", "动物防疫工作", "只列首句依法监督的职责机关和对象"],
    ["地方民生与行业管理的明确范围及对应职责", "殡仪服务单位接到接运遗体的通知后，应及时接运遗体，并对遗体进行必要的技术处理，确保卫生，防止污染环境。", "殡仪服务单位", "及时接运遗体 确保卫生 防止污染环境", "限收到接运通知后的法定服务和卫生责任"],
    ["地方民生与行业管理的明确范围及对应职责", "支持科研院所、高等院校重点开展育种的基础性、前沿性和应用技术研究以及生物育种技术研究，支持常规作物、主要造林树种育种和无性繁殖材料选育等公益性研究。", "科研院所 高等院校", "基础性 前沿性 应用技术研究", "仅列重点支持参与育种研究的单位及研究类别"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止吸食、注射毒品后驾驶机动车。", "吸食 注射", "驾驶机动车", "仅核对首句所列毒品使用后的机动车驾驶禁令"],
    ["地方民生与行业管理的明确范围及对应职责", "向未成年人提供毒品，教唆、胁迫、诱骗未成年人吸食、注射毒品，或者为未成年人吸食、注射毒品提供便利条件的，依法从严惩处。", "教唆 胁迫 诱骗", "依法从严惩处", "限针对未成年人吸食注射毒品的所列行为，处罚种类与幅度不作推断"],
    ["地方民生与行业管理的明确范围及对应职责", "海上搜寻救助，是指船舶、设施在海上（含内河水域）发生火灾、爆炸、碰撞、搁浅、沉没，油类物质或者危险化学品泄漏，以及民用航空器海上遇险造成或者可能造成人员伤亡、水域污染的突发事件，海上搜寻救助机构组织、协调、指挥有关单位和人员，确定遇险船舶、设施、民用航空器和遇险人员位置，援救遇险人员和防治水域污染的行动。", "海上搜寻救助机构", "组织 协调 指挥", "只列法定海上搜寻救助情形中机构对有关人员和单位的职责"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止吸食、注射毒品；禁止强迫、引诱、教唆、欺骗和容留他人吸食、注射毒品；", "强迫 引诱 教唆 欺骗 容留", "吸食 注射", "限第二项以所列方式涉及他人使用毒品的禁令"],
    ["地方民生与行业管理的明确范围及对应职责", "钟乳石采集人必须按照批准的采集方案采集，禁止使用破坏性的爆破、击打等方式采集钟乳石。", "钟乳石采集人", "批准的采集方案", "限采集人须按获批方案采集的约束"],
    ["地方民生与行业管理的明确范围及对应职责", "海上搜救的对象是：（一）发生火灾、爆炸、碰撞、搁浅、触礁、倾覆、操纵能力受损、大风遇险等海难事故的船舶、设施上的遇险人员；（二）海上失事或者迫降的航空器上的遇险人员；（三）海上紧急伤病人员；（四）其他海上遇险人员。", "海上搜救", "海上紧急伤病人员 其他海上遇险人员", "只核对第三、四项所列救助对象"],
    ["地方民生与行业管理的明确范围及对应职责", "在防洪工程设施保护范围内，禁止爆破、打井、采石、取土、开渠、挖窖、挖塘、葬坟、开采地下资源等危害防洪工程设施安全的活动。", "防洪工程设施保护范围", "打井 采石 取土 开渠 挖窖 挖塘 葬坟 开采地下资源", "限危害防洪工程设施安全的相应活动"],
    ["地方民生与行业管理的明确范围及对应职责", "高低温作业、粉尘及有毒有害气体作业、放射性作业等可能造成职业危害的场所应当采用有效的职业病防治技术、工艺、原材料，并为从业人员配备符合规定的个人防护用品。", "高低温作业 粉尘及有毒有害气体作业 放射性作业", "个人防护用品", "限可能造成职业危害的场所对从业人员配备符合规定防护用品的义务"],
    ["地方民生与行业管理的明确范围及对应职责", "住宅、厂房等房屋的出租人、管理人、物业服务企业发现承租人或者出租房屋内有涉嫌毒品违法犯罪活动的，应当及时向公安机关报告。", "出租人 管理人 物业服务企业", "向公安机关报告", "首句限发现承租人或者出租房屋内有涉嫌毒品违法犯罪活动时应及时报告"],
    ["地方民生与行业管理的明确范围及对应职责", "在地质灾害危险区内禁止爆破、削坡、进行工程建设以及从事其他可能引发地质灾害的活动。", "地质灾害危险区", "削坡 进行工程建设", "只译在划定危险区内的所列禁令"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品、饮料中掺入罂粟壳、罂粟籽、罂粟苗等毒品原植物。", "食品 饮料", "毒品原植物", "只译所列物品中禁止掺入条列毒品原植物"],
    ["地方民生与行业管理的明确范围及对应职责", "本条例具体应用的问题由省军事设施保护委员会负责解释。", "本条例具体应用的问题", "省军事设施保护委员会", "仅核对法定解释机关"],
    ["地方民生与行业管理的明确范围及对应职责", "地方气象事业建设的主要任务是：（一）为地方经济建设和防灾减灾服务的大气探测、气象通信、信息、气象灾害的监测和预警系统及其基础设施建设；（二）与农业综合开发有关的气候资源开发利用、生态环境保护等应用气候工作；", "地方气象事业建设", "气候资源开发利用 生态环境保护", "仅译第二项与农业综合开发有关的应用气候工作"],
    ["地方民生与行业管理的明确范围及对应职责", "县级以上植物保护、动物防疫机构应当针对现代农业园区特点做好动植物疫病疫情监测、预警和防控工作，推行统防统治，减少危险性动植物疫病危害。", "植物保护 动物防疫", "监测 预警 防控", "限县级以上机构按职责就现代农业园区动植物疫病疫情开展的公共管理工作"],
    ["地方民生与行业管理的明确范围及对应职责", "炳灵寺石窟重点保护区内禁止下列活动：（一）开山爆破、钻探、挖掘等作业；（二）采砂、采石、取土以及其他可能改变地形地貌的活动；", "炳灵寺石窟重点保护区", "采砂 采石 取土", "只译第二项关于改变地形地貌活动的禁令"],
    ["地方民生与行业管理的明确范围及对应职责", "经营动物、动物产品的集贸市场应当具备国家规定的防疫条件。", "动物 动物产品", "国家规定的防疫条件", "仅列经营相应对象的集贸市场应满足的法定条件"],
    ["地方民生与行业管理的明确范围及对应职责", "在水利工程设施保护范围内，禁止从事影响水利工程运行和危害水利工程安全的爆破、打井、采砂、采石、取土、淘金、建坟、建房、建窑等活动。", "水利工程设施保护范围", "打井 采砂 采石 取土 淘金 建坟 建房 建窑", "限影响水利工程运行和危害工程安全的所列活动"],
    ["地方民生与行业管理的明确范围及对应职责", "在堤防安全保护区内，禁止进行打井、钻探、爆破、挖筑鱼塘、采石、取土等危害堤防安全的活动。", "堤防安全保护区", "打井 钻探 挖筑鱼塘 采石 取土", "限危害堤防安全的所列活动"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品中添加罂粟、大麻等毒品原植物的根、茎、叶、壳、籽、幼苗及其制品。", "食品", "根 茎 叶 壳 籽 幼苗 制品", "仅指本条所列毒品原植物的上述部分及制品，禁止在食品中添加"],
    ["地方民生与行业管理的明确范围及对应职责", "本省应当推动建立与其他省、自治区、直辖市动物防疫工作的协同机制，在动物疫病风险评估、疫情分析预警、动物检疫管理、监督执法等方面开展协作，推进信息互通、资源共享、检测结果互认、联合溯源等动物防疫联防联控工作。", "其他省 自治区 直辖市", "动物疫病风险评估 疫情分析预警 动物检疫管理 监督执法", "限本省与其他省级地区开展协同工作的领域"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物、种子、幼苗及其制品。", "食品", "毒品原植物 种子 幼苗 制品", "限在食品中禁止添加本条原植物及其种子幼苗和制品"],
    ["地方民生与行业管理的明确范围及对应职责", "对受疫情威胁的地区，动物疫病预防控制机构应当监测疫情动态，并采取必要的限制、隔离、消毒等预防性措施，防止动物疫病的传入和扩散。", "动物疫病预防控制机构", "传入 扩散", "仅指受疫情威胁地区法定防范动物疫病的两项目标"],
    ["地方民生与行业管理的明确范围及对应职责", "禁止在食品、食品添加剂、烟草制品、电子烟油等物品中添加罂粟、古柯植物、大麻植物等毒品原植物、种子及其非法制品；", "食品 食品添加剂 烟草制品 电子烟油", "毒品原植物 种子 非法制品", "限所列原植物及其种子和非法制品不得添加至上述物品"],
    # 条文补录45101 起
    ["地方条文的公共服务对象和行政事项", "禁止在食品、烟草制品、电子烟油等物品中添加罂粟、大麻等毒品原植物、种子、幼苗或者相关非法制品，禁止非法添加国家规定管制的麻醉药品、精神药品或者易制毒化学品。", "食品 烟草制品 电子烟油", "毒品原植物 种子 幼苗", "仅列对应商品禁止添加条文所指原植物、种子或幼苗的要求"],
    ["地方条文的公共服务对象和行政事项", "在科研项目的申报、验收，科研成果的鉴定、评奖，学位论文答辩，发表学术论文，实验教学，检定、检验中涉及实验动物的和以实验动物为生产原料或者载体生产产品的活动，应当符合下列规定：（一）使用合格实验动物；", "科研项目的申报 验收 学位论文答辩 发表学术论文", "使用合格实验动物", "仅译上述活动涉及实验动物时第一项规定的合规要求，合格与否由外部认定"],
    ["地方条文的公共服务对象和行政事项", "因物种保护、科学研究网捕、电子诱捕野生动物需办理特许猎捕证、狩猎证的，以及因科学研究、种群调控、疫源疫病监测或者其他特殊情况，确需在自然保护地、禁猎（渔）区、禁猎（渔）期猎捕国家重点保护野生动物、省重点保护野生动物和三有保护野生动物，应当在办理特许猎捕证、狩猎证时，向办理部门一并报告。", "特许猎捕证 狩猎证", "向办理部门一并报告", "限本条明列特殊情形下办理有关证件时的附随报告义务，不判定能否获准"],
    ["地方条文的公共服务对象和行政事项", "产生放射性废物和废放射源的工业、农业、医疗、科研、教学以及应用放射性同位素和辐射技术的单位，应当加强对放射性废物和废放射源的管理，并到省环保部门办理登记手续，按照省环保部门的要求，对放射性废物和废放射源进行收集、包装和送贮存或者处理前的暂存。", "工业 农业 医疗 科研 教学", "省环保部门", "仅译产生所列放射性废物和废放射源的相应单位办理登记的受理部门"],
    ["地方条文的公共服务对象和行政事项", "军事设施保护实行分类保护、确保重点的方针，遵循军地共管、协调发展的原则。", "军事设施保护", "军地共管 协调发展", "只译该项工作的共同管理与发展原则"],
    ["地方条文的公共服务对象和行政事项", "军事禁区、军事管理区的确定及其范围的划定，以及军事禁区外围安全控制范围的划定，适用《中华人民共和国军事设施保护法》《中华人民共和国军事设施保护法实施办法》和国家其他有关规定。", "军事禁区 军事管理区", "《中华人民共和国军事设施保护法》 《中华人民共和国军事设施保护法实施办法》", "仅列区域确定与范围划定适用的两部依据文件"],
    ["地方条文的公共服务对象和行政事项", "人民防空通信、警报设施平时应当为抢险救灾服务。", "平时", "抢险救灾", "民防通信警报设施在非战时的公益用途"],
    ["地方条文的公共服务对象和行政事项", "公安、发展改革、交通运输、农业、商务、卫生和计划生育、环境保护、工商行政管理、质量技术监督、食品药品监督管理、安全生产监督管理、海关等部门应当在职责范围内，加强对麻醉药品、精神药品、易制毒化学品及其生产经营者的监督管理，建立信息共享、动态管理、流向追溯、责任倒查等制度，提高管理效能。", "公安 发展改革 交通运输 农业 商务 卫生和计划生育 环境保护 工商行政管理 质量技术监督 食品药品监督管理 安全生产监督管理 海关", "信息共享 动态管理 流向追溯 责任倒查", "限各主管部门在本条职责范围内应当建立的管理制度"],
    ["地方条文的公共服务对象和行政事项", "军事设施的保护工作应与经济建设和对外开放统筹兼顾。", "军事设施的保护工作", "经济建设 对外开放", "只列条文要求统筹兼顾的两个方面"],
    ["地方条文的公共服务对象和行政事项", "省和有军事设施的地、市、州、县（含县级市、省辖市的区，下同），成立军事设施保护工作领导小组。", "地 市 州 县（含县级市、省辖市的区，下同）", "成立军事设施保护工作领导小组", "只译有军事设施的地市州县应设立的工作机构，县按条文明示范围理解"],
    ["地方条文的公共服务对象和行政事项", "动用民兵、预备役部队的，应当按规定的程序和权限报批，由当地军事机关或者基层人民武装部、预备役部（分）队组织实施。", "民兵 预备役部队", "按规定的程序和权限报批", "仅列明事前报批的行政要求"],
    ["地方条文的公共服务对象和行政事项", "现役军人、军内在编职工破坏军事设施的，依法给予军纪处分。", "现役军人 军内在编职工", "依法给予军纪处分", "限本条所列人员破坏军事设施时的纪律责任，未推定具体处分方式"],
    ["地方条文的公共服务对象和行政事项", "涉密计算机信息系统应当依据国家信息安全等级保护的要求，按照国家有关涉密计算机信息系统分级保护的管理规定和技术标准，结合计算机信息系统实际情况进行保护。", "涉密计算机信息系统", "管理规定 技术标准", "仅列依据国家信息安全等级保护要求开展分级保护需遵循的文件类别"],
    ["地方条文的公共服务对象和行政事项", "依照《中华人民共和国军事设施保护法》和国务院、中央军事委员会的有关规定，海域军事禁区、军事管理区范围的划定和调整，应当在确保军事设施安全保密和使用效能的前提下，兼顾经济建设、自然环境保护和当地群众的生产、生活。", "划定 调整", "经济建设 自然环境保护", "限海域所列范围，符合本条安全保密和使用效能前提下应兼顾的两项民事利益"],
    ["地方条文的公共服务对象和行政事项", "军事禁区、军事管理区的划定、撤销或者变更，依照《中华人民共和国军事设施保护法》和国家有关规定办理。", "军事禁区 军事管理区", "划定 撤销 变更", "仅列依照所引法律和国家有关规定办理的行政事项"],
    ["地方条文的公共服务对象和行政事项", "试验、示范、推广的种子、苗木和其他繁殖材料，必须事先经当地植物检疫机构检疫，查明确实不带植物检疫对象的，发给植物检疫证书后，方可进行试验、示范和推广。", "试验 示范 推广", "植物检疫证书", "仅核对种子苗木等繁殖材料开展活动的事前证书要求，其他条件另计"],
    ["地方条文的公共服务对象和行政事项", "为确保军事设施的安全保密和使用效能，保障军事活动正常进行，巩固国防，维护国家安全，根据《中华人民共和国军事设施保护法》，结合云南省实际，制定本条例。", "《中华人民共和国军事设施保护法》", "巩固国防 维护国家安全", "仅译地方条例明列的制定依据和目的"],
    ["地方条文的公共服务对象和行政事项", "军事设施的保护工作应当在确保军事设施安全保密和使用效能的前提下，兼顾经济建设和当地群众的生产、生活。", "军事设施的保护工作", "经济建设 当地群众的生产", "只列具备原文所述前提时兼顾的部分事项"],
    ["地方条文的公共服务对象和行政事项", "民兵、预备役部队战备执勤、抢险救灾和维护社会治安，由县（市、区）人民武装部、预备役部队根据上级赋予的任务，制订计划并组织实施。", "抢险救灾", "制订计划 组织实施", "仅译相关机构根据上级赋予的抢险救灾任务承担的组织责任"],
    ["地方条文的公共服务对象和行政事项", "民兵组织、预备役部队每年整顿一次，内容主要包括宣传教育、出入转队、调配干部、清点装备、健全制度、集结点验、条令训练、工作总结等。", "民兵组织 预备役部队", "宣传教育 健全制度 工作总结", "仅译每年一次整顿所列管理性事项"],
    ["地方条文的公共服务对象和行政事项", "民兵、预备役部队应当随时执行上级下达的战备执勤、抢险救灾和应付突发事件的任务。", "民兵 预备役部队", "抢险救灾 应付突发事件", "仅译上级下达的救灾和应急服务责任"],
    # 条文补录45401 起
    ["地方立法依据及事项（链接取显示文字）", "根据《中华人民共和国道路交通安全法》、《中华人民共和国道路交通安全法实施条例》，结合本省实际，制定本办法。", "《中华人民共和国道路交通安全法》 《中华人民共和国道路交通安全法实施条例》", "制定本办法", "本省办法的两项制定依据，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "促进清洁生产应当与发展循环经济、调整经济结构、促进企业技术进步和加强环境保护相结合。", "促进清洁生产", "发展循环经济 调整经济结构 促进企业技术进步 加强环境保护", "四项结合要求，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本规则。", "宪法 《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》 《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》 《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》", "制定本规则", "省级议事规则列出的制定依据，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》（以下简称选举法）和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》（以下简称地方组织法），结合本省实际，制定本实施细则。", "《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》 《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》", "制定本实施细则", "本省实施细则列出的制定依据，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "根据《中华人民共和国渔业法》，结合四川实际，制定本办法。", "《中华人民共和国渔业法》 四川实际", "制定本办法", "区分地方办法的上位依据和四川实际情况，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "对产品质量违法行为，依据《产品质量法》、《云南省查处生产销售伪劣商品行为条例》和本条例的规定处罚；", "产品质量违法行为", "《产品质量法》 《云南省查处生产销售伪劣商品行为条例》 本条例", "只核对本条列明的处罚依据，不允许由多项依据推出重复处罚，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "为了实施《中华人民共和国招标投标法》，结合本省实际，制定本办法。", "《中华人民共和国招标投标法》 本省实际", "制定本办法", "列明地方办法的实施对象和本省情况，档案链接仅取显示文字"],
    ["地方立法依据及事项（链接取显示文字）", "自治区坚持绿色低碳循环发展,加快供给侧结构性改革和新旧动能转换，优化生产要素配置，加大科技创新投入力度，推动制造业高质量发展和资源型产业转型，推进产业向高端化、绿色化、智能化、融合化方向发展，构建特色优势现代产业体系。", "自治区", "优化生产要素配置 加大科技创新投入力度 推动制造业高质量发展和资源型产业转型", "只列自治区绿色低碳循环发展中的三个工作要求，档案链接仅取显示文字"],
    # 条文补录45601 起
    ["公共服务及行政工作列举的职责", "石油勘探开发应当防止放射性物质对环境的污染。", "石油勘探开发", "放射性物质 环境", "前者为应防止的污染来源，后者为保护对象，仅译首句防污责任"],
    ["公共服务及行政工作列举的职责", "人民防空是国防的组成部分，是全民性的防护工作和利国利民的公益事业。", "人民防空", "国防的组成部分 全民性的防护工作 利国利民的公益事业", "仅对应首句对工作性质的规定"],
    ["公共服务及行政工作列举的职责", "铁路运输企业和托运人应当按照操作规程包装、装卸、运输危险货物，防止危险货物泄漏、爆燃。", "铁路运输企业 托运人", "包装 装卸 运输", "核对危险货物相关活动须依照操作规程的主体和事项，不涉及实际作业"],
    ["公共服务及行政工作列举的职责", "反恐怖主义工作应当依法进行，尊重和保障人权，维护公民和组织的合法权益。", "公民 组织", "合法权益", "只核对反恐怖主义工作应依法维护合法权益的对象"],
    ["公共服务及行政工作列举的职责", "反恐怖主义工作领导机构履行下列反恐怖主义工作职责：（一）制定反恐怖主义工作规划、年度计划，研究、协调重大问题，定期向同级党委、政府报告反恐怖主义工作情况；", "反恐怖主义工作领导机构", "制定反恐怖主义工作规划 年度计划 协调重大问题", "仅译第一项制定规划及年度计划、协调重大问题的行政职责"],
    ["公共服务及行政工作列举的职责", "地方气象事业项目主要包括：（一）为当地经济建设和防灾减灾服务的大气探测、气候监测、气象通信、气象卫星遥感、气象灾害预警、森林火险等级预测预报、天气预报制作与发布等项目；", "当地经济建设 防灾减灾", "大气探测 气候监测 气象通信 气象卫星遥感 气象灾害预警 森林火险等级预测预报 天气预报制作与发布", "仅译地方气象事业第一项，列出服务目的与项目"],
    ["公共服务及行政工作列举的职责", "勤务警务辅助人员可以协助从事下列工作：（一）预防、制止违法犯罪活动；", "勤务警务辅助人员", "预防 制止", "第一项针对违法犯罪活动的协助权限，未授予独立执法权限"],
    ["公共服务及行政工作列举的职责", "国家综合性消防救援队、专职消防队除完成火灾扑救任务外，应当参加以抢救人员生命为主的危险化学品泄漏、道路交通事故、地震及其次生灾害、建筑坍塌、生产安全事故、空难、爆炸及恐怖事件等重大灾害事故和群众遇险事件的应急救援工作，", "国家综合性消防救援队 专职消防队", "道路交通事故 地震及其次生灾害 建筑坍塌 生产安全事故 空难", "仅核对应当参加的以抢救人员生命为主的重大灾害事故救援，参与配合事项另计"],
    ["公共服务及行政工作列举的职责", "反恐怖主义工作领导机构履行下列反恐怖主义工作职责：（一）制定反恐怖主义工作规划、年度计划，定期向同级党委政府报告反恐怖主义工作情况；", "反恐怖主义工作领导机构", "制定反恐怖主义工作规划 年度计划 定期向同级党委政府报告反恐怖主义工作情况", "仅核对第一项规划和报告义务"],
    ["公共服务及行政工作列举的职责", "林业植物及其产品包括：乔木、灌木、竹类、花卉和其他林业植物，林木种苗、草种草皮和其他繁殖材料，木材、竹材、药材、干果、盆景和其他林产品。", "林业植物及其产品", "乔木 灌木 竹类 花卉 林木种苗 草种草皮 木材 竹材 药材 干果 盆景", "仅列定义中的明文实例，未排除其他繁殖材料和林产品"],
    ["公共服务及行政工作列举的职责", "禁止非法猎捕、贩运、加工、贮存、销售旱獭和其他自然疫源地染疫动物及其制品。", "旱獭", "非法猎捕 贩运 加工 贮存 销售", "限本条对旱獭所列非法行为的禁令，其他对象另计"],
    ["公共服务及行政工作列举的职责", "涉及国家秘密计算机信息系统（以下简称涉密系统）应当依据涉密信息系统分级保护的管理规定和技术标准，按照秘密、机密、绝密三个等级的不同要求，实施分级保护。", "秘密 机密 绝密", "分级保护", "仅译第一句档案列明的三个等级须按相应要求分级保护，技术条件另计"],
    ["公共服务及行政工作列举的职责", "反恐怖主义、反极端主义工作应当标本兼治、综合施策，依法打击、宽严相济，尊重习俗、保障人权。", "反恐怖主义 反极端主义", "标本兼治 综合施策 依法打击 宽严相济 尊重习俗 保障人权", "仅列两类工作应当遵循的六项原则"],
    ["公共服务及行政工作列举的职责", "上级反恐怖主义工作领导机构可以对下级反恐怖主义工作领导机构防范和应对处置工作进行调查、评估。", "上级反恐怖主义工作领导机构", "调查 评估", "仅列上级对下级相关工作的行政权限，非必行义务"],
    ["公共服务及行政工作列举的职责", "新疆自古以来就是祖国领土不可分割的一部分。维护国家统一、民族团结、社会稳定，反对民族分裂势力、宗教极端势力、暴力恐怖势力是公民的基本义务。", "公民", "维护国家统一 民族团结 社会稳定", "只译条文列举的三项维护义务"],
    # 条文补录46201 起
    ["行政职权、教育责任和公益事项的范围", "教育、人力资源和社会保障等部门应当指导和督促学校及其他教育机构将恐怖活动预防、应急知识纳入教育、教学、培训的内容，并根据需要将恐怖活动预防、应急知识编入中小学地方教材和职业培训教材。", "教育 人力资源和社会保障", "指导 督促", "仅译有关部门将预防和应急知识纳入教育教学培训时对学校及其他教育机构承担的指导督促职责，教材编入另计"],
    ["行政职权、教育责任和公益事项的范围", "辅警履行职责期间可以按照规定驾驶警用车辆等警用交通工具，可以依法操控警用机器人、无人机等警用智能设备。", "辅警履行职责期间", "按照规定驾驶警用车辆", "只核对依法履行职务时按规定可以驾驶警用交通工具的权限，不涉及智能设备"],
    ["行政职权、教育责任和公益事项的范围", "实验动物的保种、繁育应当采用国内、国际认可的品种、品系，并持有有效的合格证书。", "保种 繁育", "有效的合格证书", "仅译实验动物相关单位持有有效合格证书的要求，品种品系认定另计"],
    ["行政职权、教育责任和公益事项的范围", "人民防空是国防的重要组成部分，是利国利民的社会公益事业。", "人民防空", "国防的重要组成部分 利国利民的社会公益事业", "仅核对本条所列两种工作性质"],
    ["行政职权、教育责任和公益事项的范围", "对航空货物、航空邮件应当依法进行安全检查或者采取国家规定的其他安全措施。", "航空货物 航空邮件", "依法进行安全检查 采取国家规定的其他安全措施", "只列法定可选路径，二者择一，旅客义务另计"],
    ["行政职权、教育责任和公益事项的范围", "空运的货物、航空邮件应当依法进行安全检查或者对其采取国家规定的其他安全措施，旅客及其携带、托运的行李物品在登机前应当依法接受安全检查。", "空运的货物 航空邮件", "依法进行安全检查 国家规定的其他安全措施", "限首分句对货物或邮件二选一的法定要求，旅客及行李义务另计"],
    ["行政职权、教育责任和公益事项的范围", "本办法所称人民防空，是指国家根据国防需要，动员和组织群众采取防护措施，防范和减轻空袭危害的活动。人民防空是国防建设的重要组成部分，是国民经济和社会发展的重要方面，是现代城市建设的重要内容，是利国利民的公益性事业。", "人民防空", "国防建设的重要组成部分 国民经济和社会发展的重要方面 现代城市建设的重要内容 利国利民的公益性事业", "只译第二句对工作性质的四项规定"],
    # 条文补录46301 起
    ["管理制度、保护对象和法定职责的列举范围", "各级各类实验室及其设立单位应当建立实验室固体废物分类、登记等管理制度，", "各级各类实验室 设立单位", "分类 登记", "各级各类实验室及其设立单位应建立的固体废物管理制度，列出分类、登记，具体处置另计"],
    ["管理制度、保护对象和法定职责的列举范围", "本条例下列用语的含义是：（一）林业有害生物，是指对森林生态系统、林业植物及其产品造成危害或者威胁的动物、植物和病原微生物。", "森林生态系统 林业植物及其产品", "危害 威胁", "仅核对林业有害生物定义中危害或威胁的对象，相关动植物或病原微生物及具体影响由外部认定"],
    ["管理制度、保护对象和法定职责的列举范围", "本条例下列用语的含义是:（一）林业有害生物是指对森林生态系统、林业植物及其产品造成危害或者威胁的动物、植物和病原微生物。", "森林生态系统 林业植物及其产品", "危害 威胁", "仅译第一项中林业有害生物对所列对象造成危害或者威胁的两种关系，物种认定另计"],
    ["管理制度、保护对象和法定职责的列举范围", "本办法下列用语的含义：新生儿疾病筛查，是指运用实验室手段对新生儿进行检测，从中发现导致儿童体格发育和智力发育障碍的先天性、遗传性内分泌及代谢缺陷性疾病，以达到早期诊断、早期治疗的目的。", "新生儿疾病筛查", "早期诊断 早期治疗", "只核对本办法对新生儿疾病筛查明示的两个目的，不判断个人情况"],
    ["管理制度、保护对象和法定职责的列举范围", "鼓励和支持建立大数据安全实验室、大数据安全靶场、技术验证基地等，", "鼓励 支持", "大数据安全实验室 大数据安全靶场 技术验证基地", "只译鼓励支持建立的三类机构或场所，其他事项另计"],
    ["管理制度、保护对象和法定职责的列举范围", "进入布达拉宫文化遗产保护范围内的人员必须接受安全检查，", "进入布达拉宫文化遗产保护范围内的人员", "必须接受安全检查", "仅译进入文化遗产保护范围内人员的受检义务，携带物品限制另计"],
    ["管理制度、保护对象和法定职责的列举范围", "〔防止措施〕突发事件的威胁和危害得到控制或者消除后，履行统一领导职责或者组织处置突发事件的人民政府应当停止执行应急处置措施，", "履行统一领导职责 组织处置突发事件", "停止执行应急处置措施", "仅译突发事件威胁和危害受控或消除后相应人民政府应停止的措施，其他后续职责另计"],
    ["管理制度、保护对象和法定职责的列举范围", "禁止收购或者销售下列生鲜乳：（一）经检测不符合健康标准或者未经检疫合格的奶牛产的；", "收购 销售", "经检测不符合健康标准 未经检疫合格", "仅译第一项，奶牛被检测认定不符合健康标准或未经检疫合格时，禁止收购或销售该牛所产生鲜乳，初乳和其余情形另计"],
    # 条文补录 46401 起
    ["条文明列的对象与对应事项", "责任疫情报告人发现甲类和乙类传染病病人、病原携带者、疑似传染病病人及监测区内的丙类传染病病人时，必须按照《传染病防治法实施办法》第三十五条规定的时限向发病地卫生防疫机构报告疫情。", "责任疫情报告人", "第三十五条规定的时限 发病地卫生防疫机构", "仅核对第一句规定的报告时限来源和接收机关，适用病例分类由外部核实，另句例外另计"],
    ["条文明列的对象与对应事项", "（二）核事故应急，是指核事故应急预案制定、应急设施建设、应急物资储备、", "核事故应急", "核事故应急预案制定 应急设施建设 应急物资储备", "仅核对第二项明列的三项应急管理工作，不推断技术要求"],
    ["条文明列的对象与对应事项", "本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因", "毒品", "鸦片 海洛因 甲基苯丙胺 吗啡 大麻 可卡因", "限条文明示的六个名称，列举以外的法定目录、管制与用途另核"],
    ["条文明列的对象与对应事项", "本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺(冰毒)、吗啡、大麻、可卡因", "毒品", "鸦片 海洛因 甲基苯丙胺 吗啡 大麻 可卡因", "限条文明示的六个名称，列举以外的法定目录、管制与用途另核"],
    ["条文明列的对象与对应事项", "本条例所称毒品，是指国家法律规定的鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因", "毒品", "鸦片 海洛因 甲基苯丙胺 吗啡 大麻 可卡因", "限条文明示的六个名称，列举以外的法定目录、管制与用途另核"],
    ["条文明列的对象与对应事项", "（二）在人民防空工程机动车辆进出和正常使用的范围内设置障碍或者新建建筑物、构筑物；", "人民防空工程机动车辆进出和正常使用的范围内", "设置障碍 新建建筑物、构筑物", "本条第二项禁止在所列范围设置障碍或新建建筑物、构筑物，其他禁止行为另计"],
    ["条文明列的对象与对应事项", "指定的医疗机构应当为艾滋病病毒感染者和艾滋病病人提供艾滋病咨询、诊断和治疗服务。", "艾滋病病毒感染者 艾滋病病人", "咨询 诊断 治疗", "核对指定医疗机构须为所列人员提供的三类服务，不判断个人诊疗"],
    ["条文明列的对象与对应事项", "本条例所称职业暴露是指从事艾滋病防治、科研、教学、管理以及其他相关工作的人员，", "职业暴露", "防治 科研 教学 管理", "仅核对定义中明列的工作人员所从事的业务类别，不能据此认定发生了职业暴露"],
    ["条文明列的对象与对应事项", "本条例所称人民防空工程，是指包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等需要而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。", "人民防空工程", "地下防护建筑 地下室", "仅译独立修建和结合地面建筑修建的两类设施，须分别满足所列目的与使用限定，并非所有地下建筑均符合"],
    ["条文明列的对象与对应事项", "本条例所称人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。", "人民防空工程", "地下防护建筑 地下室", "仅译独立修建和结合地面建筑修建的两类设施，须分别满足所列目的与使用限定，并非所有地下建筑均符合"],
    ["条文明列的对象与对应事项", "从事动物病原微生物活动的实验室应当符合生物安全国家标准和要求，严格遵守实验室技术规范和操作规程，", "从事动物病原微生物活动的实验室", "生物安全国家标准和要求 实验室技术规范 操作规程", "仅核对适用的规范类别，技术内容和履行事实另核"],
    ["条文明列的对象与对应事项", "民兵是中国共产党领导下的不脱离生产的群众武装组织，是国家武装力量的组成部分，是中国人民解放军的助手和后备力量。", "民兵", "助手 后备力量", "仅核对本条对民兵与中国人民解放军关系的两项表述"],
    ["条文明列的对象与对应事项", "民兵是中国共产党领导的不脱离生产的群众武装组织，是中华人民共和国武装力量的组成部分，是中国人民解放军的助手和后备力量。", "民兵", "助手 后备力量", "仅核对本条对民兵与中国人民解放军关系的两项表述"],
    ["条文明列的对象与对应事项", "民兵是不脱离生产的群众武装组织，是中国人民解放军的助手和后备力量。", "民兵", "助手 后备力量", "仅核对本条对民兵与中国人民解放军关系的两项表述"],
    ["条文明列的对象与对应事项", "禁止违反规定开具麻醉药品、精神药品的处方或者使用证明。", "麻醉药品 精神药品", "处方 使用证明", "两类药品均不得违反规定开具所列两类文书，未违反开具规定的情形不在本句判断中"],
    ["条文明列的对象与对应事项", "建设人民防空工程应当坚持长远建设与应急建设相结合，战时防空与平时利用相结合，地上建设与地下开发相结合，国家投资与社会筹资相结合的原则。", "建设人民防空工程", "长远建设与应急建设相结合 地上建设与地下开发相结合 国家投资与社会筹资相结合", "仅译规划、空间和筹资三项结合原则"],
    ["条文明列的对象与对应事项", "城市人民政府和同级军事机关，负责组织制定本行政区域的防空袭方案及其实施计划，", "城市人民政府 同级军事机关", "防空袭方案 实施计划", "仅核对城市政府和同级机关组织制定的文件类型，适用行政区域须相同，修订职责另计"],
    ["条文明列的对象与对应事项", "公民在设有临时警戒线的机关或者单位附近举行集会、游行、示威时，其他人员不要围观，以免妨碍人民警察或者其他执勤人员执行公务。", "集会 游行 示威", "其他人员不要围观", "只译在条文所列机关或单位附近举行三类活动时的劝告，不将劝告扩展为处罚依据"],
    ["条文明列的对象与对应事项", "维护国家统一、民族团结和社会稳定。", "维护", "国家统一 民族团结 社会稳定", "本条末句列明的三个维护目标，不另设行动或处罚"],
    ["条文明列的对象与对应事项", "应对处置恐怖事件，反恐怖主义工作领导机构应当成立由有关部门参加的指挥机构，实行指挥长负责制。", "反恐怖主义工作领导机构", "成立由有关部门参加的指挥机构 实行指挥长负责制", "限应对处置恐怖事件时设立机构及负责制两项组织要求"],
    ["条文明列的对象与对应事项", "应对处置恐怖事件，各级反恐怖主义工作领导机构应当成立由有关部门参加的指挥机构，实行指挥长负责制。", "反恐怖主义工作领导机构", "成立由有关部门参加的指挥机构 实行指挥长负责制", "限应对处置恐怖事件时设立机构及负责制两项组织要求"],
    ["条文明列的对象与对应事项", "应当按照专业对口、人员精干、应急有效的原则组建专业保障队伍，", "组建专业保障队伍", "专业对口 人员精干 应急有效", "仅译依法担负国防勤务单位组建专业保障队伍的三项原则，所列主体资格由外部核实"],
    ["条文明列的对象与对应事项", "有条件的乡、镇和企业，按照县人民武装部的安排，也可以自行组织民兵军事训练。", "乡 镇 企业", "自行组织民兵军事训练", "仅译具备条件并按县人民武装部安排时可以自行组织的三类主体"],
    ["条文明列的对象与对应事项", "流失、泄漏、渗漏、扩散下列医疗废物的，按照突发公共卫生事件的有关规定处理：", "流失 泄漏 渗漏 扩散", "突发公共卫生事件的有关规定", "以废物已确认属于本条所列范围为前提，核对四种情况适用的规定，不判定具体处置"],
    ["条文明列的对象与对应事项", "所需费用纳入建设项目概算，从人民防空建设经费中支出。", "所需费用", "建设项目概算 人民防空建设经费", "仅核对本条前句所指配建费用的概算归属与支出来源"],
    ["条文明列的对象与对应事项", "（二）集中式供水：是指自水源集中取水，通过输配水管网送到用户供水方式，包括自建设施供水。为用户提供日常饮用水的供水站和为公共场所、居民社区提供的分质供水也属于集中式供水。", "集中式供水", "自建设施供水 为用户提供日常饮用水的供水站 为公共场所、居民社区提供的分质供水", "仅核对第二项明示纳入集中式供水的类别，不推断其他供水方式"],
    ["条文明列的对象与对应事项", "艾滋病、梅毒患者及血清阳性者禁止献血。", "艾滋病 梅毒", "患者 血清阳性者", "仅译本条首句列入献血限制的疾病和人员类别，适用身份由外部核实，其他事项另计"],
    ["条文明列的对象与对应事项", "本条例所称实验动物相关产品，是指使用实验动物制作的细胞、血液及其制品、组织和器官等，以及用于实验动物的饲料、垫料、笼器具等材料。", "实验动物相关产品", "饲料 垫料 笼器具", "仅译本条第二款为实验动物所用材料的三个明列类别，不判断使用条件"],
    ["条文明列的对象与对应事项", "对血液检测不合格者，也应当发给《无偿献血证》，献血者只享受献血量等量免费用血。", "血液检测不合格者", "发给《无偿献血证》 献血量等量免费用血", "仅译非固定采血点场景下所列发证义务和等量免费用血待遇，其他待遇不在此列"],
    ["条文明列的对象与对应事项", "城市和重要经济目标是人民防空的重点。", "城市 重要经济目标", "人民防空", "仅核对本条列为人民防空重点或防护重点的两类对象，具体认定另核"],
    ["条文明列的对象与对应事项", "城市和重要经济目标是人民防空的防护重点。", "城市 重要经济目标", "人民防空", "仅核对本条列为人民防空重点或防护重点的两类对象，具体认定另核"],
    ["条文明列的对象与对应事项", "人民防空工程属国防设施，", "人民防空工程", "国防设施", "仅译该条首句所列的设施类别"],
    ["条文明列的对象与对应事项", "平时应当纳入应急救援体系，协助应急管理等部门担负抢险救灾任务。", "平时", "纳入应急救援体系 协助应急管理等部门担负抢险救灾任务", "仅译群众防空组织的平时归属和协助职责"],
    ["条文明列的对象与对应事项", "动物饲养场、屠宰企业的执业兽医、动物防疫技术人员或者兽医卫生检验等有关人员，应当协助官方兽医实施检疫。", "执业兽医 动物防疫技术人员 兽医卫生检验", "协助官方兽医实施检疫", "仅限动物饲养场和屠宰企业所列有关人员的协助职责"],
    ["条文明列的对象与对应事项", "自然保护区应当加强野外保护站点、巡护路网、监测监控、应急救灾、森林草原防火、有害生物防治和疫源疫病防控等保护管理设施建设。", "自然保护区", "应急救灾 森林草原防火 有害生物防治 疫源疫病防控", "仅译自然保护区应当加强的四类保护管理设施建设"],
    ["条文明列的对象与对应事项", "构建职责法定、层级分明、相互承接、到岗到人的责任体系。", "责任体系", "职责法定 层级分明 相互承接 到岗到人", "仅核对本条要求构建的责任体系的四项特征"],
    ["条文明列的对象与对应事项", "应对处置恐怖事件，地方各级反恐怖主义工作领导机构应当成立由有关部门、单位组成的指挥机构。", "地方各级反恐怖主义工作领导机构", "有关部门 单位", "仅译应对处置恐怖事件时须成立的指挥机构的组成类别"],
    ["条文明列的对象与对应事项", "反间谍工作坚持党中央集中统一领导，坚持总体国家安全观，", "反间谍工作", "党中央集中统一领导 总体国家安全观", "仅核对本条前两项工作原则"],
    ["条文明列的对象与对应事项", "属于农业转基因生物的农产品，应当按照农业转基因生物安全管理的有关规定进行标识。", "属于农业转基因生物的农产品", "农业转基因生物安全管理的有关规定", "仅核对所列农产品适用的标识规定来源，分类由外部给定"],
    ["条文明列的对象与对应事项", "在军事禁区外围安全控制范围内，当地群众可以从事不影响军事设施安全和使用效能的活动。军事禁区、军事管理区内，不得擅自砍伐林木、种植作物、放牧和进行其他作业", "军事禁区 军事管理区", "砍伐林木 种植作物 放牧", "限本条禁止擅自实施的三类土地利用行为，是否已经获得许可另核"],
    ["条文明列的对象与对应事项", "本条例所称实验动物，是指经人工饲育，对其携带的微生物实行控制，遗传背景明确或者来源清楚的用于科学研究、教学、生产和检定以及其他科学实验的动物。", "实验动物", "科学研究 教学 生产 检定", "仅核对定义中明确列举的用途，满足该用途不足以认定实验动物资格"],
    ["条文明列的对象与对应事项", "本条例所称实验动物，是指经人工饲育，对其携带的微生物及寄生虫实行控制，遗传背景明确或者来源清楚，应用于科学研究、教学、生产、检定以及其他科学实验的动物。", "实验动物", "科学研究 教学 生产 检定", "仅核对定义中明确列举的用途，满足该用途不足以认定实验动物资格"],
    ["条文明列的对象与对应事项", "民兵、预备役部队的平时兵员动用包括组织民兵、预备役人员参加战备执勤、维护社会治安、抢险救灾、成建制参加地方经济建设和依法完成其他任务。", "平时兵员动用", "维护社会治安 抢险救灾 成建制参加地方经济建设", "仅核对本条明列的三类平时公共事务"],
    ["条文明列的对象与对应事项", "（三）向人民防空工程内部和孔口附近排泄废水、废气，倾倒废弃物；", "排泄", "废水 废气", "仅译第三项所禁排泄废水、废气的情形，实施地点须在该项所限定范围内"],
    ["条文明列的对象与对应事项", "对应当进行预防免疫的实验动物,依照《中华人民共和国动物防疫法》的规定实施预防免疫。", "应当进行预防免疫的实验动物", "《中华人民共和国动物防疫法》", "仅核对本款转引的依据，是否属于规定范围由外部确认"],
    ["条文明列的对象与对应事项", "从事实验动物基因工程研究的，应当符合国家对基因工程安全管理的要求。", "从事实验动物基因工程研究", "国家对基因工程安全管理的要求", "限该条义务的适用范围和转引的管理规范，不判断技术条件"],
    ["条文明列的对象与对应事项", "（三）实验动物伦理，是指在实验动物生产、使用活动中，人对实验动物的伦理态度和伦理行为规范，主要包括尊重实验动物生命价值、权利福利，", "实验动物伦理", "伦理态度 伦理行为规范", "只核对第三项明示的两个伦理层面，限定于条文中的生产、使用活动"],
    ["条文明列的对象与对应事项", "并依法、合理使用农药，使岭南中药材的农药残留等指标符合质量标准。", "使用农药", "依法 合理", "仅译岭南中药材种植者防治病虫害时使用农药的法律与合理性要求，药物选择、方法及合格认定不在此项"],
    ["条文明列的对象与对应事项", "测绘活动涉及国家秘密、军事设施的，应当遵守国家秘密、军事设施管理方面的有关规定。", "测绘活动", "国家秘密 军事设施", "仅译测绘活动触及相应事项须遵守该方面管理规定的两类情形"],
    ["条文明列的对象与对应事项", "城市防空袭方案由城市人民政府和军事机关组织制定。", "城市人民政府 军事机关", "城市防空袭方案", "只译文件制定的共同组织机关，修订周期与特殊情况另计"],
    ["条文明列的对象与对应事项", "采供血机构应当执行国家和自治区有关血液安全管理规定，", "采供血机构", "国家 自治区", "只核对本条指明的血液安全管理规定层级"],
    ["条文明列的对象与对应事项", "危险货物运输经营者应当对危险货物的运输及其装卸、保管、储存等环节实行全程监控，确保运输安全。", "危险货物运输经营者", "运输 装卸 保管 储存", "限本条所列危险货物，核对经营者须全程监控的四个环节，不涉及具体实施方法"],
    ["条文明列的对象与对应事项", "本省与相关省、自治区、直辖市开展信息沟通和工作协作，", "省 自治区 直辖市", "信息沟通 工作协作", "本条规定四川与相关省级地区的两类协作事项，仅列合作地域类型"],
    ["条文明列的对象与对应事项", "按照属地责任、部门责任、单位责任以及领导责任和岗位责任划分，建立反恐怖主义工作领导机构、成员单位、工作联系单位以及其他有关单位职责明确、层级清晰、协同高效的责任体系。", "责任体系", "属地责任 部门责任 单位责任 领导责任 岗位责任", "仅核对本条责任制的五类划分"],
    ["条文明列的对象与对应事项", "森林防火专用车辆按照国家有关执法执勤车辆管理的规定配备，", "森林防火专用车辆", "国家有关执法执勤车辆管理的规定", "仅核对森林防火专用车辆配备应遵循的制度"],
    ["条文明列的对象与对应事项", "向国外提供蚕品种资源，应当按国家关于种质资源对外交流的规定办理。", "向国外提供蚕品种资源", "国家关于种质资源对外交流的规定", "只译对外提供时的规范依据，前句引进情形另计"],
    ["条文明列的对象与对应事项", "战时征集工作，按照国务院、中央军事委员会的命令和国家的有关规定执行。", "战时征集工作", "国务院 中央军事委员会", "仅核对征集工作所依据命令的机关，另须遵守国家有关规定"],
    ["条文明列的对象与对应事项", "军事设施是指国家规定的直接用于军事目的的建筑、场地和设备。", "军事设施", "建筑 场地 设备", "只译本条法定类别，须由外部确认符合国家规定且直接用于军事目的"],
    ["条文明列的对象与对应事项", "住房城乡建设、城市管理等行政部门应当指导、督促城市供水、城镇燃气重点目标和城市公园、城市广场等管理单位，以及瓶装燃气销售的业务经营者、服务提供者落实反恐怖主义安全防范措施。", "住房城乡建设 城市管理", "指导 督促", "仅译本条所列主管部门对条文限定单位落实相关义务的工作分工，具体措施另计"],
    ["条文明列的对象与对应事项", "商业综合体、剧本娱乐经营场所、互联网同城快送等新兴业态反恐怖主义安全防范工作，由州（市）人民政府根据本行政区域实际确定具体牵头负责部门，明确相关监管部门职责，", "州（市）人民政府", "确定具体牵头负责部门 明确相关监管部门职责", "仅译所列新兴业态由州（市）政府依当地实际确定监管职责的两项任务"],
    ["条文明列的对象与对应事项", "通信、广播、电视部门在试鸣前五日发布公告。", "通信 广播 电视", "试鸣前五日发布公告", "仅核对本条公开试鸣公告的发布主体和法定时间文字，不换算日期"],
    ["条文明列的对象与对应事项", "平时由各主管部门组织、培训和管理，", "各主管部门", "组织 培训 管理", "仅核对各主管部门对群众防空组织的平时职责"],
    ["条文明列的对象与对应事项", "本办法中的民用建筑是指住宅、旅馆、招待所、商店、大专院校教学楼和办公、科研、医疗用房等。", "民用建筑", "住宅 旅馆 招待所 商店 大专院校教学楼", "仅译本条民用建筑定义的前五项，其他用房另计"],
    ["条文明列的对象与对应事项", "自治区加强生物安全风险防控和治理体系建设，建立健全生物安全风险监测预警和调查评估、信息共享和发布、应急管理和监督检查等制度，", "自治区", "调查评估 信息共享和发布 应急管理 监督检查", "只核对自治区须建立健全的生物安全风险治理制度类别"],
    ["条文明列的对象与对应事项", "人民防空主管部门和组建单位，可以根据需要组织短期脱产训练或者综合演练。", "人民防空主管部门 组建单位", "短期脱产训练 综合演练", "仅译根据需要可以组织的两类事项与主体"],
    ["条文明列的对象与对应事项", "转基因种子的科研、试验、生产、经营、进出口严格依照国家有关转基因生物安全管理的规定执行。", "科研 试验 生产 经营 进出口", "国家有关转基因生物安全管理的规定", "仅译所列转基因种子活动适用的规范来源，具体行为要求另核"],
    ["条文明列的对象与对应事项", "民兵、预备役人员的军事训练，应当按照上级军事领导指挥机关的要求进行，", "民兵 预备役人员", "上级军事领导指挥机关的要求", "仅译本句所列人员在训练中应遵循的要求来源"],
    ["条文明列的对象与对应事项", "民兵、预备役人员的军事训练由县（市、区）人民武装部、预备役部队组织实施，", "县（市、区）人民武装部 预备役部队", "组织实施", "仅译本条所列人员训练的组织实施主体，不推断地点和例外"],
    ["条文明列的对象与对应事项", "人民防空工程属国防基础设施，享受国防设施建设的优惠政策；人民防空设施建设和开发利用按有关规定减免税费。", "人民防空工程", "国防基础设施 国防设施建设的优惠政策", "仅译本条对工程的分类及所享政策范围，税费减免条件另核"],
    ["条文明列的对象与对应事项", "城市地下空间的开发利用，应当兼顾人民防空需要。", "城市地下空间的开发利用", "人民防空需要", "只译开发利用城市地下空间应当兼顾的事项，行政审批另计"],
    ["条文明列的对象与对应事项", "（九）社会治安防范、交通安全、禁毒、反诈骗等宣传教育；", "社会治安防范 交通安全 禁毒 反诈骗", "宣传教育", "仅核对勤务辅警可协助开展的第九项宣传教育主题，不扩展为独立职权"],
    ["条文明列的对象与对应事项", "矿山爆破作业和爆炸物品的管理，必须执行国务院《民用爆炸物品安全管理条例》和国家有关爆破安全的规定。", "矿山爆破作业 爆炸物品的管理", "《民用爆炸物品安全管理条例》 国家有关爆破安全的规定", "仅译两类事项的转引依据，不涉及作业细节"],
    ["条文明列的对象与对应事项", "（二）侵占、哄抢、盗窃电信设施；", "侵占 哄抢 盗窃", "电信设施", "只译本条第二项禁止的侵害电信设施财产行为"],
    ["条文明列的对象与对应事项", "（二）工程内部整洁，无渗漏水，空气新鲜，饮水符合卫生要求；", "工程内部", "整洁 无渗漏水 空气新鲜 饮水符合卫生要求", "仅译本条第二项维护卫生要求，外部核实各项是否满足"],
    ["条文明列的对象与对应事项", "平时由各主管部门组建、培训和管理，", "各主管部门", "组建 培训 管理", "仅译平时主管部门对群众防空组织的三项职责"],
    ["条文明列的对象与对应事项", "群众防空组织战时的主要任务是消除空袭后果，减少损失，保护人民生命财产安全，恢复城市生产、生活秩序，稳定社会等。", "群众防空组织", "保护人民生命财产安全 恢复城市生产、生活秩序 稳定社会", "仅译本条列举的战时民生与社会秩序任务"],
    ["条文明列的对象与对应事项", "矿山企业应当建立爆破管理制度。", "矿山企业", "建立爆破管理制度", "仅核对矿山企业须建立管理制度的义务"],
    ["条文明列的对象与对应事项", "（四）排放废水、废气、废渣和其他污染物；", "排放", "废水 废气 废渣", "仅译岩画保护范围和建设控制地带内第四项禁止排放的三种污染物，其他污染物另计"],
    ["条文明列的对象与对应事项", "烟花爆竹经营，包括批发、零售及临时零售。", "烟花爆竹经营", "批发 零售 临时零售", "仅译本条第二句的经营活动分类"],
    ["条文明列的对象与对应事项", "禁止在食品、饮料中掺入、添加罂粟壳、罂粟籽、罂粟苗等毒品原植物。", "食品 饮料", "掺入 添加", "仅在所涉物品已确认属于原条款指明的禁加物品时核对食品饮料禁令，不外推至其他物品"],
    ["条文明列的对象与对应事项", "接种单位接种疫苗应当遵守预防接种工作规范和接种方案，并在其接种场所的显著位置公示第一类疫苗的品种和接种方法。", "接种单位", "第一类疫苗的品种 接种方法", "仅核对接种单位须在接种场所显著位置公示的两类信息，限第一类疫苗，不涉及如何接种"],
    ["条文明列的对象与对应事项", "（一）国家免疫规划，是指按照国家或者自治区确定的疫苗品种、免疫程序或者接种方案，在人群中有计划地进行预防接种，", "国家 自治区", "疫苗品种 免疫程序 接种方案", "只核对国家免疫规划定义中所列确定主体与事项，具体内容另核"],
    ["条文明列的对象与对应事项", "城市地下交通干线以及其他开发利用城市地下空间工程的规划与建设，应当兼顾人民防空的需要，", "城市地下交通干线 其他开发利用城市地下空间工程", "规划 建设", "仅译这两类工程在规划与建设时兼顾人民防空需要的要求"],
    ["条文明列的对象与对应事项", "防范和惩治极端主义活动是反恐怖主义的重要治本之策。", "防范 惩治", "极端主义活动", "仅核对原文将两类工作列为治本之策的原则性表述"],
    ["条文明列的对象与对应事项", "支持区域内民用爆炸物品从业单位重组整合，调整优化行业结构，", "区域内民用爆炸物品从业单位", "重组整合", "仅核对本条对区域内有关单位重组的产业政策支持"],
    ["条文明列的对象与对应事项", "明确配送的品种、数量等，以及双方安全管理责任。", "明确", "品种 数量 双方安全管理责任", "只核对本条鼓励签订配送服务协议时明列的三类约定事项，不能据此推定必须签约"],
    ["条文明列的对象与对应事项", "旅客应当接受并配合铁路运输企业的安全检查，", "旅客", "接受 配合", "仅译旅客的两项义务，不涉及检查方式和具体物品"],
    ["条文明列的对象与对应事项", "预备役师、团，应当按照《预备役部队军事训练与考核大纲》的要求，组织实施本部队的训练。", "预备役师 团", "《预备役部队军事训练与考核大纲》", "仅译条文列明的两个组织主体与所依据的大纲名称"],
    ["条文明列的对象与对应事项", "（五）对作业人员进行安全操作规程和应急措施培训。", "作业人员", "安全操作规程 应急措施", "以生产经营单位已符合本条所列前提为限，只译第五项培训的对象和内容类别"],
    ["条文明列的对象与对应事项", "为实施人民防空疏散提供通信、交通运输、空情、治安、生活物资、医疗卫生等方面的保障。", "实施人民防空疏散", "生活物资 医疗卫生", "仅译有关主管部门须按条文限定情形提供的两项民生保障"],
    ["条文明列的对象与对应事项", "应当组建专业保障队伍，制定战时动员计划和预案，定期组织训练、演练。", "定期组织", "训练 演练", "仅译前文明列且依法担负国防勤务的单位应定期组织的两类活动，具体内容另核"],
    ["条文明列的对象与对应事项", "发现、预防、制止违法犯罪和治安事故，维护社会公共安全的活动。", "发现 预防 制止", "违法犯罪 治安事故", "仅核对公共安全技术防范定义中的任务与对象，所用手段另计"],
    ["条文明列的对象与对应事项", "对驾驶员、乘务员、安保人员等从业人员开展常态化反恐怖主义教育、培训和演练，", "驾驶员 乘务员 安保人员", "教育 培训 演练", "仅译条文所列公共交通营运单位对从业人员开展常态化教育等工作的义务"],
    ["条文明列的对象与对应事项", "预防、制止违法犯罪，维护公共安全的活动。", "预防 制止", "违法犯罪", "仅译本条公共安全技术防范的两项任务，不涉及具体实现"],
    ["条文明列的对象与对应事项", "预防、制止违法犯罪和治安事故，维护公共安全的活动。", "预防 制止", "违法犯罪 治安事故", "只核对本条公共安全技术防范的任务与对象，不据此作产品认定"],
    ["条文明列的对象与对应事项", "军地有关部门、单位依托边防统筹协调机构，", "军地有关部门 单位", "边防统筹协调机构", "仅核对条文明列的协作主体及所依托的协调机构"],
    ["条文明列的对象与对应事项", "按照尊重历史、确有必要的原则，尽量控制在最小地域。", "原则", "尊重历史 确有必要", "仅译本条范围划定时须考虑的两项原则，排除具体边界判断"],
    ["条文明列的对象与对应事项", "在陆地、水域军事禁区外围安全控制范围内，居民可以照常生产生活，", "居民", "生产 生活", "只译条文所列范围内居民可以照常进行的两类日常活动，后续禁止项独立适用"],
    ["条文明列的对象与对应事项", "在陆地、水域军事禁区外围安全控制范围内，当地居民可以照常生产生活，", "居民", "生产 生活", "只译条文所列范围内居民可以照常进行的两类日常活动，后续禁止项独立适用"],
    ["条文明列的对象与对应事项", "工业和信息化部门应当指导和督促民用爆炸物品生产和销售企业等重点目标的管理单位、营运单位落实反恐怖主义安全防范措施；", "工业和信息化部门", "指导 督促", "限条文明列的对象，仅核对主管部门的工作分工"],
    ["条文明列的对象与对应事项", "发现信息线索的，及时向公安机关、国家安全机关报告。", "发现信息线索", "公安机关 国家安全机关", "仅译网格管理人员在所涉工作中发现线索后应及时报告的两个机关"],
    ["条文明列的对象与对应事项", "兼顾当地经济建设、生态环境保护和当地居民的生产生活。", "兼顾", "当地经济建设 生态环境保护 当地居民的生产生活", "只译本条第二句划定或调整范围时须兼顾的三项公共利益，原句前提另行核实"],
    ["条文明列的对象与对应事项", "当地居民可以照常生产生活，", "当地居民", "生产 生活", "限本条所列范围的居民生产生活，另有禁止行为的仍应单独核对"],
    ["条文明列的对象与对应事项", "人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室（以下简称防空地下室）。", "人民防空工程", "地下防护建筑 地下室", "仅译满足所列目的的单独修建和结合地面建筑修建的两类设施，其他条件另核"],
    ["条文明列的对象与对应事项", "西海岸新区应当高标准建设军地基础设施，完善军地交通运输网络，", "西海岸新区", "高标准建设军地基础设施 完善军地交通运输网络", "仅译新区承担的两项基础建设职责"],
    ["条文明列的对象与对应事项", "预防、发现、监控、制止违法犯罪行为，维护公共安全的活动。", "预防 发现 制止", "违法犯罪行为", "只译技防定义所列的三类任务，不涉及技术内容"],
    ["条文明列的对象与对应事项", "发现信息线索的，及时向公安机关、国家安全机关或者有关部门报告。", "发现信息线索", "公安机关 国家安全机关 有关部门", "仅译网格管理人员须及时报告的可选接收机关，其他义务另计"],
    ["条文明列的对象与对应事项", "管理人员由当地人民政府指定，报当地军分区（警备区）备案。", "管理人员", "当地人民政府指定 报当地军分区（警备区）备案", "仅译本条前句明确委托地方政府管理时的人员指定及备案事项"],
    ["条文明列的对象与对应事项", "军事禁区、军事管理区及军事禁区外围安全控制范围，按照国务院、中央军委的有关规定划定。", "军事禁区 军事管理区", "国务院 中央军委", "仅核对原文两类区域划定时转引的规定来源"],
    ["条文明列的对象与对应事项", "应认真填写《军事设施保护区域划定意见图表》和《军事设施保护区域审批报告表》，并按要求加盖划定意见申请单位和当地人民政府印章。", "加盖", "划定意见申请单位 当地人民政府", "核对原文两份表格按要求加盖印章的主体，范围判定另计"],
    ["条文明列的对象与对应事项", "民兵、预备役人员军事训练，主要由县级人民武装部、预备役部队团以上机关和具备条件的企业事业单位人民武装部组织实施，", "民兵 预备役人员", "县级人民武装部 预备役部队团以上机关 具备条件的企业事业单位人民武装部", "仅译本条列明人员训练的主要组织机关范围，后句另计"],
    ["条文明列的对象与对应事项", "平时做好登记建档工作，需要时依法征用。", "平时", "登记 建档", "仅核对条文前句民兵和预备役部队所需通用装备的平时登记及建档职责"],
    ["条文明列的对象与对应事项", "公路用地两侧各五米范围内禁止新建和改建建筑物、构筑物。", "新建 改建", "建筑物 构筑物", "仅核对条文末句规定范围内两类禁止建设活动和对象，不换算距离"],
    ["条文明列的对象与对应事项", "违反本办法第十二条、第十五条、第十六条第一款和第二款以及第十七条、第十九条规定的，分别按照《中华人民共和国反恐怖主义法》第八十八条、第八十五条、第八十六条、第八十七条处罚。", "处罚", "第八十八条 第八十五条 第八十六条 第八十七条", "仅核对本条转引的处罚条号集合，未将本办法列举项与被引条号作一一配对"],
    ["条文明列的对象与对应事项", "本条规定的农业植物检疫性有害生物名单包括国家农业植物检疫性有害生物名单和本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单。", "本条规定的农业植物检疫性有害生物名单", "国家农业植物检疫性有害生物名单 本省及其他省、自治区、直辖市补充农业植物检疫性有害生物名单", "仅核对原条最后一款列明的两个名单来源"],
    ["条文明列的对象与对应事项", "是指运用科学技术手段，预防、发现、制止盗窃、抢劫、非法入侵、破坏、爆炸等违法犯罪行为和重大治安事故的活动。", "预防 发现 制止", "违法犯罪行为 重大治安事故", "只译本条技防定义的三项任务和两类对象"],
    ["条文明列的对象与对应事项", "当地群众可以照常生产、生活，", "当地群众", "生产 生活", "仅译条文所指范围内当地群众的生活与生产活动，禁止行为另行核对"],
    ["条文明列的对象与对应事项", "维护国家政权安全和制度安全。", "维护", "国家政权安全 制度安全", "仅核对该条末句的两项法定目标"],
    ["条文明列的对象与对应事项", "建立由当地人民政府牵头，出入境边防检查（公安边境管理）、国家安全等部门参加的边境地区联防共治和定期联系协调机制，", "当地人民政府", "联防共治 定期联系协调", "仅译本条当地政府牵头的两类协调机制"],
    ["条文明列的对象与对应事项", "民兵、预备役人员的军事训练，应当按照训用一致、突出重点、分类施训、注重实效、适应高科技条件下局部战争和维护社会治安任务需要的原则进行。", "民兵 预备役人员", "训用一致 突出重点 分类施训 注重实效", "仅译条文所列人员训练遵循的四项一般原则"],
    ["条文明列的对象与对应事项", "（三）卫生处理，是指消毒、杀虫、灭鼠等卫生措施以及隔离、留验、就地检验等医学措施。", "卫生处理", "卫生措施 医学措施", "仅核对本条定义将卫生处理分为的两个类别，不用于决定采取何种措施"],
    ["条文明列的对象与对应事项", "每五年进行一次，特殊情况可提前或推迟。", "特殊情况", "提前 推迟", "仅译本条五年周期下特殊情况允许调整的两个方向，特殊情况由外部核定"],
    ["条文明列的对象与对应事项", "以实现其政治、意识形态等目的的主张和行为。", "主张 行为", "政治 意识形态", "只核对定义末尾指出的目的和表现形式，不能凭目的或形式推定违法"],
    ["条文明列的对象与对应事项", "城市公交、轨道交通、铁路、民航等营运单位，应当落实安全防范制度，", "城市公交 轨道交通 铁路 民航", "落实安全防范制度", "只核对条文第一分句所列营运单位类别与制度落实责任"],
    ["条文明列的对象与对应事项", "军事设施保护分为军事禁区、军事管理区的保护和没有划入军事禁区、军事管理区的军事设施的保护。", "军事设施保护", "军事禁区 军事管理区 没有划入军事禁区、军事管理区的军事设施", "只译本条的保护分类，不作具体区域判断"],
    ["条文明列的对象与对应事项", "禁止损毁、移动、占用浮筒等军用导航、助航标志。", "损毁 移动 占用", "导航 助航", "只译条文末句两类标志的保护禁令，具体性质与行为由外部认定"],
    ["条文明列的对象与对应事项", "捡蛋、捣巢以及其他禁止使用的狩猎工具和方法狩猎。", "捡蛋 捣巢", "狩猎", "只译本条禁止采用捡蛋、捣巢方式狩猎的分支"],
    ["条文明列的对象与对应事项", "从事探矿、采矿、采石、挖砂、采伐林木、设立通信设施等活动和项目建设时，不得危害军事设施安全保密和使用效能。", "探矿 采矿 采石 挖砂 采伐林木", "不得危害军事设施安全保密和使用效能", "只译条文第二句在指定范围内对所列资源利用活动的概括义务"],
    ["条文明列的对象与对应事项", "及时对畜禽粪便、废水和其他废弃物进行收集、清运和消毒，保障生产环境符合防疫要求。", "畜禽粪便 废水 其他废弃物", "收集 清运", "仅译前述场所对所列废弃物及时收集、清运的责任，不涉及后续技术过程"],
    ["条文明列的对象与对应事项", "不再使用的实验动物活体、尸体及废弃物、废水、废气等，应当经无害化处理。", "废弃物 废水 废气", "无害化处理", "仅译条文所列三类废物处置的原则义务，不规定具体操作"],
    ["条文明列的对象与对应事项", "人民防空工程所需的防护设备应当采用国家定点企业生产的人民防空专用设备，", "人民防空工程所需的防护设备", "国家定点企业生产的人民防空专用设备", "仅核对本条规定的采购来源和设备类别，施工要求另计"],
    ["条文明列的对象与对应事项", "禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒污染物的废水、含病原体的污水和其他废弃物。", "输送 存贮", "含有毒污染物的废水 其他废弃物", "只译第二款对所列无防渗漏措施的沟渠或坑塘的两类禁止用途，废弃物性质由外部核定"],
    ["条文明列的对象与对应事项", "制定和完善相应的工作预案与措施，", "制定 完善", "工作预案 措施", "仅译本条所指单位对工作预案与措施的文件职责，单位范围由外部核实"],
    ["条文明列的对象与对应事项", "军事设施保护范围包括军事禁区及其外围安全控制范围、军事管理区以及未划入军事禁区、军事管理区的军事设施的保护范围。", "军事设施保护范围", "军事禁区 军事管理区", "仅译条文明列的两类区域，未列入两类区域的保护范围另核"],
    ["条文明列的对象与对应事项", "按照国家菌（毒）种和病原微生物实验室生物安全管理的有关规定执行。", "菌（毒）种 病原微生物实验室生物安全管理", "有关规定", "仅列第一句所引的两类国家管理规定，适用活动须另核，不包含技术内容"],
    ["条文明列的对象与对应事项", "蚕种生产实行原原种、原种、一代杂交种三级繁育和原原母种、原原种、原种、一代杂交种四级制种技术体系。", "原原种 原种 一代杂交种", "三级繁育 四级制种", "只核对两份法定等级名录共有的类别，不列操作程序，也不表示两份名录完全相同"],
    ["条文明列的对象与对应事项", "本条例所称病媒生物是指能够将病原体从人或者其他动物传播给人的鼠、蚊、蝇、蟑等有害生物。", "病媒生物", "鼠 蚊 蝇 蟑", "仅译原文列举的四类名称，定义中的传播能力须由外部确认"],
    ["条文明列的对象与对应事项", "（四）退耕还林、荒山造林区为中华鼢鼠、达乌儿鼠兔等。", "退耕还林 荒山造林区", "中华鼢鼠 达乌儿鼠兔", "仅译第四项中两类造林区域列明的预防对象名称"],
    ["条文明列的对象与对应事项", "军事设施保护范围包括军事禁区及其外围安全控制范围、军事管理区以及没有划入军事禁区和军事管理区的军事设施的安全保护范围。", "军事设施保护范围", "军事禁区 军事管理区", "仅译条文明列的两类区域，未列入两类区域的保护范围另核"],
    # 条文补录 47101 起
    ["条款中的公民权益与法定事项", "本条例所称原原母种是指供生产原原种和品种循环继代的蚕种，", "原原母种", "供生产原原种 品种循环继代", "只译原原母种在定义中的用途，不推断其他蚕种身份或给出繁育操作"],
    ["条款中的公民权益与法定事项", "军事设施的保护区域按照军事设施的性质、作用、安全保密的需要和使用效能的要求，划分为军事禁区、军事管理区、军事禁区外围安全控制范围、作战工程安全保护范围。", "军事设施的保护区域", "军事禁区 军事管理区 军事禁区外围安全控制范围 作战工程安全保护范围", "仅核对四个法定类别名称，不据此界定地点、边界或具体保护措施"],
    ["条款中的公民权益与法定事项", "动员和组织民兵、预备役人员带头参加社会主义物质文明和精神文明建设，开展以劳养武和扶贫帮困，", "民兵 预备役人员", "物质文明 精神文明 扶贫帮困", "只译本条动员和组织两类人员参加文明建设及扶贫帮困的要求"],
    ["条款中的公民权益与法定事项", "按照需求导向、任务牵引、突出重点、军民兼容的要求，", "要求", "需求导向 任务牵引 突出重点 军民兼容", "仅列原文中四项并列原则，适用主体和任务由外部确定，不涉及实施方式"],
    ["条款中的公民权益与法定事项", "按照国家有关民用爆炸物品管理规定向公安、交通运输等部门申请办理相关手续。", "申请办理相关手续", "公安 交通运输", "仅核对本条所指运输事项的手续受理部门，申请事项和其他部门另核"],
    ["条款中的公民权益与法定事项", "应当严格遵守有关国家标准和实验室技术规范、操作规程，", "严格遵守", "国家标准 实验室技术规范 操作规程", "仅核对本条指定活动应遵守的三类规范，活动归属和合规认定由外部给定，不涉及任何实验步骤"],
    ["条款中的公民权益与法定事项", "以及对实验动物饲料、饮用水、笼器具、繁育设施环境和动物实验设施环境等的质量检测。", "质量检测", "实验动物饲料 饮用水 笼器具", "仅译本条质量检测所列物品范围，是否合格及技术内容均另核"],
    ["条款中的公民权益与法定事项", "通信、广播、电视系统，应当根据人民防空通信警报保障计划，", "通信 广播 电视", "人民防空通信警报保障计划", "仅译原文三类系统制定方案所依据的计划名称，不涉及具体安排"],
    ["条款中的公民权益与法定事项", "禁止贩运、加工、贮存、销售", "禁止", "贩运 加工 贮存 销售", "仅核对本条规定的四种禁止行为，须先从外部确认所涉皮张或制品符合原文禁止条件"],
    ["条款中的公民权益与法定事项", "军分区和县（市、区）人民武装部必须编组直属的民兵应急分队。", "军分区 人民武装部", "编组直属的民兵应急分队", "仅核对首句指定主体及其职责，人民武装部仅限县（市、区）一级，不涉及履行方式"],
    ["条款中的公民权益与法定事项", "禁止生产、经营拉炮、摔炮、砸炮、发令纸", "生产 经营", "拉炮 摔炮 砸炮 发令纸", "仅译原文明列的四种禁产禁营品种，其他品种的归类另计"],
    ["条款中的公民权益与法定事项", "具有火灾、爆炸危险的场所必须采取相应的防火、防爆、防静电、防泄漏等消防技术措施，", "火灾 爆炸", "防火 防爆 防静电 防泄漏", "仅核对条文所列危险场所须采取的消防措施类别，作业方法、适用性及后句义务另计"],
    # 条文补录 48101 起
    ["条款中的公民权益与法定事项", "乡镇人民政府、街道办事处和民政部门应当采取相应的激励措施，支持社区低龄老年志愿者开展与高龄老年人的结对关爱活动。", "乡镇人民政府 街道办事处 民政部门", "采取相应的激励措施", "仅核对三类主体支持社区结对关爱活动所需的激励职责"],
    ["条款中的公民权益与法定事项", "本条例所称轨道交通设施，包括轨道、路基、桥梁、隧道、车站（含出入口、通风亭、垂直电梯和冷却塔）", "轨道交通设施", "轨道 路基 桥梁 隧道 车站", "仅译设施定义中的五类明列对象，其他类别另核"],
    ["条款中的公民权益与法定事项", "市公安机关牵头组织实施本条例。公安机关负责租赁住房居住登记、治安管理工作，", "公安机关", "租赁住房居住登记 治安管理工作", "仅核对本条公安机关的两项管理职责"],
    ["条款中的公民权益与法定事项", "绿化行政主管部门应当加强对耐盐植物的试验、示范和推广，", "绿化行政主管部门", "试验 示范 推广", "仅译绿化行政主管部门围绕耐盐植物的行政职责，不涉及试验方法"],
    ["条款中的公民权益与法定事项", "民族事务部门教育引导少数民族群众实行计划生育，了解、反映少数民族群众对计划生育政策的意见、建议和要求。", "民族事务部门", "教育引导 了解 反映", "仅核对条文所列部门的三项职责，具体对象以原文为准"],
    ["条款中的公民权益与法定事项", "学校应当成立校园膳食监督家长委员会，保障家长参与招标采购、陪餐用餐、质量评价、安全检查、收支公开等重大事项监督。", "家长", "招标采购 陪餐用餐 质量评价 安全检查 收支公开", "仅译学校应保障家长参与监督的五类事项"],
]
REGIONAL_COOP_KINDS={row[0] for row in REGIONAL_COOP_ITEMS}
KINDS.update(REGIONAL_COOP_KINDS)
REGIONAL_COOP_INTRO='''import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

'''

def _visible_provision(src):
    """只读档案中 Markdown 链接的显示文字，不访问链接。"""
    if '](' not in src:
        return src
    # 少数链接在书名号之前还残留一个右括号，分项前偶有换行转义符。
    return re.sub(r'\[([^\[\]]+)\]\(https?://[^\s)]+\)(?:\)(?=》))?', r'\1', src).replace('\\（', '（')

# 仅对下列条文选取非首句分项。键是除去条号与空白后的全文摘要，
# 值是节选的字符起止位置，右端不含。另逐字核对表中引文。
_REVIEWED_EXCERPTS = {
    "0523e3db8ed39d3132132038d9be3fe632d89189b00015504043bd60ad32cfa0": (141, 177),
    "09bc67954b71e20e889f57a3f9c6d9cb79e1033cb3c3788e6395c03490ce2364": (517, 541),
    "0a7838222408b1714e0e042b31d5a9a5efda14d644833b8f744e0ce047c67566": (70, 99),
    "0c0583e671bedcc4cc46f519f1768844b6470c7f286d2b65c56039fa098a850c": (52, 73),
    "0e0dd2180443fe2bf2d85ca3183244026e0009f0af308a9bd96cb246e7db7c6d": (36, 56),
    "1948524b1ea0913021ef5e1171048e947e8399fcd6b5c8698303d8ae589075cc": (32, 51),
    "19c1260f05b45276bf47efb80a28b6754a34f42401050f50786eae406f4a40dc": (74, 89),
    "1a4220c8212e2e1f175b03ad2cab9c73940c75091573ea48bf92396cd2644ddf": (67, 99),
    "1c6b99c28b47e17badc84bb2dd1281e1f5b294685d2df9b6d75db85a8b14af17": (84, 137),
    "24caf1e10df1bc9a267f4fa5699116cdf569a5fb9797d15c1e1dd23b19be59a4": (40, 50),
    "255231a540792070c7d97cb40c280d20a0803c5b4599cf608e648ce2c9017341": (20, 48),
    "2760602f6c76bc33fe1e279240cd59dcc5ebd28c4e60363bee8ca1779c10ce81": (92, 115),
    "27a17c0a4e7fa6ecedb64a6f89d872aeb510d3d32db62fc68d55ed0cecc56275": (33, 65),
    "282144bd733d625bd53bc43b6c49a09a6d137aa40d3f14cbe87892d8209b1938": (81, 95),
    "2c273fb1242c48e044a17f78c8559030f08de18882c0246aebd484c4d781dd78": (124, 186),
    "2e2636b1af3a921144450cfc3d1b8bbe80e2a92e19269f839739a5099d6a6d5a": (72, 88),
    "2f3b997b4caffdb4167e75d889ad345593c8b2261f082ecc73143c120a807e5f": (102, 133),
    "34e6444a668ee393f67cde9a61ac31adb5984729b88aa10be331cc7a59fa38de": (15, 42),
    "38ed1a6ab9707357f05b00ab85ca982be65c5e822a297eaa738824d0312a0e02": (87, 120),
    "39b9f78e9f736d5c3c98b5967cb7da0e306c318605902e0b50f69d369e2460d6": (33, 50),
    "3a60ac6389d6b17b187cd5d2c6cf31c5c262895e8ec8cc23ae2b0456824aa095": (45, 75),
    "3d88e094f5914744a9d1e21f5efb4591eb5ea09c0e98630d7bc3bc66cdeb9e49": (15, 29),
    "42e4166b2988199d1427501b83489f4cff92e58cf3f37ff8549ff332bf09ec25": (45, 83),
    "43a0c285d9e8700c9ff01dca49ddb6a85e342962a3e5b868ae3dbd1f222e6bf5": (67, 109),
    "4547c256c3b5c916cf72af1742b303e77f1d567170ab5c867b497a8d51e4507b": (42, 79),
    "4c211405ac065d2e5c87b2818702f4c29d314f1704a70bf3366654daff709fc3": (69, 90),
    "51fa90889454a7c94a8a3131152dcf2d980555102248ee2142ab4e2cf44d8e29": (66, 86),
    "51ffc9b9e44d18c07e120877c6a37657a32854842bcb32699fc2d7fdca4af69d": (198, 207),
    "521b45725686bf46841ac58e2699897b37061eda9aabd8f270465a5fe3588345": (47, 73),
    "588844c6f1ca60545068d659670a70e8981d3904302050dbebc284ac90bdda6c": (48, 73),
    "5c092671cb68da1fa29842fb8753fb35439e8fb4b7010cf83ca2c4053ce814d2": (14, 55),
    "5d0fdfcddffcfad39aa79d759bf20c38a873d25fab0b19bad1e7f575388d143f": (35, 74),
    "5d7ecd56766544f88fea4dd34b72ef26a9b8d27315848b57ca26e7c9d6a5e536": (69, 96),
    "5d9736c0387671cf9e71b637e89ba6d987b13b8c3f20b0b33490a252011767dd": (186, 199),
    "605109fabb26e5f6f264586ebc4dabc9fd9d1c8e2bf86b98ffa417d3ffa72b65": (80, 107),
    "60a260fd30c35b1399bf8f0a8ad92e93449445640683a16f90e1b23c236fdfa8": (83, 124),
    "6124b53e43d53eebc8e11d99e93d5b7aef9209d4d25f2c5fac42c62de1771048": (73, 110),
    "61edfba84bc410b8eaf52c1a9106b203610b346d5452c77ff8aaddf01def4eeb": (95, 111),
    "6259520934b6f92f69a1037d4f937e1aff1d105e470f60d2a61a0c44c50fc049": (151, 217),
    "64edf1b62d35030192dc1e589f26b181a45d93bc747549d5179ce4f55b6fd1dd": (39, 63),
    "6613210c305e8d58c156868a61cec55a2a951067d86e4f08479ca2ff1e7a5eb0": (92, 120),
    "66f9d9bb53c43fcbf0f6c2438e164f2fce0113a939d0155972b505d71441d20d": (15, 40),
    "6780691c9d90a99537f76a4e2c9f0b9076fab24d8405022d4d26303d3579232f": (106, 148),
    "69dbf5ad9aab6ceee0f9a3423ccfe90a7e7a83795aa38343a0d4b6f24fbab574": (13, 26),
    "6d71d4d1bf06e39adf80cb10a3b7de519f59b4f0414cc252df43fd4b40f5bcde": (20, 55),
    "6fde331175a488e630edb3c691e105830524b2f0fe496a33921026b4ee9335e2": (92, 123),
    "732974c2377fc3f863959ca65fc5728d7a744df60513454484405cfaf84bdce7": (167, 225),
    "74ec26ace4f48e9e07ae5bbd526b5f54b25c4a93ed6f3dd938a2717996f5e569": (24, 80),
    "7753d4001b65190d42e6ba44928dfebd6c53f077285eea5d24c368b33d4231d2": (69, 109),
    "77b2df5f3880930c665e6c27978fc2a96c03841694e740c2bbd31402594e9fab": (26, 58),
    "7b882be5fea5728bf974e8008c9825b955b51cd13cef2161e8d46451496ac236": (199, 226),
    "7baa8d20d8a019b770c9617a0740c972132b4340348782a8013bb6e85149d42e": (62, 106),
    "81f6644335f01427818124a4f1e8e290145fe62210383376825d97e7d2e54425": (110, 140),
    "8301d279705fa1d0626f1dd0f877ee8fa6b907e7f18dae9b7a337ec094b39f15": (49, 68),
    "83a5917a867b0a2614286fbfa1b685db8e6379a9f1ce91252a7cefe01d570a86": (40, 65),
    "86aded1c76d71b7d6efa4d40ff439b1d18aed27043cada6dd21db887dec9cd35": (43, 82),
    "86dac5e4318f4326ae26e5f57ef573ee02d4806cffc25b22a7b6ed2f4cafe0a3": (86, 127),
    "88cf60a268e1c670bc51ea1a9d8fe36916c62ecf05b775a87a9c7916774434a7": (50, 101),
    "89f7bd13c7247748a1d2e85eadd57387e6b1d880159964d0331f06036ea86f49": (63, 113),
    "8aaaa80475b7629b6ca64781fc3032730a615afd23df512a02d5d1d849425bcb": (81, 145),
    "8b0f6e7af54566a9c476da8e55f153d45137f7d12666d34f3df86aaba9981941": (50, 73),
    "8fb5997a002edc75915bf3710da477755cb9c3be18a0f7bb29cacae0691f80ad": (75, 160),
    "90cd40f6a6000513bbce4bb45fbd05104956b095df13cd2475eeca518abb4c8f": (11, 40),
    "927921a4049eeab1aa95ad42a5691d9c3a95805243ae531ad3d3d02cc8007217": (23, 69),
    "92b99ac0bc1579e31635db9003a10a86025875053869102682ba227b1498cc48": (78, 102),
    "9823724ad616113de039905d906b1ce97f58b38dbdc57e9fbcc8c86ee08ada6a": (30, 62),
    "98c3fa866d11faaaf0f33649c9001cfe994097969ad6ba51b9833d1932a83488": (69, 109),
    "9ce2de9c58cbea1a633e884888f2cbe89850251c5d51c711349e0521d9943d5c": (43, 66),
    "a3d2a649c947eb49ccd0b5c8a58443c43dac659d6de36a08827b3187509d49aa": (11, 66),
    "a534da597f5c3195341319ba0d586c253c5481283c1bd19d783e3d31888d31fd": (139, 165),
    "a6fb96edb6f8ba420a34ac7976f26463b1f3b7046362075e89fd041cd2f2a884": (45, 72),
    "a9e57e1624806bda39d82e5bf551452cb8f605baa1a98f54b1ecb4710cbadfce": (70, 91),
    "aa24e3469a31fce2816cf84c9792f45ad61ae17c6c10d60eef4d7a0f7a7f701e": (71, 112),
    "abd032d586f104390bd8ea93a4e67086e94337b50e0a08562d58197d5fcfb5a0": (13, 96),
    "ae9b1e9031b0ef4b68180fb9d0d7e17ca5296f2bbcbb128fac8590592a62a144": (74, 111),
    "b1b5a671d54bc98a03a671628fb71ba89d76cd81459c5c4f938eb5de9ecf4d28": (78, 105),
    "b72715a77562155865a4af5192ff3af04c6c6b066bb631c05b751b4909ae299f": (35, 65),
    "b93c8dc42f2b01799023d848f53665489df354fa7bb80a7cf101144d4979c588": (101, 121),
    "bfdb2a67c54f1cbbd81c48a83c7ab06b45437a7e1f2a9ae0ea2bc897510c4e26": (119, 150),
    "c1662796acbc1406540328a0d511f9298df37f92a88453f4c39f66c5099a1a0b": (30, 59),
    "c17d9da219ed05c02445e02e5f2af91cd1a33e4529554a6781ae3b848d715035": (136, 162),
    "c770f818392e68d0d3379c77c90f50118415674d402fda46ce8b12e12dfe18f0": (35, 52),
    "cb658e0810c5e425f3ad1e5c969c23cd5c76c922fd39418210adfe02ae824b42": (96, 152),
    "ce01840e34c204345405fab03960ecbe6dab5be1cb063dd8e82ebe5eb42bba62": (105, 125),
    "cf0194b5ff3a4a5b163da61f537308e2ad6abf8ec8a34f3d82bb50f79cab0212": (19, 81),
    "d40d5558e101659dcb78cd3e42288194bf9b6b407be129fd45a72829ab8dce56": (42, 92),
    "d42571285308421c858dbcdb0992ad03339c3b7806724ca8e77a53005fb44fb4": (51, 92),
    "d6388a45095243f48aec9213b8373c68fe95ecd1d99113fd6d36177ce24f3418": (30, 51),
    "d6f1732d1a4436c8069636ff47c0c60d57212c3491a4c9199f726447bb9041c7": (31, 48),
    "db2dd01cfbf296f8ee6052cc58098ffc69573fa7f6626bc4ce673f7108c865d9": (99, 129),
    "dbd6cf8945cf8a19f7616eff70db4f1d7228adbc5df5a5433294d458833a6a40": (43, 69),
    "e0ce744acb8215af3f45cbaac43f5153963be7ead05ceca192d42829dd028b58": (20, 73),
    "e119e69ee8c1f5c3d691f9dd991508930018602034a8c9fd7344846affb4592e": (26, 53),
    "e12f0b2e085f8d1ceda63f95e241081d33aade28faa562e86d0f578107dde1c3": (63, 89),
    "e4f2005d37911d928451cc10f9023356677e9621f285b510abd59949be7b828b": (47, 94),
    "e9a28d7e16b0d64b5d9a097f146cbd4b70d224bd88ca65608e49e8772e85e633": (225, 249),
    "ebbfde3bdd78b413f8610e5a72bcc6e922c3dcd2f04d60f76a702e9f46b25902": (87, 122),
    "ef5651eaffd76613036920773aab82a48e1c153a595aba13082a919e37d9a94a": (135, 200),
    "f048bdf7df0a7909f3d82b339e71421999520827b1397a926762638532793855": (84, 113),
    "f87e67bad25aed4a358b01c36bac3f75c678b01bad2beeb0f756c0491ab67df2": (109, 134),
    "fc059440cd97dfea81c4a249ced323ed297adc49f5641d292a1aff75e1cc3111": (55, 76),
    "fd678416eed32ff2f39d3b4ef0040429ae433772488f67e0de4c15766284e0f2": (123, 180),
    "fee6988e64f333efeb3368c3b10ff93c05c078e090adfbd10453e385bfcc74da": (30, 46),
    "324f99c4f0e8d6ecea3e392ddf0feca5a9ea5915c8981ec4a87a4bd4e4f3b5c2": (26, 47),
    "35ef3b5cd8093aa60e27618039651739553ac1d859b47d1ccfbf0f9dda9c5f5e": (124, 140),
    "4c726be49ce7819f08a2090f14992abdec3a3bf66209a9b49d71c9ba05bcb1a5": (126, 138),
    "6a864c13d441f7aa78f5728959c1a76fb976dfbd603a020904903cb63676da62": (76, 89),
    "6e7cb8749c2132cee99bbda16f3384f17c1aced089bb87f4d14b6fa0b6507a8b": (22, 58),
    "7614bf5287cd501723b71949fb635e93d8f80a17634b9dcf8108fd498284d2a8": (27, 44),
    "80cccd63397dc2f1b0f49fe944590cd21a6ddb6a0dcd9624b8ef76a95e3faf32": (37, 62),
    "899ea0a8936d6f9517c2c82b5dc095d59c6ae9e70d46508f3b0eeff91c3b11ce": (28, 68),
    "9fb9099133302dc799e4508b18cda9987cf265c8418518d19a121a57f3aa0f2a": (22, 48),
    "a905eee09cae22c29e3c7d8f049304f4fdd403a505a197a94648be05c93f01c4": (52, 81),
    "ae518ebe28a27a644bf9062f04cbef8c7a8545e43847d585cdf0aaf7ffc09951": (14, 50),
    "aece621720d0249e277fb03b57e59a7e545ef295787a1aad74f7ca25a964839c": (29, 39),
    "b8ca0b5719da5e6f07729d628288c608e4392c4363e9048bf0677644aec897e5": (81, 97),
    "c76517f6e2bbc1344f3c9a60f01a7abfc1f6970463c4aa85d27e30b6b755cdba": (73, 83),
    "c950cb816aee71e979201663728edeb796c0841bc5d6fb335259e6d35c24dd4a": (121, 131),
    "d6d64eb715ac0bb40954451360dd623190b48b5752bb378288100a004058f62a": (112, 160),
    "e0881852638e272f3334e9112f49b954cb314914b923720434e74175a86ae061": (75, 87),
    "fe595ce8dbf672f30b643109b58a6619b7f9d46200792528c79dccbd0e87c9cd": (88, 105),
    "40d027cd7ec405f3396674061c1219ab11d601be18c3df77969a5d496943463a": (411, 430),
    "425a21f0e22f4e001a127c462991d53810afa9512c9c43b5b62aaaf9f753588f": (116, 145),
    "46e286af484fa0959c98212d50ab7e8a882356b51ce42ef6a0222308e3ea6333": (184, 195),
    "4ed05e765df9c0e2fd1551a421cded54bce302f74cd3d9345d1220b07ee598d1": (95, 120),
    "5cc6ecd42e9a10703f64af121017a54e657ba937ba6a7c826ee90bc9333fed99": (141, 179),
    "63c5282b3cf6e70416e8595fd48f2441377047ac74b944b866772235319c048d": (330, 381),
    "8629a5fc502a806cc4db22edd5854a3e019a19cdeb8d556e1694e03b8c992488": (69, 117),
    "9c902ef3fa7cf411b6a793300acbec7c4ba0f0c02e231aefa367fb8ed1d9c584": (119, 145),
    "aa40d5280ae078a03aefc4a5e0d447f3d364c48868c80323f83d41e903b74564": (222, 251),
    "b22cc382fe1681287b00c90c51478e9d5b67df5126ef567350ad0f866be289ef": (103, 131),
    "bb62be94051193540d09b6a885594569315d09c46e8a13e1ab323da82f95ad0e": (252, 289),
    "bbe16fa3262d39f0dcb0b0aa947a0a205062a49bf61247a5b03b90049164cdee": (57, 107),
    "bca035d97a816b79e3b9aa0676e032191128cb7a67ed38f941e9b75d8b5df7bf": (90, 99),
    "bd95fa20ea288d21ad6e34c1644c1378323c74f98f456590d75d5f9eb58cd567": (64, 109),
    "c31e341d386587a7c99f8ce7c71eed664cca63ffd1f4147fc0037742ebd151a0": (39, 63),
    "cd703d64f2f73143fe02c46b72903c19fb625200221540620f4a22e25ed34e84": (92, 125),
    "d2e39e26fbfb97c5f875b13b1894f170dc13763ed8027bf716206d500b215d2b": (85, 115),
    "e8035ad6ce976c938e9c95809f48300ab5d68ad1c9f49c02ae35d54c504d16a4": (44, 98),
    "e9a15ef65af804056debf77a308d4218cfa81710b31ac1c4334e78d2075b9911": (126, 143),
    "fc7cd59360d55aec395f1b783ff5c224316f3d99c2065e38185da83c407f15d7": (119, 147),
}


def _reviewed_excerpt(src):
    bounds = _REVIEWED_EXCERPTS.get(hashlib.sha256(src.encode()).hexdigest())
    if bounds is None:
        return src
    start, end = bounds
    return src[start:end]


def regional_coop_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    src=_visible_provision(src)
    src=_reviewed_excerpt(src)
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
    # 条文补录40201 起
    ["农机防护装置的禁止行为", "禁止改装、拆卸农业机械安全防护装置，禁止使用失效的农业机械安全防护装置。", "modified removed used failed", "modified || removed || (used && failed)", "只判断改装、拆卸或使用失效装置", ["0011", "0100", "1000"], ["0000", "0001", "0010"]],
    ["城乡供水设备管网投用前提", "用于城乡供水的新设备、新管网或者经改造的原有设备、管网，应当进行清洗、消毒，经具备法定资质的水质检测机构检验水质合格后，方可投入使用。", "newSupply renovated cleaned disinfected qualifiedLab waterPassed", "(newSupply || renovated) && cleaned && disinfected && qualifiedLab && waterPassed", "针对城乡供水的新设或改造对象，须完成两项处理且有合资格机构的合格结论", ["011111", "101111"], ["001111", "010111", "011011", "011101", "011110"]],
    ["非豁免广告禁用内容", "除医疗、药品、医疗器械广告外，食品、保健用品、消毒产品、化妆品、美容美体服务等其他任何广告不得涉及疾病治疗功能，并不得使用医疗用语或者易使推销的商品与药品、医疗器械相混淆的用语。", "medicalAd drugAd deviceAd claimsTreatment medicalTerms confusingTerms", "!medicalAd && !drugAd && !deviceAd && (claimsTreatment || medicalTerms || confusingTerms)", "判断本条的内容禁令是否命中，排除三类广告", ["000001", "000010", "000100"], ["100001", "010001", "001001", "000000"]],
    ["农村老年人的集资收费豁免", "农村老年人除缴纳国家规定的税款外，不承担社会性集资收费。", "rural elderly socialLevy statutoryTax", "rural && elderly && socialLevy && !statutoryTax", "只对应社会性集资收费豁免，不免除国家规定税款", ["1110"], ["0110", "1010", "1100", "1111"]],
    ["森林消防车辆通行费免收", "交通等有关单位对执行预防和扑救森林火灾任务的森林消防专用车辆、专用电台免征（收）车辆购置税、车辆通行费、无线电通讯频率占用费等有关税费。", "dedicatedForestFireVehicle preventionDuty suppressionDuty toll", "dedicatedForestFireVehicle && (preventionDuty || suppressionDuty) && toll", "仅核对执行两类任务的专用车辆通行费", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["一般湿地的归类", "湿地按照其生态区位、面积及维护生态系统功能、生物多样性的重要程度，划分为重要湿地和一般湿地。重要湿地包括国家重要湿地和省级重要湿地，重要湿地以外的湿地为一般湿地。", "wetland nationalImportant provincialImportant", "wetland && !nationalImportant && !provincialImportant", "以国家和省级重要湿地认定结果为前提，核对一般湿地归类", ["100"], ["000", "110", "101"]],
    ["行政许可申请身份凭证", "申请人申请办理行政许可事项时,除可以使用居民身份证、户口簿、社会信用代码证等法定证件外,还可以使用一体化政务服务平台生物识别技术形成的认证结果。", "licenseApplication statutoryCredential platformBiometricResult", "licenseApplication && (statutoryCredential || platformBiometricResult)", "仅判定申请许可时可采用的两种凭证途径，认证结果须来自一体化政务平台", ["101", "110"], ["001", "100"]],
    ["培训机构的课程安排", "负责培训国家工作人员的各类教育机构，应当将国防教育纳入培训计划，设置适当的国防教育课程。", "trainsStateStaff includedInPlan appropriateCourse", "trainsStateStaff && includedInPlan && appropriateCourse", "以负责国家工作人员培训为范围，核对计划及适当课程两项均落实", ["111"], ["011", "101", "110"]],
    ["制定发展计划时的照顾义务", "散居少数民族人口较多地方的人民政府，在制定国民经济和社会发展计划的时候，要充分照顾散居少数民族的特点和需要。", "manyScatteredMinorities localGovernment draftingDevelopmentPlan", "manyScatteredMinorities && localGovernment && draftingDevelopmentPlan", "核对充分照顾散居少数民族特点和需要的义务何时适用", ["111"], ["011", "101", "110"]],
    ["公众聚集场所重新申请条件", "经消防安全检查合格投入使用、营业的公众聚集场所，变更场所名称、地址、消防安全责任人、使用性质的或者扩建、改建、装修的，应当重新申请消防安全检查。", "previouslyApprovedAndOpen nameChanged addressChanged responsibleChanged useChanged expanded remodeled decorated", "previouslyApprovedAndOpen && (nameChanged || addressChanged || responsibleChanged || useChanged || expanded || remodeled || decorated)", "限已通过检查投入使用或营业的公众聚集场所，命中任一变化即须重新申请", ["10000001", "10000010", "10000100", "10001000", "10010000", "10100000", "11000000"], ["00000001", "10000000"]],
    ["引黄工程保护范围的界定", "在工程管理范围以外，为保障引黄工程安全运行和正常的维护工作所需要的土地，属于工程保护范围。", "outsideManagement neededForSafeOperationAndMaintenance", "outsideManagement && neededForSafeOperationAndMaintenance", "仅处理首句管理范围外土地的保护归属，不计算具体边界", ["11"], ["01", "10"]],
    ["单独划分选区的一般情形", "居住比较集中、人口较多的少数民族，一般单独划分选区；", "concentrated largePopulation", "concentrated && largePopulation", "仅指有关少数民族的通常单划情形，不据此强制划分", ["11"], ["01", "10"]],
    ["应急车道行驶停车禁令", "高速公路设有应急车道的，除应急救援车辆外，其他车辆非因紧急情况不得在应急车道行驶或者停车。", "hasEmergencyLane rescueVehicle emergency drivingOnLane parkedOnLane", "hasEmergencyLane && !rescueVehicle && !emergency && (drivingOnLane || parkedOnLane)", "限高速公路应急车道，救援车辆和紧急情况不计入本分支", ["10001", "10010"], ["00001", "11001", "10101", "10000"]],
    ["消防车辆通行费豁免", "国家综合性消防救援队、专职消防队的消防车在执行火灾扑救或者应急救援任务的往返途中，免收车辆通行费。", "nationalRescueTeam fullTimeBrigade fireTruck firefighting rescue outwardOrReturn", "(nationalRescueTeam || fullTimeBrigade) && fireTruck && (firefighting || rescue) && outwardOrReturn", "仅判断两类队伍消防车执行指定任务往返途中的免收条件", ["011011", "011101", "101011", "101101"], ["001011", "010011", "011001", "011010"]],
    ["合同确定申请人的勘查类型", "勘查出资人为探矿权申请人。国家和地方人民政府出资勘查的，被委托勘查的单位为探矿权申请人。合作勘查或部分使用地方留成的矿产资源补偿费勘查的，合同约定的单位为探矿权申请人。", "cooperative partlyUsesLocalRetainedFee", "cooperative || partlyUsesLocalRetainedFee", "仅判断适用合同约定单位为探矿权申请人的两种情形，其他出资方式另计", ["01", "10"], ["00"]],
    ["预防职务犯罪的重点对象", "预防职务犯罪工作的重点对象是担任领导职务的国家工作人员和重要领域、关键环节以及易发、多发职务犯罪岗位的国家工作人员。", "stateStaff leadership importantArea keyLink pronePost frequentPost", "stateStaff && (leadership || importantArea || keyLink || pronePost || frequentPost)", "每一类均以国家工作人员身份为前提", ["100001", "100010", "100100", "101000", "110000"], ["000001", "100000"]],
    ["农村牧区公益建设项目配套取消", "国家和自治区在农村牧区贫困地区安排的公益性建设项目，取消旗县级以下以及国家确定的集中连片特困地区盟市配套资金。", "national regional poorRuralPastoralArea publicProject belowBannerCounty designatedContiguousPrefecture", "(national || regional) && poorRuralPastoralArea && publicProject && (belowBannerCounty || designatedContiguousPrefecture)", "盟市一支须属于国家确定的集中连片特困地区，另一支按原文旗县级以下口径给定", ["011101", "011110", "101101", "101110"], ["001101", "010101", "011001", "011100"]],
    ["更换机动车发动机的参数限制", "机动车更换发动机只能更换同型号或者同功率、同排量的，更换车身或者车架只能更换同型号的。", "sameModel samePower sameDisplacement", "sameModel || (samePower && sameDisplacement)", "仅核对发动机更换的两种替代条件，车身及车架未纳入", ["011", "100"], ["000", "001", "010"]],
    ["沙化土地治理义务", "使用土地的单位和个人，有防止该土地沙化的义务。使用已经沙化的土地的单位和个人，有治理该沙化土地的义务。", "landUser alreadyDesertified", "landUser && alreadyDesertified", "使用者指使用该地的单位或个人，第二句治理义务与一般预防义务分开", ["11"], ["01", "10"]],
    ["对科技工作者合法权益的保障", "充分发挥科学技术工作者的作用。尊重科学技术工作者及其劳动，改善他们的工作和生活条件，保障他们的合法权益不受侵犯。", "respectWorkerAndWork improveLifeAndWork protectRights", "respectWorkerAndWork && improveLifeAndWork && protectRights", "限原条第二句三项并列要求是否同时落实", ["111"], ["011", "101", "110"]],
    # 条文补录40501 起
    ["实验区采收芦苇的时间合规", "在实验区采收芦苇须在保护局规定的时间内进行。", "experimentalZone harvestReeds withinBureauPeriod", "experimentalZone && harvestReeds && withinBureauPeriod", "判断该区芦苇采收是否在保护局指定期间", ["111"], ["011", "101", "110"]],
    ["四荒开发经营前的评估", "\"四荒\"开发经营前，应当由集体经济组织委托具有资质的评估机构对\"四荒\"进行资产评估。", "beforeDevelopment collectiveCommissioned qualifiedEvaluator assetsValued", "beforeDevelopment && collectiveCommissioned && qualifiedEvaluator && assetsValued", "核对开发前集体委托具备资质机构完成资产评估", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["承包合同争议不再受理", "人民法院已受理的承包合同纠纷，承包合同管理机关不再受理。", "contractDispute courtAccepted", "contractDispute && courtAccepted", "限承包合同管理机关不再受理的条件", ["11"], ["01", "10"]],
    ["建设工程规划核实前清理义务", "建设工程规划许可证和乡村建设规划许可证中规定应当拆除的原有建筑物、构筑物和其他因施工需要临时搭建的设施，建设单位或者个人应当在建设工程规划核实前予以拆除并清理场地。", "permitRequiresRemoval temporaryForConstruction removed siteCleared beforeVerification", "(permitRequiresRemoval || temporaryForConstruction) && removed && siteCleared && beforeVerification", "限许可明定拆除的原建筑构筑物或施工临时设施，须在核实前拆除并清场", ["01111", "10111"], ["00111", "01011", "01101", "01110"]],
    ["平时开发利用收入优惠", "平时开发利用人民防空工程和设备、设施，其收入用于防空建设的，享受国家和省的有关优惠政策。", "peacetimeUse incomeAppliedToCivilDefense", "peacetimeUse && incomeAppliedToCivilDefense", "适用国家和省有关优惠政策的条件，仅处理本条所列工程、设备和设施", ["11"], ["01", "10"]],
    ["少数民族教研机构设置范围", "省、市（州）教育学院以及实行\"双语教学\"的少数民族学校所在的县（市、区）教师进修学校，应当有少数民族教研机构，加强少数民族教研工作。", "provincialCollege prefectureCollege countyTrainingSchool bilingualMinoritySchoolInCounty", "provincialCollege || prefectureCollege || (countyTrainingSchool && bilingualMinoritySchoolInCounty)", "前两类为教育学院，末类是相应学校所在地的县级教师进修学校", ["0011", "0100", "1000"], ["0000", "0001", "0010"]],
    ["远湖区堆放废弃物的限制", "在远湖区内堆放工业废渣及其他有毒有害废弃物，必须采取有效的防渗、防溢措施，否则不准堆放。", "farLakeZone industrialSlag otherToxicWaste seepageControl overflowControl", "farLakeZone && (industrialSlag || otherToxicWaste) && (!seepageControl || !overflowControl)", "只判断两类废弃物堆放时任一有效措施缺失的禁止分支", ["10100", "11000"], ["00100", "10000", "10111"]],
    ["未达统计指标时的预防义务", "林业有害生物虽未达到发生统计指标，但种群密度处于上升趋势的，应当采取生物、人工、物理等措施进行预防。", "belowOccurrenceThreshold populationRising", "belowOccurrenceThreshold && populationRising", "仅判断森林管理中两项外部统计事实同时满足时的预防义务，不推导技术措施", ["11"], ["01", "10"]],
    ["森林经营中优先清除的对象", "森林经营过程中，应当优先清除遭受林业有害生物严重危害的林木及枯死木，及时清除遭受过火、风倒风折、水淹、干旱等灾害不能恢复正常生长的林木，防止林业有害生物滋生蔓延。", "severelyDamagedByPest deadTree", "severelyDamagedByPest || deadTree", "仅译优先清除的两类树木，不含其他灾害清除期限", ["01", "10"], ["00"]],
    ["学校资产损失追责条件", "凡学校领导和负责管理人员由于玩忽职守，致使学校校园、校舍受到损失者，视其情节轻重，追究其行政或刑事责任。", "schoolLeader responsibleManager neglect causedCampusOrBuildingLoss", "(schoolLeader || responsibleManager) && neglect && causedCampusOrBuildingLoss", "仅核对因玩忽职守导致损失的追责条件，不选择责任种类", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["经评定的奖励资格", "对认真执行本条例有显著成绩者，经评定可给予表扬和奖励。", "diligentImplementation outstandingResults evaluated", "diligentImplementation && outstandingResults && evaluated", "仅表示可表扬和奖励，不表示必然获得", ["111"], ["011", "101", "110"]],
    ["前往执行消防任务通行费豁免", "公安消防队、专职消防队、志愿消防队前往执行火灾扑救或者应急救援的车辆，收费公路和桥梁免收车辆通行费，免予超限超载检测。", "publicTeam dedicatedTeam volunteerTeam outbound firefighting rescue tollRoad bridge", "(publicTeam || dedicatedTeam || volunteerTeam) && outbound && (firefighting || rescue) && (tollRoad || bridge)", "限列明队伍车辆前往执行任务的方向，不含返程或其他收费", ["00110101", "00110110", "00111001", "00111010", "01010101", "01010110", "01011001", "01011010", "10010101", "10010110", "10011001", "10011010"], ["00010101", "00100101", "00110001", "00110100"]],
    ["新改扩供水项目的供水前提", "新建、改建、扩建水处理设备、设施、管网投产前，集中式供水单位或者二次供水单位应当严格冲洗、消毒，并经水质检测合格后方可供水。", "centralized secondary flushed disinfected waterPassed", "(centralized || secondary) && flushed && disinfected && waterPassed", "限新改扩水处理设备设施管网投产前，两类单位均须严格冲洗消毒且水质合格", ["01111", "10111"], ["00111", "01011", "01101", "01110"]],
    ["集中式供水定义的管网分支", "本条例下列用语的含义是:集中式供水:自水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式，包括自建设施供水。", "centralIntake pipeNetwork toUser toPublicPoint", "centralIntake && pipeNetwork && (toUser || toPublicPoint)", "只判断首句取水、输送及终点要件", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["陆生野生动物猎捕禁令", "禁止猎捕除害鼠以外的各种陆生野生动物，禁止珍稀濒危野生植物的开发利用，保护生物多样性。", "terrestrialWildlife harmfulRodent hunting", "terrestrialWildlife && !harmfulRodent && hunting", "排除害鼠仅指未命中本条禁令", ["101"], ["001", "111", "100"]],
    ["为禁止产销产品提供便利的情形", "知道或者应当知道属于《产品质量法》和本条例规定禁止生产、销售的产品而为其提供运输、保管、仓储等便利条件的，或者为以假充真的产品提供制假生产技术的，没收全部运输、保管、仓储或者提供造假生产技术的收入，并处违法收入50％以上3倍以下的罚款。", "knows shouldKnow prohibitedProduct transport custody warehousing", "(knows || shouldKnow) && prohibitedProduct && (transport || custody || warehousing)", "仅译首类行为，不处理处罚及制假技术分支", ["011001", "011010", "011100", "101001", "101010", "101100"], ["001001", "010001", "011000"]],
    ["招投标发包方式的排除条件", "发包方式除按政策规定已经承包给农户的耕地外，可采用招标、投标的形式进行。", "farmland alreadyContractedToHouseholds underPolicy", "farmland && alreadyContractedToHouseholds && underPolicy", "判断是否命中除外范围", ["111"], ["011", "101", "110"]],
    ["承包合同未履行的第一类情形", "承包方未履行承包合同义务，有下列行为之一的，根据情节轻重，发包方有权对承包方进行批评教育，索赔经济损失，直至收回发包项目:\\（一）对承包资源进行破坏性、掠夺性生产或放弃经营的;\\（二）对承包的生产设备、设施、机具和其它生产资料，使用管理不当，造成损坏或丢失的;\\（三）对承包的耕地未按承包合同规定投入，造成土地肥力下降或荒芜的;\\（四）有能力按承包合同规定交纳承包款和产品而拒不交纳的;\\（五）擅自转包承包项目给发包方造成损失的。", "unfulfilled destructive predatory abandoned", "unfulfilled && (destructive || predatory || abandoned)", "仅适用于承包资源的破坏性或掠夺性生产或放弃经营，不预定处理结果", ["1001", "1010", "1100"], ["0001", "1000"]],
    ["确定工作联系人的单位范围", "除机关、人民团体、重点企业事业组织外的单位，应当根据国家安全机关的要求，确定工作联系人，配合国家安全机关工作。", "agency peoplesGroup keyEnterpriseOrInstitution stateAuthorityRequires", "!agency && !peoplesGroup && !keyEnterpriseOrInstitution && stateAuthorityRequires", "只按本条所列排除项及机关要求判断", ["0001"], ["1001", "0101", "0011", "0000"]],
    ["先进个人可评选的首项条件", "凡符合下列条件之一的个人可评为国防教育先进个人:\\（一）热爱国防教育事业，认真履行职责，在国防教育中做出显著成绩的;\\（二）积极研究探索，提出合理化建设，对国防教育工作做出突出贡献的;\\（三）模范执行有关法律、法规，自觉履行国防义务，为国防建设做出突出成绩的;\\（四）在其他方面对国防教育做出突出贡献的。", "lovesEducation performsDuties outstandingResults", "lovesEducation && performsDuties && outstandingResults", "限国防教育工作第一项可评选条件，其他项不作判断", ["111"], ["011", "101", "110"]],
    ["恢复供气的必要条件", "管道燃气经营企业根据燃气安全事故应急预案暂停向事故涉及区域供气的，在查明事故原因、消除事故隐患，并达到安全供气条件后，方可恢复供气。", "causeEstablished hazardEliminated safeSupplyReady", "causeEstablished && hazardEliminated && safeSupplyReady", "仅限依预案向事故涉及区域暂停供气后，核对恢复所需三项事实", ["111"], ["011", "101", "110"]],
    ["技术出让方银行提取奖酬金的凭证", "技术出让方持技术合同登记机构认定登记的技术合同和现金审批单及结算凭证到银行提取技术贸易奖酬金现金。", "recognizedRegisteredContract cashApproval settlementVoucher", "recognizedRegisteredContract && cashApproval && settlementVoucher", "仅核对首句出让方材料，不处理受让方", ["111"], ["011", "101", "110"]],
    ["本条例优先适用的条件", "省内其他有关文物保护管理的规定，凡与本条例有抵触的以本条例为准。", "otherInProvince heritageManagement conflictsWithThis", "otherInProvince && heritageManagement && conflictsWithThis", "仅限省内其他文物保护管理规定与本条例抵触", ["111"], ["011", "101", "110"]],
    ["机动车一方不担责的分支", "驾驶非机动车与处于合法停放状态的机动车发生道路交通事故，机动车一方不承担赔偿责任。", "nonMotoristDriving roadAccidentWithMotorVehicle legallyParkedMotorVehicle", "nonMotoristDriving && roadAccidentWithMotorVehicle && legallyParkedMotorVehicle", "判断本条所列道路交通事故的机动车方赔偿责任豁免", ["111"], ["011", "101", "110"]],
    ["野生药材保护区的禁止分支", "野生药材资源保护区实行谁管护、谁受益的原则，禁止他人擅自进入野生药材资源保护区采集、猎捕野生药材物种。", "otherPerson unauthorizedEntry collectWildMedicinal huntWildMedicinal", "otherPerson && unauthorizedEntry && (collectWildMedicinal || huntWildMedicinal)", "限他人擅入保护区采集或猎捕野生药材物种", ["1101", "1110"], ["0101", "1001", "1100"]],
    # 条文补录40901 起
    ["农作物害虫天敌的保护", "禁止非法猎捕、收购、运输和销售农作物害虫天敌（人工饲养的除外），并保护其栖息、繁殖场所。", "artificiallyRaised unlawful capture purchase transport sell", "!artificiallyRaised && unlawful && (capture || purchase || transport || sell)", "限农作物害虫天敌，排除人工饲养者；违法性由外部确认", ["010001", "010010", "010100", "011000"], ["110001", "000001", "010000"]],
    ["航道运输禁令", "禁止在引江济淮工程航道内运输国家规定禁止通过内河水域运输的剧毒化学品以及其他危险化学品。", "inDiversionChannel transport nationalInlandBan highlyToxicChemical otherHazardousChemical", "inDiversionChannel && transport && nationalInlandBan && (highlyToxicChemical || otherHazardousChemical)", "限引江济淮工程航道及国家规定禁止通过内河水域运输的品类", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["内河湖泊禁运", "禁止利用内河、湖泊运输剧毒化学品和国家禁止通过内河运输的其他危险化学品。", "inlandRiver lake highlyToxicChemical otherHazardousChemical nationalInlandBan", "(inlandRiver || lake) && (highlyToxicChemical || (otherHazardousChemical && nationalInlandBan))", "限所列水域运输情形，区分剧毒化学品和国家禁止内河运输的其他危险化学品", ["01011", "01100", "10011", "10100"], ["00100", "01000", "01001", "01010"]],
    ["快递条款的延伸适用", "本条例对快递企业的规定，适用于经营快递业务的邮政企业。", "postalEnterprise operatesExpressBusiness", "postalEnterprise && operatesExpressBusiness", "仅判断邮政企业是否适用本条例关于快递企业的规定", ["11"], ["01", "10"]],
    ["资源保护奖励触发", "对繁殖保护大黄鱼资源有显著贡献，或使大黄鱼资源免受重大损失的，管理站应给予表彰或奖励。", "significantContribution avertedMajorLoss", "significantContribution || avertedMajorLoss", "两项分别针对大黄鱼繁殖保护和避免其资源重大损失，任一成立则管理站应表彰或奖励", ["01", "10"], ["00"]],
    ["六十条公布前用地的归属", "1962年9月《农村人民公社工作条例修正草案》（以下简称《六十条》）公布以前，全民所有制单位、城市集体所有制单位使用的土地，属于国家所有。", "beforePublication stateUnit urbanCollectiveUnit usedLand", "beforePublication && (stateUnit || urbanCollectiveUnit) && usedLand", "外部按原文指定公布节点确认此前使用，判断本条的国家所有分支", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["清查处理后用地的归属", "1982年5月《国家建设征用土地条例》公布时起至1987年《中华人民共和国土地管理法》施行时止，全民所有制单位、城市集体所有制单位违反规定使用的农民集体土地，依照有关规定进行了清查处理后仍由全民所有制单位、城市集体所有制单位使用的，属于国家所有。", "inStatutoryPeriod collectiveLand irregularUse reviewed stillUsedByListedUnit", "inStatutoryPeriod && collectiveLand && irregularUse && reviewed && stillUsedByListedUnit", "限原文两类单位在两节点间违规用地、依规定清查处理后仍由所列单位使用的国家所有分支", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["中央苏区革命文物认定", "第二次国内革命战争时期中央苏区县内，具有重要纪念意义、教育意义或者史料价值的重要革命史迹、代表性建筑和文献、实物等，列为中央苏区革命文物予以保护。", "specifiedPeriodAndCounty listedHeritage commemorative educational historical", "specifiedPeriodAndCounty && listedHeritage && (commemorative || educational || historical)", "限原文时期、地区及文物对象，价值输入均达到原文重要性要求", ["11001", "11010", "11100"], ["01001", "10001", "11000"]],
    ["林木林地争议依据的排除", "土地改革前的林木林地权属凭证和自然资源调查界线，以及各类地图中的省、县、乡、村界线，不作为处理林木林地权属争议的依据。但行政界线勘定时，依法调整并达成协议的林木林地权属界线除外。", "oldTitleEvidence surveyBoundary mapBoundary lawfulAgreedAdjustment", "(oldTitleEvidence || surveyBoundary || mapBoundary) && !lawfulAgreedAdjustment", "按首句指定时期与资料类别取值，末项指行政勘界时依法调整并达成协议的权属界线", ["0010", "0100", "1000"], ["0000", "0011"]],
    ["省水行政主管部门管辖", "县（市、区）水行政主管部门管辖本行政区域内的水事违法案件。设区的市水行政主管部门管辖跨县（市、区）的水事违法案件和在本行政区域内有重大影响的水事违法案件。省水行政主管部门管辖跨设区的市的水事违法案件和在全省范围内有重大影响的水事违法案件。", "waterViolation crossPrefecture majorProvinceImpact", "waterViolation && (crossPrefecture || majorProvinceImpact)", "仅判断省级管辖分支", ["101", "110"], ["001", "100"]],
    ["投票结束后补投禁令", "投票结束后，缺席的代表或者选民不能再行投票。", "votingClosed absent representative voter", "votingClosed && absent && (representative || voter)", "限原投票时缺席的代表或者选民", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["规划核实前的清理要求", "在建设工程规划许可证中规定应当予以拆除的原有建筑物、构筑物和临时搭建的工程，建设单位或者个人应当在建设工程规划条件核实前予以拆除并清理场地。", "permitSpecifiesRemoval coveredStructure demolished siteCleared beforeVerification", "permitSpecifiesRemoval && coveredStructure && demolished && siteCleared && beforeVerification", "限建设工程规划许可要求拆除的原建筑构筑物及临时工程", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["宗教场所门票收入的免税分支", "宗教活动场所自用的房产和土地，免征房产税、城镇土地使用税；宗教活动场所举办文化、宗教活动的门票收入，免征营业税。", "religiousVenue ticketIncome culturalEvent religiousEvent", "religiousVenue && ticketIncome && (culturalEvent || religiousEvent)", "仅判断原文第二分支的营业税免征，不对现行税种作推定", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["水产品加工储运禁用材料", "禁止将国家禁用或者不符合质量标准的保鲜剂、防腐剂、添加剂等材料用于水产品加工、储存和运输，禁止含有有毒、有害物质等不符合质量安全标准的水产品上市销售。", "processing storage transport listedMaterial nationallyBanned substandard", "(processing || storage || transport) && listedMaterial && (nationallyBanned || substandard)", "限保鲜剂防腐剂添加剂等材料，禁用与质量不合格是独立条件", ["001101", "001110", "010101", "010110", "100101", "100110"], ["000101", "001001", "001100"]],
    ["探亲待遇的时间条件", "不能利用公休假日与家属团聚在家居住一夜和休息半个白天的职工，应享受《探亲规定》待遇。", "employee holidayFamilyReunion nightAtHome halfDayRest", "employee && !(holidayFamilyReunion && nightAtHome && halfDayRest)", "三项指同一次公休假日内能共同实现的条件，核对不能全部满足的分支", ["1000"], ["0000", "1111"]],
    ["商品房总价不变分支", "按照套内建筑面积或者按套计价的，商品房买卖合同中载明的套内建筑面积与交付使用面积误差在国家规定的施工误差和面积测量误差以内的，商品房总价款不变。", "byInteriorArea byUnit withinConstructionTolerance withinSurveyTolerance", "(byInteriorArea || byUnit) && withinConstructionTolerance && withinSurveyTolerance", "限合同载明套内面积与交付面积之差同时符合两项国家误差范围", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["房屋登记簿优先分支", "被征收房屋的建筑面积和用途，以房屋权属证书和房屋登记簿的记载为准。房屋权属证书与房屋登记簿记载不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。", "recordsConflict registerErrorProved", "recordsConflict && !registerErrorProved", "限征收房屋面积与用途，权属证书与登记簿记载不一致且无证据证明登记簿确有错误", ["10"], ["00", "11"]],
    ["购药来源合规分支", "用药人应当从药品上市许可持有人或者具有相应药品生产、经营资格的企业购进药品，但购进没有实施审批管理的中药材除外。", "unregulatedHerbs marketingHolder qualifiedProducer qualifiedDistributor", "!unregulatedHerbs && (marketingHolder || qualifiedProducer || qualifiedDistributor)", "限非除外中药材的购药事项，许可持有人或具有相应资格的企业", ["0001", "0010", "0100"], ["1001", "0000"]],
    ["保税港区产品免税", "保税港区企业生产的供区内销售或者运往境外的产品，免征相应的增值税和消费税。", "producedByZoneEnterprise inZoneSales sentOverseas", "producedByZoneEnterprise && (inZoneSales || sentOverseas)", "相应增值税与消费税免征用途分支", ["101", "110"], ["001", "100"]],
    ["省医学科学院创新免责", "省医学科学院相关人员在推进管理创新、基础医学研究、临床应用转化和产业发展等活动中，创新探索，出现失误偏差，未能实现预期目标，但符合下列条件的，应当免除相关责任：（一）符合国家和本省战略方向、发展规划；（二）决策程序符合规定；（三）勤勉尽责、未牟取非法利益；（四）未违反法律、法规规定。", "eligibleWorkerAndActivity innovationError missedGoal alignedWithStrategiesAndPlans properProcedure diligent illicitGain legalViolation", "eligibleWorkerAndActivity && innovationError && missedGoal && alignedWithStrategiesAndPlans && properProcedure && diligent && !illicitGain && !legalViolation", "限所列人员及创新活动，战略与规划同时核对国家和本省标准，全部条件共同满足", ["11111100"], ["01111100", "10111100", "11011100", "11101100", "11110100", "11111000", "11111110", "11111101"]],
    ["亲属娱乐活动不以赌博追究", "家庭成员、亲属之间娱乐中带有少量财物输赢的活动，不以赌博追究。", "familyMembers relatives entertainment smallStake", "(familyMembers || relatives) && entertainment && smallStake", "少量财物输赢由外部认定", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["承包经营权取得节点", "承包合同自成立之日起生效。承包方自承包合同生效时取得土地承包经营权。", "contractConcluded atOrAfterConclusion", "contractConcluded && atOrAfterConclusion", "仅在合同已经成立时核对自成立生效及取得承包经营权的起始边界，不断言后续存续", ["11"], ["01", "10"]],
    ["散居少数民族的定义", "散居少数民族是指居住在民族自治地方以外的少数民族和居住在民族自治地方但不是实行区域自治的少数民族。", "minority insideAutonomousArea isLocalAutonomousGroup", "minority && (!insideAutonomousArea || !isLocalAutonomousGroup)", "限少数民族成员，居住于自治地方内的还须不属于当地实行区域自治的民族", ["100"], ["000", "111"]],
    ["整治关闭搬迁的补偿分支", "畜禽养殖场因国土空间规划调整以及划定禁止养殖区，或者因畜禽散养密集区域整治，确需关闭或者搬迁的，依法予以补偿。", "livestockFarm denseAreaRemediation closureNecessary relocationNecessary", "livestockFarm && denseAreaRemediation && (closureNecessary || relocationNecessary)", "仅译因散养密集区域整治确需关闭或搬迁的依法补偿条件", ["1101", "1110"], ["0101", "1001", "1100"]],
    # 条文补录41501 起
    ["学生欺凌认定的条件", "学生之间，一方蓄意或者恶意通过肢体、语言以及网络等手段实施欺压、侮辱，有下列行为并造成另一方人身伤害、财产损失或者精神损害的，应当认定为欺凌行为：（一）殴打、脚踢、掌掴、抓咬、推撞、拉扯等侵犯他人身体或者恐吓威胁他人；", "betweenStudents deliberate malicious bullyingOrInsult listedAction personalInjury propertyLoss mentalHarm", "betweenStudents && (deliberate || malicious) && bullyingOrInsult && listedAction && (personalInjury || propertyLoss || mentalHarm)", "列举行为类别由外部核实，损害须因该行为发生，仅核对总条件", ["10111001", "10111010", "10111100", "11011001", "11011010", "11011100"], ["00111001", "10011001", "10101001", "10110001", "10111000"]],
    ["保税区车辆出入", "机动车出入保税区，凭管委会签发的通行证件在指定的闸口出入，并接受海关检查。", "committeePass specifiedGate customsInspection", "committeePass && specifiedGate && customsInspection", "仅核对管委会通行证件和指定通道及接受检查三项", ["111"], ["011", "101", "110"]],
    ["保税区人员出入", "出入保税区人员，凭管委会准予使用的有效证件，在指定的闸口进出。", "approvedDocument valid specifiedGate", "approvedDocument && valid && specifiedGate", "凭证须获管委会准用并有效且经指定闸口进出", ["111"], ["011", "101", "110"]],
    ["预售款的定义要素", "商品房预售款是预购人依照合同的约定，预先支付给预售人，在商品房竣工验收交付使用前用作该商品房建设费用的款项。", "buyerPrepaidSeller perContract beforeAcceptanceAndDelivery constructionOfThisProperty", "buyerPrepaidSeller && perContract && beforeAcceptanceAndDelivery && constructionOfThisProperty", "核对相同商品房的付款双方、合同、使用时段和用途", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["养老保险欠费抵缴途径", "欠缴养老保险费、又没有能力补缴的单位，可用固定资产或实物变现抵缴。", "employer arrears cannotRepay realizedFixedAssets realizedGoods", "employer && arrears && cannotRepay && (realizedFixedAssets || realizedGoods)", "仅判断准许单位将资产变现抵缴的条件", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["开发区自用物品免税", "在开发区内企业工作或在开发区内居住的外籍人员和华侨及香港、澳门、台湾同胞携带自用的生活用品和交通工具，在合理数量内可免征关税和工商统一税。", "worksInZone livesInZone listedPerson personalUse householdGoods transport reasonableQuantity", "(worksInZone || livesInZone) && listedPerson && personalUse && (householdGoods || transport) && reasonableQuantity", "限列明外籍人员华侨及港澳台同胞，表示可免关税及工商统一税", ["0111011", "0111101", "1011011", "1011101"], ["0011011", "0101011", "0110011", "0111001", "0111010"]],
    ["纳入规划管理的范围", "城市规划区和人口疏散安置区域内自然形成的岩溶洞穴以及开采矿产资源后形成的山洞，符合人民防空需要的，应当纳入人民防空规划管理。", "urbanPlanArea resettlementArea naturalKarst postMiningCave meetsPlanningNeed", "(urbanPlanArea || resettlementArea) && (naturalKarst || postMiningCave) && meetsPlanningNeed", "本条列出的地域、来源与需求均由外部确认，仅判断纳入规划管理义务", ["01011", "01101", "10011", "10101"], ["00011", "01001", "01010"]],
    ["许可变更的书面程序", "主管机关认为按照申请的起止时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线。在决定许可时变更举行集会、游行、示威的时间、地点、路线的，应当在决定许可通知书上注明；在决定许可后变更的，应当及时将《集会游行示威变更通知书》送达其负责人。", "changedAtDecision notedInPermit changedLater noticeTimelyDelivered", "(changedAtDecision && notedInPermit) || (changedLater && noticeTimelyDelivered)", "限主管机关按首句合法变更的前提，按互斥时点判断注明或及时送达负责人", ["0011", "1100"], ["0100", "1000", "0001", "0010"]],
    ["现场变更的法定条件", "在集会、游行、示威过程中，遇有不可预料的情况不能按照许可的集会地点或者行进路线进行时，人民警察现场负责人有权改变集会地点、行进路线或者采取其他必要措施。", "unforeseeable cannotUseVenue cannotFollowRoute onSitePoliceLead", "unforeseeable && (cannotUseVenue || cannotFollowRoute) && onSitePoliceLead", "仅译有权调整的主体和适用条件", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["异地组织当地公民活动的分支", "公民在其居住地以外的城市发动、组织当地公民的集会、游行、示威的，公安机关有权予以拘留或者强行遣回原地。", "outsideResidenceCity localParticipants initiated organized listedAssembly", "outsideResidenceCity && localParticipants && (initiated || organized) && listedAssembly", "仅判断该条明列的适用条件，不推断具体处置", ["11011", "11101"], ["01011", "10011", "11001", "11010"]],
    ["核发收据的收费限制", "核发收据只能收取成本费，不能收取成本费以外的其他费用。", "receiptIssued extraCharge", "receiptIssued && !extraCharge", "只检查核发时不存在成本费之外的其他费用，未要求必收成本费", ["10"], ["00", "11"]],
    ["部分并入农场后的土地归属", "原农村集体经济组织中部分成员和土地并入国有农场，未并入场的原农村集体经济组织的土地，属于未并入场农民目前所在的农村集体经济组织的农民集体所有。", "partialMerger landNotMerged collectiveOfRemainingFarmers", "partialMerger && landNotMerged && collectiveOfRemainingFarmers", "限原集体部分成员和土地并入国有农场后的未并土地，核对未并农民目前所在组织的农民集体归属", ["111"], ["011", "101", "110"]],
    ["村镇建房国有土地使用权", "1982年2月13日《村镇建房用地管理条例》（以下简称《村镇条例》）实施以前，个人在村镇范围内用于建房连续使用至申请土地确权时的国有土地，对该使用者确定国有划拨土地使用权。", "beforeRule individual villageOrTown stateOwned forHousing continuousToApplication", "beforeRule && individual && villageOrTown && stateOwned && forHousing && continuousToApplication", "以村镇条例实施前开始使用且持续到确权申请为前提，判断确定国有划拨土地使用权的情形", ["111111"], ["011111", "101111", "110111", "111011", "111101", "111110"]],
    ["财政资金信息化项目管理", "全部或者部分使用财政性资金建设的信息化项目和制作或者获取的各类信息资源及其次生信息资源，分别按照政务部门信息化项目和政务信息资源进行管理。", "informationProject fullyFiscal partlyFiscal", "informationProject && (fullyFiscal || partlyFiscal)", "仅处理纳入政务部门信息化项目管理的第一类，信息资源另计", ["101", "110"], ["001", "100"]],
    ["核心保护区活动原则禁令", "生态保护红线内自然保护地核心保护区原则上禁止人为活动，经依法批准的科学研究观测、调查监测、生态修复等法律、法规和国家有关规定允许的活动除外。", "insideRedLine coreArea humanActivity lawfullyApproved allowedByRules", "insideRedLine && coreArea && humanActivity && !(lawfullyApproved && allowedByRules)", "限生态红线内自然保护地核心保护区，例外同时核对法定许可类别及依法批准", ["11100"], ["01100", "10100", "11000", "11111"]],
    ["城市供水管道投用条件", "新建、改建、扩建的城市供水管道，在投入使用或者与城市供水管网系统连接通水前，建设单位和城市供水企业应当进行清洗消毒，经具有法定资质的水质检测机构检测合格后，方可投入使用。", "newPipe altered expanded cleaned disinfected authorizedTestingBody testPassed", "(newPipe || altered || expanded) && cleaned && disinfected && authorizedTestingBody && testPassed", "新改扩城市供水管道按原文时间节点核对投入使用的必要条件", ["0011111", "0101111", "1001111"], ["0001111", "0010111", "0011011", "0011101", "0011110"]],
    ["非主要林木品种审定", "非主要林木品种按照自愿原则，依申请进行审定，参照主要林木品种审定有关规定执行。", "nonPrincipal voluntary applicationFiled", "nonPrincipal && voluntary && applicationFiled", "核对自愿依申请进入审定的分支，不判定结果", ["111"], ["011", "101", "110"]],
    ["游客损害园内财物的赔偿", "游客故意破坏园内设施和警示标志的，责令赔偿损失，造成他人人身及财产损害的，承担赔偿责任。", "visitor intentional damageToListedProperty", "visitor && intentional && damageToListedProperty", "限园内设施和警示标志的故意损坏，核对责令赔偿损失的分支", ["111"], ["011", "101", "110"]],
    ["未加施畜禽标识的禁令", "禁止屠宰、经营、运输应当加施而未加施畜禽标识的动物。", "markRequired marked slaughter trade transport", "markRequired && !marked && (slaughter || trade || transport)", "限依法应加施标识的动物", ["10001", "10010", "10100"], ["00001", "11001", "10000"]],
    ["饮用水水源保护分区与标准", "饮用水源一级保护区、二级保护区的水质，分别适用国家《地表水环境质量标准》的Ⅱ类、Ⅲ类标准。", "primaryZone classTwo secondaryZone classThree", "(primaryZone && classTwo) || (secondaryZone && classThree)", "分区与待核适用标准各自唯一，判断法定标准对应，不判断水质达标", ["0011", "1100"], ["0100", "1000", "0001", "0010"]],
    ["安全设施设计重大修改的同意", "矿山、金属冶炼建设项目或者用于生产、储存、装卸危险物品的建设项目实施过程中，安全设施设计需要作重大修改的，应当经原批准单位同意。", "listedProject duringImplementation majorDesignChange", "listedProject && duringImplementation && majorDesignChange", "须经原批准单位同意，建设项目属于原文列举类型由外部判定", ["111"], ["011", "101", "110"]],
    ["土地收益重点用途", "开发区土地收益中的省、市州、县级留成部分，除有专项规定用途外，重点用于开发区基础设施建设和土地开发整治。", "retainedShare designatedPurpose zoneInfrastructure landDevelopment", "retainedShare && !designatedPurpose && (zoneInfrastructure || landDevelopment)", "限开发区土地收益的省市州县级留成部分，排除专项规定用途", ["1001", "1010"], ["0001", "1101", "1000"]],
    ["告知承诺制推行条件", "能够通过事中事后监管达到行政许可条件且不会产生严重后果的行政许可事项,推行行政许可告知承诺制。", "conditionsReachableBySupervision seriousConsequences", "conditionsReachableBySupervision && !seriousConsequences", "限事中事后监管能够达到行政许可条件且不会产生严重后果的事项", ["10"], ["00", "11"]],
    ["绿化资金专户管理", "各项绿化资金，除财政拨款外，均纳入预算外资金管理，专户储存，专项用于绿化事业。", "greeningFunds fiscalAppropriation offBudget dedicatedAccount greeningOnly", "greeningFunds && !fiscalAppropriation && offBudget && dedicatedAccount && greeningOnly", "排除财政拨款后核对预算外管理专户储存和专用三项要求", ["10111"], ["00111", "11111", "10011", "10101", "10110"]],
    ["重点保护动物作为宠物的限制", "禁止将无专用标识或者无合法来源证明的国家重点保护野生动物，有重要生态、科学、社会价值的陆生野生动物，省重点保护野生动物，以及存在危害公共安全风险的猛兽、有毒野生动物作为宠物饲养。", "nationallyProtected specialMark lawfulOriginProof keptAsPet", "nationallyProtected && (!specialMark || !lawfulOriginProof) && keptAsPet", "仅译第一类动物，缺标识和缺合法来源证明任一即可", ["1001"], ["0001", "1111", "1000"]],
    ["本省有关法规冲突的适用", "本省的有关法规与本条例相抵触的，以本条例为准。", "provincialRule conflictsWithThis", "provincialRule && conflictsWithThis", "只处理本省有关法规抵触时优先适用本条例的明文分支", ["11"], ["01", "10"]],
    ["火灾后继续使用的条件", "发生过火灾的建（构）筑物在继续使用前，应当进行消防安全状况、消防设施、电气的评估、检测，符合消防安全要求的，方可继续使用。", "affectedBuilding evaluationDone testingDone fireRequirementsMet", "affectedBuilding && evaluationDone && testingDone && fireRequirementsMet", "限曾发生火灾的建筑构筑物，评估检测须涵盖原文所列项目", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["原有矿山安全规定的冲突", "自治区过去制定的有关矿山安全的法规、规章凡与本办法相抵触的，以本办法为准。", "priorRegionalRule mineSafety conflicts", "priorRegionalRule && mineSafety && conflicts", "仅判断自治区过去制定的矿山安全法规规章与本办法相抵触的分支", ["111"], ["011", "101", "110"]],
    ["出租人即时举报义务", "出租场地或设备者发现承租人生产、销售本条例禁止生产、销售的产品，应立即向主管部门或其他有关部门举报。", "venueLessor equipmentLessor discovered tenantProduces tenantSells prohibitedProduct", "(venueLessor || equipmentLessor) && discovered && (tenantProduces || tenantSells) && prohibitedProduct", "承租人行为与禁止产品相对应，命中则须立即向主管或其他有关部门举报", ["011011", "011101", "101011", "101101"], ["001011", "010011", "011001", "011010"]],
    ["黄河流域取水申请不予批准", "严格控制高耗水项目建设。在本省黄河流域列入高耗水产业准入负面清单和淘汰类高耗水产业目录的建设项目，取水申请不予批准。", "provincialYellowRiverBasin constructionProject listedOnBoth", "provincialYellowRiverBasin && constructionProject && listedOnBoth", "仅处理同时在准入负面清单与淘汰目录列名的项目，不推定仅列其一的情形", ["111"], ["011", "101", "110"]],
    ["未参加民兵组织的登记义务", "依法应当服兵役的公民，未参加民兵组织的，应当到户籍所在地的县（市、区）兵役机关指定的地点办理预备役登记。", "legallyRequiredService militiaMember", "legallyRequiredService && !militiaMember", "仅确认本条预备役登记的适用对象", ["10"], ["00", "11"]],
    ["广告内容限制的非例外分支", "除医疗、药品、医疗器械广告外，禁止其他任何广告涉及疾病治疗功能，并不得使用医疗用语或者易使推销的商品与药品、医疗器械相混淆的用语。", "medicalAd drugAd deviceAd treatmentClaim medicalTerms confusingLanguage", "!medicalAd && !drugAd && !deviceAd && (treatmentClaim || medicalTerms || confusingLanguage)", "限治疗功能及医疗或混淆用语禁令，不推论三类例外广告一律合法", ["000001", "000010", "000100"], ["100001", "010001", "001001", "000000"]],
    ["微咸水利用政策的前提", "微咸水丰富的缺水地区，在不影响生态环境安全、不造成土壤盐碱化的前提下，稳妥发展咸淡混灌、咸淡轮灌等微咸水灌溉利用模式，因地制宜推广种植耐盐碱作物品种。", "abundantBrackishWater waterScarcity ecologicalHarm soilSalinization", "abundantBrackishWater && waterScarcity && !ecologicalHarm && !soilSalinization", "仅核对开展相关政策所列自然与生态条件", ["1100"], ["0100", "1000", "1110", "1101"]],
    ["地方病防治车辆费用减免", "在急性传染性地方病暴发期，进出疫区用于地方病防治的专用车辆，依据有关规定，减免缴纳有关费用。", "outbreak entersArea leavesArea dedicatedVehicle diseaseControl", "outbreak && (entersArea || leavesArea) && dedicatedVehicle && diseaseControl", "限本条指定暴发期的专用车辆优惠，减免范围另依有关规定", ["10111", "11011"], ["00111", "10011", "10101", "10110"]],
    ["退耕后承包权不变", "农牧户已承包耕地退耕还林还草的，其承包经营权不变。", "household contractedFarmland restoredToForest restoredToGrass", "household && contractedFarmland && (restoredToForest || restoredToGrass)", "限农牧户已承包耕地，判断承包经营权不变的分支", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["公民预备役登记适用", "依法应当服预备役未编入民兵组织的公民，必须到户籍所在地的县（市、市辖区）兵役机关指定的地点进行预备役登记。", "reserveRequired inMilitia", "reserveRequired && !inMilitia", "仅判断依法应服预备役且未编入民兵组织的登记义务", ["10"], ["00", "11"]],
    ["商品标志虚假表示的首项", "经营者在商品或者包装上，不得采用下列手段，对商品质量标志、产地等作引人误解的虚假表示：（一）伪造或者冒用认证标志、名优标志等质量标志；", "operator onProduct onPackaging misleading forgedMark misappropriatedMark", "operator && (onProduct || onPackaging) && misleading && (forgedMark || misappropriatedMark)", "限第一项认证或名优等质量标志", ["101101", "101110", "110101", "110110"], ["001101", "100101", "101001", "101100"]],
    ["串通投标的首项情形", "投标者和招标者不得采取下列不正当竞争手段串通投标，排挤其他竞争对手的公平竞争：（一）招标者在公开开标之前，开启标书或者将招标底价泄露给投标者；", "tenderer beforePublicOpening opensBid disclosesBaseToBidder", "tenderer && beforePublicOpening && (opensBid || disclosesBaseToBidder)", "限第一项禁止行为并以原文所称串通排挤公平竞争为前提", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["规划许可证颁发的限制", "计划、规划、建设部门在审查批准城市民用建筑项目时，由人民防空主管部门对结合民用建筑修建防空地下室的部分进行审查；未经人民防空主管部门审查通过的，规划建设部门不得颁发建筑工程规划许可证。", "coveredCivilBuilding requiresBasement reviewPassed", "coveredCivilBuilding && requiresBasement && !reviewPassed", "限条文所称城市民用建筑审批情形，未经主管部门审查通过时不得颁证", ["110"], ["010", "100", "111"]],
    ["专职消防队执勤车辆免通行费", "专职消防队执勤车辆在执行火灾扑救或者应急救援任务时，收费公路、桥梁免收车辆通行费。", "dedicatedDutyVehicle firefighting rescue tollHighway bridge", "dedicatedDutyVehicle && (firefighting || rescue) && (tollHighway || bridge)", "仅限专职消防队执勤车辆正在执行本条两类任务", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["小餐饮经营的补充条件", "从事小餐饮经营活动除符合本条例第十八条规定的条件外，还应当配备专用餐饮具清洗消毒设施，对餐饮具进行消毒，或者使用符合规定的消毒餐饮具。", "articleEighteen dedicatedEquipment utensilsDisinfected compliantDisinfectedUtensils", "articleEighteen && ((dedicatedEquipment && utensilsDisinfected) || compliantDisinfectedUtensils)", "只核对第十八条前提及自备设施消毒或使用合规消毒餐饮具的两条路径", ["1001", "1110"], ["0001", "1010", "1100", "1000"]],
    # 条文补录43301 起
    ["一线管理所涉区域关系", "自贸试验区内海关特殊监管区域与境外之间的管理为一线管理，与境内区外之间的管理为二线管理，实行一线放开、二线安全高效管住的监管模式，优化监管措施，创新监管制度，提升贸易便利化水平。", "inPilotZone specialCustomsZone otherSideAbroad", "inPilotZone && specialCustomsZone && otherSideAbroad", "核对自贸试验区内海关特殊监管区域与境外之间的管理归属一线，二线另计", ["111"], ["011", "101", "110"]],
    ["林业法定检疫名录的两条认定途径", "本条例下列用语的含义：（一）检疫性林业有害生物，是指列入国家林业主管部门发布的全国检疫性林业有害生物名单或者省林业主管部门发布的检疫性林业有害生物补充名单的生物。", "onNationalList onProvincialSupplement", "onNationalList || onProvincialSupplement", "国家主管部门发布的全国名录或省主管部门发布的补充名录，核对是否命中其一", ["01", "10"], ["00"]],
    ["禁止研发应用活动的公益与伦理分支", "禁止危害国家安全、损害社会公共利益、危害人体健康、危害生物安全、危害生态环境安全、违背科研诚信和科技伦理的科学技术研究开发和应用活动。", "researchDevelopment application harmsPublicInterest harmsHealth violatesIntegrity violatesTechEthics", "(researchDevelopment || application) && (harmsPublicInterest || harmsHealth || violatesIntegrity || violatesTechEthics)", "限科学技术研究开发或应用，列举部分独立禁止事由，危害和违反均由外部认定", ["010001", "010010", "010100", "011000", "100001", "100010", "100100", "101000"], ["000001", "010000"]],
    ["实验动物管理规定的适用分支", "实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。", "experimentalAnimal specialPreventionRequirements", "experimentalAnimal && specialPreventionRequirements", "核对适用所引管理规定须属实验动物且防疫有特殊要求", ["11"], ["01", "10"]],
    ["船舶大气污染规定适用界限", "本规定适用于本省管辖海域内非军事船舶大气污染防治。", "provincialWaters nonMilitaryVessel airPollutionControl", "provincialWaters && nonMilitaryVessel && airPollutionControl", "按本省管辖海域、非军事船舶和大气污染防治事项共同判定", ["111"], ["011", "101", "110"]],
    ["检疫证明回收后的报告要素", "本省实行动物检疫证明回收制度。官方兽医应当及时通过本省动物防疫信息化系统回收进入屠宰加工场所待宰动物附有的动物检疫证明，并向所在地县级动物卫生监督机构报告。", "officialVet timelyOnlineRecovery reportedToCounty", "officialVet && timelyOnlineRecovery && reportedToCounty", "限进入屠宰加工场所待宰动物所附证明，核对官方兽医经本省系统及时回收并向所在地县级动物卫生监督机构报告", ["111"], ["011", "101", "110"]],
    ["未建组织单位的登记义务", "未建民兵、预备役组织的单位，依法应当服预备役的公民，必须到当地军事领导指挥机关指定的地点参加预备役登记。", "unitWithoutOrganization citizenLiableForReserve", "unitWithoutOrganization && citizenLiableForReserve", "单位未建立条列组织且公民依法应服预备役时触发指定地点登记义务", ["11"], ["01", "10"]],
    ["种用乳用动物交易的检测禁令", "禁止出售或者收购未按照规定进行布鲁氏菌病、结核病等动物疫病检测或者检测不合格的种用、乳用动物及其产品。", "sale purchase breeding dairy animal product requiredTestingMissing testFailed", "(sale || purchase) && (breeding || dairy) && (animal || product) && (requiredTestingMissing || testFailed)", "限所列法定检测项目，检验事实来自外部，未按规定检测和结果不合格分开输入", ["01010101", "01010110", "01011001", "01011010", "01100101", "01100110", "01101001", "01101010", "10010101", "10010110", "10011001", "10011010", "10100101", "10100110", "10101001", "10101010"], ["00010101", "01000101", "01010001", "01010100"]],
    ["原任命机关撤销任命的两类事由", "违反检疫程序，出具虚假检疫证明的和弄虚作假取得官方兽医资格的，由原任命机关撤销对官方兽医的任命。", "procedureBreached falseCertificate fraudulentQualification", "(procedureBreached && falseCertificate) || fraudulentQualification", "限官方兽医，违反检疫程序并出具虚假证明或以弄虚作假方式取得资格", ["001", "110"], ["010", "100", "000"]],
    ["婴幼儿入托入园限制", "患有传染病的婴幼儿，传染期内不得进入托儿所或者幼儿园。", "infantOrToddler infectiousIllness inInfectiousPeriod nursery kindergarten", "infantOrToddler && infectiousIllness && inInfectiousPeriod && (nursery || kindergarten)", "疾病与所处期间均按外部已确认事实输入，不作医学认定", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["养殖用水排放的时段限制", "禁止将病害高发期或者发生疫情时的养殖用水向自然水域排放。", "aquacultureWater dischargeIntoNaturalWaters highIncidencePeriod outbreak", "aquacultureWater && dischargeIntoNaturalWaters && (highIncidencePeriod || outbreak)", "两类时段取其一即触发向自然水域排放的禁令", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["畜禽屠宰厂选址的规划与居民利益条件", "畜禽屠宰厂的选址，应当符合国土空间规划、生态环境保护和动物防疫的有关要求，不得妨碍和影响所在地居民生产、生活。", "spatialPlan ecology epidemicRequirements impedesProduction impedesLiving", "spatialPlan && ecology && epidemicRequirements && !impedesProduction && !impedesLiving", "三类合规要求须同时具备，且不得妨碍影响当地居民的生产生活", ["11100"], ["01100", "10100", "11000", "11110", "11101"]],
    ["畜禽产品运输销售所需的凭证", "畜禽凭检疫证明、畜禽产品凭检疫证明和验讫标志方可运输和销售，其中猪、牛、羊应当加施畜禽标识。", "animalProduct transport sale certificate verificationMark", "animalProduct && (transport || sale) && certificate && verificationMark", "仅检查畜禽产品运输或销售的证明和验讫标志要求，不判断活畜标识或是否最终准许运销", ["10111", "11011"], ["00111", "10011", "10101", "10110"]],
    ["畜产品经营中缺少两项凭据的禁止分支", "禁止经营下列畜产品：（一）无检疫证明、验讫标志的；", "tradingAnimalProducts certificate verificationMark", "tradingAnimalProducts && !certificate && !verificationMark", "仅判定检疫证明和验讫标志均缺失的情形，对只缺一项不作结论", ["100"], ["000", "110", "101"]],
    # 条文补录44301 起
    ["招用人员时以携带状态拒录的禁止分支", "用人单位招用人员，不得以是传染病病原携带者为由拒绝录用。但是经医学鉴定传染病病原携带者在治愈前或者排除传染嫌疑前，不得从事法律、行政法规和国务院卫生行政部门规定禁止从事的易使传染病扩散的工作。", "recruiting rejectionOnCarrierStatus legallyRestrictedJob", "recruiting && rejectionOnCarrierStatus && !legallyRestrictedJob", "限已核实不属第二句法定禁业范围的岗位，按拒绝理由判断是否触及首句禁令，医学鉴定和岗位认定均由外部给定", ["110"], ["010", "100", "111"]],
    ["进口林业植物再次调运的检疫例外", "从境外进口的应施检疫的林业植物及其产品再次调运时，自入境货物检验检疫证明签发起存放时间在一个月以内的，可以凭入境货物检验检疫证明换发植物检疫证书，不再实施检疫；虽然未超过一个月但是存放地疫情比较严重、可能染疫的，应当实施检疫。", "importedRegulatedGoods reshipped withinMonth severeLocalOutbreak possibleInfection", "importedRegulatedGoods && reshipped && withinMonth && severeLocalOutbreak && possibleInfection", "只译一个月内仍须实施检疫的明确分支，期限从证明签发起算，严重疫情和可能染疫均须有外部认定", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["林业植物繁育场所管理要求", "林业植物繁育场所应当符合植物检疫要求，配备必要的林业有害生物检疫设备和除治药剂药械。", "quarantineCompliant requiredInspectionEquipment requiredControlSupplies", "quarantineCompliant && requiredInspectionEquipment && requiredControlSupplies", "仅核对场所三类合规条件，技术内容与配备是否满足要求由外部认定", ["111"], ["011", "101", "110"]],
    ["交易市场及时处置义务的触发", "经营苗木、木材等林业植物及其产品的交易市场应当配备必要的林业有害生物除治药剂药械，发现林业有害生物及时除治。", "forestryMarket hazardFound", "forestryMarket && hazardFound", "限经营林业植物及其产品的交易市场，核对发现林业有害生物后触发的及时除治职责", ["11"], ["01", "10"]],
    ["高风险经营项目的日常合规要求", "经营高空、高速、水上水下、探险等高风险项目的单位应当制定安全操作规程，每日投入运营前对涉及人身安全的设施、设备进行试运行和例行安全检查，并对安全附件和安全保护装置进行检查确认。", "writtenSafetyRules dailyTrial routineCheck accessoriesChecked protectionChecked", "writtenSafetyRules && dailyTrial && routineCheck && accessoriesChecked && protectionChecked", "限列举高风险项目经营单位，试运行和例检均指每日运营前涉及人身安全的设施设备，附件和保护装置均须检查确认", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["松科植物所有人履责的首项要求", "经检疫检查，发现染疫松科植物及其制品的，所有人应当按照防治检疫机构的要求，在指定地点进行除害处理；", "confirmedByQuarantine owner agencyRequirements designatedSite", "confirmedByQuarantine && owner && agencyRequirements && designatedSite", "限所列植物及制品的检疫确认，核对所有人按防治检疫机构要求在指定地点履责，后续代行分支另计", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["停车时附加灯光义务的情形", "车辆遇到障碍、发生故障等原因停车的，驾驶人应当立即开启危险报警闪光灯，在行驶方向的后方一百五十米以外设置故障车警告标志，夜间、雨、雪、雾天还应当同时开启示廓灯、前后位灯和雾灯，并采取安全措施，组织车上人员迅速疏散至安全地点。", "stoppedForListedCause night rain snow fog", "stoppedForListedCause && (night || rain || snow || fog)", "限遇到障碍或发生故障等原因停车时，列举触发附加灯光要求的四种情形，不涉及其他驾驶义务", ["10001", "10010", "10100", "11000"], ["00001", "10000"]],
    ["幼儿园聘用中故意犯罪刑罚限制", "幼儿园不得聘用下列人员：（一）慢性传染病病人、病原携带者和疑似传染病病人、病原携带者；（二）有精神病史、吸毒史，或者有抑郁症等精神障碍心理疾病的；（三）因故意犯罪受过刑事处罚的；", "kindergartenHiring intentionalOffense criminalPunishmentForIt", "kindergartenHiring && intentionalOffense && criminalPunishmentForIt", "只译第三项，刑罚必须针对同一故意犯罪", ["111"], ["011", "101", "110"]],
    ["小型定点屠宰点人员条件", "小型畜禽定点屠宰点应当具备待宰间、屠宰间及必要的屠宰设备，有经考核合格的屠宰技术人员和专、兼职肉品品质检验人员，有符合环境保护要求的污染防治设施和无害化处理设施，并符合卫生防疫规定。", "qualifiedTechnicians fullTimeInspector partTimeInspector", "qualifiedTechnicians && (fullTimeInspector || partTimeInspector)", "限列明的人员资格部分，须有考核合格的屠宰技术人员以及专职或兼职肉品品质检验人员，其他场地及环保条件另计", ["101", "110"], ["001", "100"]],
    ["回收物件材料的检测确认要求", "回收使用被放射性物质污染的物件、材料，应当经过去污处理，达到防护要求，并经过具有放射性检测资质的单位确认合格。", "decontaminated protectionMet qualifiedAssessor passConfirmed", "decontaminated && protectionMet && qualifiedAssessor && passConfirmed", "只检查行政合规要素，处理事实、防护达标情况和有相应检测资质的单位作出的合格确认均由外部提供", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["血防区家畜交易运输禁止分支", "动物防疫监督机构对血防区内经营、运输的家畜应当实施血吸虫病检疫。未经检疫或者检疫不合格的家畜不得出售、运输。", "livestockInArea sold transported notInspected inspectionFailed", "livestockInArea && (sold || transported) && (notInspected || inspectionFailed)", "限本条语境的家畜，未检疫或检疫不合格的事实分别输入", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["农业技术推广的自愿原则与强制例外", "推广农业技术应遵循自愿的原则，除防治动植物病虫害需要外，不得强制农业生产、经营单位和劳动者应用农业技术。", "agriPromotion coveredAddressee compelled pestControlNeed", "agriPromotion && coveredAddressee && compelled && !pestControlNeed", "限农业生产经营单位和劳动者，防治动植物病虫害所需情形不据本项判断，未命中不推定允许强制", ["1110"], ["0110", "1010", "1100", "1111"]],
    ["转改文职人员的抚恤优待适用", "深化国防和军队改革期间军人转改的文职人员，按照本条例有关军人抚恤优待的规定执行。", "formerServiceMember convertedToCivilian duringReform", "formerServiceMember && convertedToCivilian && duringReform", "须为改革期间由军人转改的文职人员，才命中本项所列军人抚恤优待规定", ["111"], ["011", "101", "110"]],
    ["其他畜禽集中管理的鼓励范围", "除自宰自食外，鼓励有条件的地区对其他畜禽实行集中屠宰、集中检疫制度，具体办法由设区的市根据实际情况制定。", "eligibleRegion otherLivestock slaughterForOwnConsumption", "eligibleRegion && otherLivestock && !slaughterForOwnConsumption", "仅译集中屠宰和集中检疫的政策鼓励范围，自宰自食排除", ["110"], ["010", "100", "111"]],
    ["保税港区货物免予检验检疫的交易范围", "对保税港区与其他海关特殊监管区域之间销售、转移的货物，免予实施检验检疫。", "betweenSpecifiedZones sold transferred", "betweenSpecifiedZones && (sold || transferred)", "限保税港区与其他海关特殊监管区域之间销售或转移的货物", ["101", "110"], ["001", "100"]],
    ["进出货物联合查验的授权情形", "保税港区建立联合查验中心，对需要查验的进出货物，海关、检验检疫等部门可以根据需要进行联合查验。", "inbound outbound inspectionRequired jointInspectionNeeded", "(inbound || outbound) && inspectionRequired && jointInspectionNeeded", "所列部门对保税港区需查验货物按需联合查验的权限，不推导必查", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["动物及动物产品经营禁令中的检疫条件", "禁止经营下列动物、动物产品：（一）封锁疫区内与所发生动物疫病有关的；（二）疫区内易感染的；（三）依法应当检疫而未经检疫或经检疫不合格的；", "tradingCoveredGoods inspectionRequired notInspected failedInspection", "tradingCoveredGoods && ((inspectionRequired && notInspected) || failedInspection)", "仅译第三项，依法应检而未检与检疫不合格分别触发", ["1001", "1110"], ["0001", "1010", "1100", "1000"]],
    ["出售或调离产地前货主的申报要素", "动物在出售、调出产地前，货主必须凭有效免疫证明向所在地动物防疫监督机构申报检疫。", "priorToSale priorToRemoval owner validImmunityProof declaredLocally", "(priorToSale || priorToRemoval) && owner && validImmunityProof && declaredLocally", "核对货主在所列行为前凭有效证明向所在地动物防疫监督机构申报的分支", ["01111", "10111"], ["00111", "01011", "01101", "01110"]],
    ["动物屠宰的前置证明及核验条件", "屠宰的动物应当具备有效的检疫证明，经动物检疫员验证、检查，证物相符、没有疫病的方可屠宰。", "validCertificate verifiedByInspector checkedByInspector recordMatches noDiseaseConfirmed", "validCertificate && verifiedByInspector && checkedByInspector && recordMatches && noDiseaseConfirmed", "只核对列明的必要条件，验证与检查均由检疫员完成，结果来自外部，不推定已具备全部许可", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["植物材料未经检疫的禁止经营分支", "禁止加工、经营未经检疫的种子、苗木等繁殖材料和在疫情发生区加工、经营未经检疫的其他应施检疫的植物、植物产品。", "processing trading notInspected propagatingMaterial outbreakArea otherRegulatedPlantGoods", "(processing || trading) && notInspected && (propagatingMaterial || (outbreakArea && otherRegulatedPlantGoods))", "种子苗木等繁殖材料与疫情区内其他应检植物及产品分开判定", ["011011", "011100", "101011", "101100"], ["001100", "010100", "011000", "011001", "011010"]],
    ["调出县域的繁殖材料检疫分支", "调运植物和植物产品，属于下列情况之一的必须实施检疫：（一）种子、苗木和其他繁殖材料，调运出县级行政区域的；", "seeds seedlings otherReproductiveMaterials leavingCounty", "(seeds || seedlings || otherReproductiveMaterials) && leavingCounty", "仅译第一项调运出县级行政区域的强制检疫范围", ["0011", "0101", "1001"], ["0001", "0010"]],
    ["外地调入后再调出县域的手续", "从外地调入的种子、苗木等繁殖材料及其他应施检疫的植物和植物产品，再次调出所在县级行政区域的，应重新办理植物检疫手续。", "broughtFromElsewhere outOfCountyAgain propagationMaterials otherRegulatedPlantProducts", "broughtFromElsewhere && outOfCountyAgain && (propagationMaterials || otherRegulatedPlantProducts)", "核对重新办理植物检疫手续的情形，其他应检对象含植物和植物产品", ["1101", "1110"], ["0101", "1001", "1100"]],
    ["擅自种植引进材料的禁令", "各级植物检疫机构应加强对本辖区内从国外引进或从省外转口引进种子、苗木的检疫监管，禁止擅自种植未经检疫审批的境外引进种子、苗木及其他繁殖材料。", "introducedFromAbroad propagationMaterial approvalGranted unauthorizedPlanting", "introducedFromAbroad && propagationMaterial && !approvalGranted && unauthorizedPlanting", "限本条境外引进的种子、苗木及其他繁殖材料，未获检疫审批须经确认", ["1101"], ["0101", "1001", "1111", "1100"]],
    ["医疗机构制剂的通常许可要求", "医疗机构配制制剂应当取得《医疗机构制剂许可证》和医疗机构制剂批准文号，并遵守国家的相关管理规定。法律对配制中药制剂另有规定的，从其规定。", "preparingInstitution specialStatutoryRule permit approvalNumber nationalRulesObserved", "preparingInstitution && !specialStatutoryRule && permit && approvalNumber && nationalRulesObserved", "法律对中药制剂另有规定时不适用此一般分支，核对两项许可凭据及管理要求", ["10111"], ["00111", "11111", "10011", "10101", "10110"]],
    ["公民自愿参加献血的证件与渠道", "公民凭居民身份证或者能够证明身份的其他有效证件，自愿参加单位组织的无偿献血，或者直接到血液中心、中心血站、中心血库（以下统称血站）及其固定采血点、流动采血车献血。", "citizen voluntary identityCard otherValidIdentity unitOrganized directAtListedSite", "citizen && voluntary && (identityCard || otherValidIdentity) && (unitOrganized || directAtListedSite)", "证件与参加渠道各择其一，直接参加限本条列举的血站及固定点和流动车，未判断医学资格", ["110101", "110110", "111001", "111010"], ["010101", "100101", "110001", "110100"]],
    ["本省生猪定点屠宰与集中检疫的例外", "本省屠宰生猪（农村地区个人自宰自食的除外）应当按照国务院《生猪屠宰管理条例》和本条例的规定实行定点屠宰、集中检疫，以保证生猪产品质量安全，保障人民身体健康。", "inProvince pigSlaughter rural individual ownSlaughter ownConsumption", "inProvince && pigSlaughter && !(rural && individual && ownSlaughter && ownConsumption)", "农村地区个人自宰自食须同时具备所列事实才不适用此项", ["110000"], ["010000", "100000", "111111"]],
    ["转运分销的凭证许可分支", "经检疫合格并取得检疫证明的动物产品到达目的地后，需要转运、分销的，可以凭加盖供应商有效印章的销售单和检疫证明复印件、检疫标志等进行转运或者分销。", "eligibleAnimalProduct arrived redistribution transfer stampedSalesSlip certificateCopy inspectionMark", "eligibleAnimalProduct && arrived && (redistribution || transfer) && stampedSalesSlip && certificateCopy && inspectionMark", "限已经检疫合格且取得证明的动物产品，销售单须有供应商有效印章，仅核对明列凭据路径", ["1101111", "1110111"], ["0101111", "1001111", "1100111", "1101011", "1101101", "1101110"]],
    ["销售林木种苗的随附文件", "销售的林木种苗应当附有符合法定标注内容的标签和使用说明、产地检疫合格证。", "soldForestSeedlings labelCompliant instructionsCompliant originCertificate", "soldForestSeedlings && labelCompliant && instructionsCompliant && originCertificate", "标签和使用说明均应符合法定标注内容，同时须附产地检疫合格证", ["1111"], ["0111", "1011", "1101", "1110"]],
    # 条文补录44601 起
    ["已使用实验动物进入市场的禁令", "禁止使用后的实验动物流入消费市场。", "usedExperimentalAnimal entersConsumerMarket", "usedExperimentalAnimal && entersConsumerMarket", "限已经使用的实验动物和消费市场两个要件同时具备", ["11"], ["01", "10"]],
    ["检疫合格证明和验讫标志的共同要求", "屠宰、经营、加工、隔离、中转、运输的动物和加工、经营、中转、运输、贮藏的动物产品应当具有检疫合格证明和验讫标志。", "coveredAnimalActivity coveredAnimalProductActivity certificate verificationMark", "(coveredAnimalActivity || coveredAnimalProductActivity) && certificate && verificationMark", "限原文分别列出的动物活动或动物产品活动，两类均核对证明和标志", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["绿色通道承运人的凭证出示义务", "运输动物或者动物产品的车辆通过鲜活农产品运输绿色通道,承运人应当出示动物检疫合格证明。", "carrier animalLoad animalProductLoad freshProduceGreenChannel", "carrier && (animalLoad || animalProductLoad) && freshProduceGreenChannel", "仅在装载动物或动物产品的车辆通过鲜活农产品运输绿色通道的情形触发出示合格证明义务", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["鼓励科研平台建设的保密前提", "完善军民科技成果转化协同创新机制，在确保国家秘密安全的前提下，鼓励建立军民共享实验室、试验设施等科研平台，推进重大科技成果军民一体论证、研发和实施。", "stateSecretsSecured sharedLaboratory sharedTestFacility", "stateSecretsSecured && (sharedLaboratory || sharedTestFacility)", "只列保密前提下鼓励建设的两种军民共享科研平台，保密状态由外部认定", ["101", "110"], ["001", "100"]],
    ["调运前必须实施检疫的两种路径", "调运植物、植物产品，属于下列情况的必须实施检疫：（一）列入应施检疫的植物、植物产品名单的，运出发生疫情的县级行政区域之前，必须经过检疫；（二）凡种子、苗木和其他繁殖材料，不论是否列入应施检疫的植物、植物产品名单和运往何地，在调运之前，都必须经过检疫。", "propagationMaterial onStatutoryList outOfAffectedCounty", "propagationMaterial || (onStatutoryList && outOfAffectedCounty)", "限植物和植物产品调运，繁殖材料独立触发，名单项还须在运出发生疫情的县级区域前", ["011", "100"], ["000", "001", "010"]],
    ["省外调入应检植物及产品的前置手续", "从省外调入应施检疫的植物、植物产品，调入单位必须事先征得省植物检疫机构或其委托的植物检疫机构同意，并向调出单位提出检疫要求；", "regulatedImportFromOtherProvince priorProvincialConsent priorDelegateConsent requirementsSent", "regulatedImportFromOtherProvince && (priorProvincialConsent || priorDelegateConsent) && requirementsSent", "省机构或其委托机构须事先同意，调入单位还须向调出单位提出检疫要求", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["电离辐射污染定义中的成因和超标条件", "本条例所称电离辐射污染是指由于人类活动造成物料、人体、场所、环境介质表面或者内部出现超过国家标准的放射性物质或者射线。", "causedByHumanActivity coveredLocation aboveNationalStandard radioactiveSubstance rays", "causedByHumanActivity && coveredLocation && aboveNationalStandard && (radioactiveSubstance || rays)", "限条列对象表面或内部，国家标准是否超出及因果关系取自已核实事实", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["未经许可生产销售使用的禁止分支", "生产、销售、使用放射性同位素和射线装置的单位和其他生产经营者，应当按照国务院有关放射性同位素与射线装置放射防护的规定取得许可证。未取得许可证的，不得从事放射性同位素和射线装置生产、销售、使用活动。", "coveredOperator isotope rayDevice producing selling usingDeviceOrIsotope licensed", "coveredOperator && (isotope || rayDevice) && (producing || selling || usingDeviceOrIsotope) && !licensed", "限单位和其他生产经营者从事条列活动，对许可是否缺失须已明确，其他转让或网络销售条款另计", ["1010010", "1010100", "1011000", "1100010", "1100100", "1101000"], ["0010010", "1000010", "1010000", "1010011"]],
    ["军工企业民用产品适用分支", "建设工程和军工产品不适用本条例。军工企业生产的民用产品适用本条例。", "militaryIndustryEnterprise civilianProduct constructionProject", "militaryIndustryEnterprise && civilianProduct && !constructionProject", "限军工企业生产的民用产品，并保留建设工程排除，不将生产企业身份等同于产品属性", ["110"], ["010", "100", "111"]],
    ["货主向所在地机构申报检疫的范围", "屠宰、出售、运输动物以及出售、运输动物产品前，货主应当按照规定向所在地动物卫生监督机构或者其派驻机构申报检疫。", "animal beforeSlaughter beforeSale beforeTransport animalProduct", "(animal && (beforeSlaughter || beforeSale || beforeTransport)) || (animalProduct && (beforeSale || beforeTransport))", "按动物与动物产品区分申报时点，申报对象为所在地动物卫生监督机构或派驻机构", ["00011", "00101", "10010", "10100", "11000"], ["00010", "10000", "00001"]],
    ["入场查验未通过的排除条件", "屠宰厂（场、点）、交易市场、冷冻动物产品贮藏场所等的经营者，应当对入场动物、动物产品查验检疫证明、畜禽标识或者检疫标志。未经查验或者经查验不符合规定的动物、动物产品不得入场。", "coveredPremises incomingAnimal incomingProduct notChecked noncompliantAfterCheck", "coveredPremises && (incomingAnimal || incomingProduct) && (notChecked || noncompliantAfterCheck)", "仅译未查验或者查验不符合规定不得入场，适用原文所列场所", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["进口食药物质按用途通关的政策分支", "自贸试验区探索建立生物医药企业进口研发用物品“白名单”制度，允许免予办理进口药品通关单。探索建立进口食药物质“白名单”制度，允许食品用途的食药物质按照实际用途通关。", "pilotFreeTradeZone coveredDualUseImports foodPurpose", "pilotFreeTradeZone && coveredDualUseImports && foodPurpose", "第二句仅译探索的白名单制度下食品用途按实际用途通关的许可，未断言制度已经实施", ["111"], ["011", "101", "110"]],
    ["外来投资企业享受同等救济的条件", "外来投资企业因重大自然灾害、重大疫情等不可抗力因素，导致生产经营活动遭受重大损失的，在各种救济、救助方面，享受与本省同类企业同等的待遇。", "externalInvestmentCompany forceMajeure causedMajorOperationalLoss", "externalInvestmentCompany && forceMajeure && causedMajorOperationalLoss", "具有不可抗力事实且因此遭受重大生产经营损失时，在救济和救助方面适用本省同类企业待遇", ["111"], ["011", "101", "110"]],
    ["集中无害化处理所需暂存运输的法定例外", "禁止屠宰、经营、运输下列动物和生产、经营、加工、贮藏、运输下列动物产品：（一）封锁疫区内与所发生动物疫病有关的；（二）疫区内易感染的；（三）依法应当检疫而未经检疫或者检疫不合格的；（四）染疫或者疑似染疫的；（五）病死或者死因不明的；（六）其他不符合国家有关动物防疫规定的。因实施集中无害化处理需要暂存、运输动物和动物产品并按照规定采取防疫措施的，不适用前款规定。", "coveredAnimalOrProduct requiredForCentralizedTreatment temporaryStorage transportation preventionCompliant", "coveredAnimalOrProduct && requiredForCentralizedTreatment && (temporaryStorage || transportation) && preventionCompliant", "仅检查前款禁令的例外，暂存或运输须因实施集中无害化处理而必要且已按规定采取防疫措施", ["11011", "11101"], ["01011", "10011", "11001", "11010"]],
    ["农村自养自宰自食动物的申报情形", "农村地区个人自养自宰自食的猪、牛、羊等动物在屠宰前，应当向所在地动物卫生监督机构申报检疫；", "rural individual selfRaised selfSlaughtered selfConsumed beforeSlaughter", "rural && individual && selfRaised && selfSlaughtered && selfConsumed && beforeSlaughter", "仅核对个人所养条列动物在屠宰前应向所在地动物卫生监督机构申报的情形", ["111111"], ["011111", "101111", "110111", "111011", "111101", "111110"]],
    ["牲畜定点屠宰和集中检疫的个体例外", "本省实行牲畜定点屠宰、集中检疫制度。农村地区个人自宰自食的除外。", "localLivestock rural individual selfSlaughter ownConsumption", "localLivestock && !(rural && individual && selfSlaughter && ownConsumption)", "限本省牲畜的一般制度，农村地区个人自宰自食的除外，禽类另计", ["10000"], ["00000", "11111"]],
    ["封锁期动物及产品流出禁令的触发", "发生重大动物疫情时，在封锁期间，禁止染疫、疑似染疫和易感染的动物、动物产品流出疫区，禁止非疫区的易感染动物进入疫区，并根据需要对出入疫区的人员、运输工具及有关物品采取消毒和其他限制性措施；", "majorAnimalOutbreak lockdown leavingAffectedZone animal animalProduct infected suspected susceptible", "majorAnimalOutbreak && lockdown && leavingAffectedZone && (animal || animalProduct) && (infected || suspected || susceptible)", "仅译第一种流出疫区的禁止情形，类别与疫区状态由外部认定", ["11101001", "11101010", "11101100", "11110001", "11110010", "11110100"], ["01101001", "10101001", "11001001", "11100001", "11101000"]],
    ["公民公共卫生义务的履行条件", "公民患有传染性疾病时，应当自觉遵守有关公共卫生防疫的规定，并接受相关部门和机构的监督管理。", "citizen communicableDisease compliesWithRules acceptsOversight", "citizen && communicableDisease && compliesWithRules && acceptsOversight", "限患有传染性疾病的公民，须遵守规定并接受相关部门和机构的监督管理", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["干部调整交流时征求意见程序", "专职人民武装干部队伍应当保持稳定，因工作需要调整交流时，应当先征求有任免权限的军分区(警备区)或者县(市、区)人民武装部的意见；兼任预备役部队预备役军官的，还应当征求预备役部队的意见。", "workTransferNeeded competentSubdistrictConsulted competentCountyOfficeConsulted concurrentReserveOfficer reserveUnitConsulted", "workTransferNeeded && (competentSubdistrictConsulted || competentCountyOfficeConsulted) && (!concurrentReserveOfficer || reserveUnitConsulted)", "专职干部因工作需要调整交流，先征求有任免权限一方的意见，兼任预备役军官时还需征求预备役部队意见", ["10100", "11000"], ["00100", "10000", "10110"]],
    ["专职干部任职条件的并列要求", "专职人民武装干部应当具备下列条件：（一）政治思想好；（二）身体健康；（三）热爱人民武装工作；（四）具有一定的军事素质和组织指挥能力。", "politicalCriterion healthy interestedInRole militaryQualification organizingAbility", "politicalCriterion && healthy && interestedInRole && militaryQualification && organizingAbility", "四项明文条件须同时满足，末项分两部分核对，各项认定均来自外部", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["驾驶人与乘车人迅速撤离义务的例外", "机动车在行驶中发生故障、事故的，应当立即开启危险报警闪光灯、示廓灯、后位灯，按照道路停车规定设置警告标志，除抢救伤员、灭火等紧急情况外，驾驶人、乘车人应当迅速离开车辆和车行道。", "vehicleInMotion breakdown accident driver passenger emergency", "vehicleInMotion && (breakdown || accident) && (driver || passenger) && !emergency", "限行驶中发生故障或事故后的迅速离车及离开车行道义务，抢救伤员、灭火等紧急情况除外", ["101010", "101100", "110010", "110100"], ["001010", "100010", "101000", "101011"]],
    ["拒绝录用和解除劳动关系的歧视禁令", "用人单位招用人员，不得以劳动者是传染病病原携带者或者曾患传染病为由拒绝录用，不得以劳动者患传染病为由与其解除劳动关系，法律、行政法规和国务院卫生行政部门另有规定的除外。", "statutoryException refusedEmployment carrierReason pastDiseaseReason dismissed currentDiseaseReason", "!statutoryException && ((refusedEmployment && (carrierReason || pastDiseaseReason)) || (dismissed && currentDiseaseReason))", "按用人单位行为及相应原因分支，传染病状态取自外部，保留法律、行政法规和国务院卫生行政部门另有规定的例外", ["000011", "010100", "011000"], ["100011", "000100", "010000", "000001", "000010"]],
    ["屠宰场所畜禽的检疫与凭证要求", "屠宰场所屠宰的畜禽，应当依法检疫合格，并附具检疫证明、加施检疫标志。", "slaughteredAtSite quarantinePassed certificateAttached markApplied", "slaughteredAtSite && quarantinePassed && certificateAttached && markApplied", "限在屠宰场所屠宰的畜禽，检疫合格、证明、标志均须具备", ["1111"], ["0111", "1011", "1101", "1110"]],
    # 条文补录45201 起
    ["县级机构收到报告卡后的行政处置分支", "县级卫生防疫机构接到病原携带者报告卡后，应当在复查确认后，直接或者指导基层预防保健机构对病原携带者进行治疗和管理，不作疫情上报。", "countyAgency reportCardReceived confirmedOnReview", "countyAgency && reportCardReceived && confirmedOnReview", "限县级卫生防疫机构收到条列报告卡并复查确认，此时命中本条不作疫情上报规定，不判断医学处置", ["111"], ["011", "101", "110"]],
    ["堤防建房与集市活动的两项除外", "禁止在堤防和护堤地上开荒种地、开渠、钻探、打井、取土、采石、爆破、挖窖、建房（堤防管理房除外）、存放物料、放牧、葬坟、晒粮、挖筑鱼塘、开展集市贸易（城区堤路结合的堤防除外）、开采地下资源、进行考古发掘以及其他影响堤防安全的活动。", "onLevee onProtectedLand buildingHouse leveeManagementHouse holdingMarket urbanRoadAndLevee", "(onLevee || onProtectedLand) && ((buildingHouse && !leveeManagementHouse) || (holdingMarket && !urbanRoadAndLevee))", "仅译建房和集市贸易，管理房例外仅用于建房，城区堤路结合的堤防例外仅用于集市", ["010010", "011000", "100010", "101000"], ["000010", "010000", "011100", "010011"]],
    ["出具动物检疫证明的首项来源要求", "出售或者运输的动物，经检疫符合下列条件的，出具动物检疫证明：（一）来自非封锁区及未发生相关动物疫情的饲养动物的单位和个人；", "forSale forTransport outsideRestrictedZone noRelatedOutbreakAtSource", "(forSale || forTransport) && outsideRestrictedZone && noRelatedOutbreakAtSource", "仅检查第一项来源要求，非封锁区和来源饲养者未发生相关疫情均以外部认定输入，不据此认定可发证", ["0111", "1011"], ["0011", "0101", "0110"]],
    ["武夷山国家公园的入园运输限制", "禁止运输、携带、引进、释放、丢弃带有疫病的动植物及其产品、有害生物的土壤进入武夷山国家公园；", "intoPark transporting carrying diseasedPlantOrAnimalProduct", "intoPark && (transporting || carrying) && diseasedPlantOrAnimalProduct", "只译运输携带带有疫病的动植物或其产品进入公园这一分支，疫病事实为外部认定", ["1011", "1101"], ["0011", "1001", "1010"]],
    ["非医学需要的性别选择禁止分支", "禁止使用超声诊断、染色体检测及其他技术手段鉴定胎儿性别，禁止选择性别终止妊娠，医学上确有需要的除外。\"医学上确有需要的\"是指已诊断为伴性遗传性疾病需要鉴定胎儿性别和选择性别终止妊娠的情形。", "sexIdentificationByTechnicalMeans sexSelectiveTermination medicallyRequired", "(sexIdentificationByTechnicalMeans || sexSelectiveTermination) && !medicallyRequired", "医学上确有需要的情形依第二句由外部确定，限核对两类禁令和共同例外，不推断其他许可", ["010", "100"], ["000", "011"]],
    ["科研项目成果失效后的鉴定和评奖限制", "申报科研课题、鉴定科研成果、进行检定检验和以实验动物为原料或者载体生产产品，应当把应用合格实验动物和使用相应等级的动物实验环境设施作为基本条件。应用不合格的实验动物或者在不合格的实验环境设施内取得的动物实验结果无效，科研项目不得鉴定、评奖，生产的产品不得出售。", "researchProject animalNotQualified environmentNotQualified appraisal awardReview", "researchProject && (animalNotQualified || environmentNotQualified) && (appraisal || awardReview)", "仅译科研项目使用不合格对象或环境取得结果后不得鉴定评奖的分支，资质与项目事实均由外部认定", ["10101", "10110", "11001", "11010"], ["00101", "10001", "10100"]],
    ["植物检疫相关区划的保护区分支", "局部地区发生植物检疫对象的，应划为疫区，并采取封锁、消灭措施，防止植物检疫对象传出。疫区内的种子、苗木及其他繁殖材料和应施检疫的植物、植物产品，限制在疫区内种植、使用，禁止运出疫区。发生地区已比较普遍的，则应将未发生地区划为保护区，防止植物检疫对象传入。", "occurrenceWidespread noLocalOccurrence", "occurrenceWidespread && noLocalOccurrence", "仅译第三句，发生地区已比较普遍时将未发生地区划为保护区，两项认定取自外部", ["11"], ["01", "10"]],
    ["地质灾害危险区内建设和削坡限制", "在划定的地质灾害危险区内，除实施地质灾害防治工程外，禁止爆破、削坡、进行工程建设和下列可能引发、加剧地质灾害的行为：(一)在崩塌、滑坡前缘坡脚采石、取土、挖沙或者在后缘堆放渣土；", "designatedDangerZone hazardMitigationProject slopeCutting construction", "designatedDangerZone && !hazardMitigationProject && (slopeCutting || construction)", "在划定地质灾害危险区内，只核对削坡和工程建设，明示排除实施地质灾害防治工程", ["1001", "1010"], ["0001", "1101", "1000"]],
    # 条文补录45501 起
    ["无信号交叉路口的首项让行义务", "机动车通过没有交通信号的交叉路口，除遵守《中华人民共和国道路交通安全法实施条例》第五十二条的规定外，还应当遵守下列规定：（一）机动车让已经进入路口的非机动车、行人先行；", "motorVehicle unsignalizedIntersection alreadyEntered nonMotorVehicle pedestrian", "motorVehicle && unsignalizedIntersection && alreadyEntered && (nonMotorVehicle || pedestrian)", "仅译机动车须让已经进入路口的非机动车或行人先行，保留所引条文另行适用，链接仅取显示文字", ["11101", "11110"], ["01101", "10101", "11001", "11100"]],
    ["异地生育休假视为探亲假的分支", "女职工到配偶工作地点生育，在生育休假期间，超过五十六天（双生、难产七十天，按我省规定二十五周岁以上实行计划生育者增加产假四周）产假以后，又与配偶继续团聚三十天的，视为探亲假，可准予报销一次往返路费，但两人都不再享受当年的探望配偶待遇。", "femaleEmployee atSpouseWorkplace duringChildbirthLeave beyondApplicableMaternityPeriod furtherReunionThirtyDays", "femaleEmployee && atSpouseWorkplace && duringChildbirthLeave && beyondApplicableMaternityPeriod && furtherReunionThirtyDays", "须已超过按条文及附加情形确定的产假期且继续团聚三十天，核对视为探亲假的条件，不推定费用获准报销，链接仅取显示文字", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    # 条文补录45701 起
    ["产前诊断后向夫妻双方说明的职责", "经产前诊断，胎儿患有严重遗传性疾病或者有严重缺陷的，孕妇患严重疾病继续妊娠可能危及孕妇生命安全或者严重危害孕妇健康的，医师应当向夫妻双方说明情况，并提出终止妊娠的医学意见。", "prenatalDiagnosis seriousHereditaryCondition seriousFetalDefect seriousMaternalIllness riskToLife severeRiskToHealth", "prenatalDiagnosis && (seriousHereditaryCondition || seriousFetalDefect || (seriousMaternalIllness && (riskToLife || severeRiskToHealth)))", "仅核对医师的告知义务，后两项风险均指继续妊娠对孕妇的影响，诊断及风险由外部给定，不作医疗判断", ["100101", "100110", "101000", "110000"], ["001000", "100000", "100001", "100100"]],
    ["已依法处置动物的藏匿转移禁令", "禁止藏匿、转移、盗挖已被依法隔离、查封、扣押、处理的染疫、疑似染疫、病死、死因不明的动物和染疫、腐败变质、有病理变化的动物产品；", "lawfullyRestrictedAnimal infected suspected diedOfDisease unknownCauseOfDeath concealing transferring", "lawfullyRestrictedAnimal && (infected || suspected || diedOfDisease || unknownCauseOfDeath) && (concealing || transferring)", "只核对已经依法隔离、查封、扣押或处理的动物在列明状态下的两类禁止行为，不涉及动物产品", ["1000101", "1000110", "1001001", "1001010", "1010001", "1010010", "1100001", "1100010"], ["0000101", "1000001", "1000100"]],
    ["无法无害化处理时的法定后续责任", "对染疫、病死、死因不明的畜禽以及其他不符合涉及人体健康和生命安全的强制性标准的畜产品，必须进行无害化处理，无法进行无害化处理的应当及时销毁。", "coveredLivestockOrProduct cannotRenderHarmless", "coveredLivestockOrProduct && cannotRenderHarmless", "限条列畜禽及其他不符合有关强制性标准的畜产品，仅核对触发及时销毁责任的前提", ["11"], ["01", "10"]],
    ["警务辅助人员泄密禁令的适用分支", "警务辅助人员不得有下列行为:（一）散布有损宪法权威、中国共产党领导和国家声誉的言论，组织或者参加旨在反对宪法、中国共产党领导和国家的集会、游行、示威等活动；（二）泄露国家秘密、工作秘密或者因工作知悉的商业秘密、个人隐私和信息；", "auxiliaryOfficer disclosed stateSecret workSecret knownThroughWork businessSecret personalPrivacy personalInformation", "auxiliaryOfficer && disclosed && (stateSecret || workSecret || (knownThroughWork && (businessSecret || personalPrivacy || personalInformation)))", "仅译第二项，商业秘密和个人隐私信息限因工作知悉，不判断信息密级及其他责任", ["11001001", "11001010", "11001100", "11010000", "11100000"], ["01010000", "10010000", "11000000", "11000001", "11001000"]],
    ["非医学需要的性别鉴定与终止妊娠定义", "本条例所称非医学需要的胎儿性别鉴定和选择性别人工终止妊娠，是指除怀疑胎儿可能有伴性遗传病外，所进行的胎儿性别鉴定和选择性别人工终止妊娠。", "fetalSexIdentification sexSelectiveTermination suspectedSexLinkedCondition", "(fetalSexIdentification || sexSelectiveTermination) && !suspectedSexLinkedCondition", "仅核对本条例定义的范围，伴性遗传病疑虑由外部认定，不推导医学建议或许可", ["010", "100"], ["000", "011"]],
    ["产前诊断后医务人员向双方说明情况的条件", "经产前诊断，胎儿患有严重遗传性疾病或有严重缺陷的，以及孕妇因患严重疾病继续妊娠可能危及生命安全或严重影响胎儿正常发育的，医疗保健人员应向夫妻双方说明情况，并提出终止妊娠的书面医学意见。", "prenatalDiagnosis seriousInheritedDisease severeDefect seriousMaternalDisease threatensLife seriouslyImpairsFetalDevelopment", "prenatalDiagnosis && (seriousInheritedDisease || severeDefect || (seriousMaternalDisease && (threatensLife || seriouslyImpairsFetalDevelopment)))", "仅译医疗保健人员的说明职责，末两项为继续妊娠造成的风险，外部医学判定作为输入，书面意见另计", ["100101", "100110", "101000", "110000"], ["001000", "100000", "100001", "100100"]],
    # 条文补录46101 起
    ["江苏中药制剂管理的患者委托排除项", "（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的汤剂、丸剂、散剂、丹、锭等制品；", "patientCommission physicianPrescription individualPrescription traditionalProcess coveredPreparation", "patientCommission && physicianPrescription && individualPrescription && traditionalProcess && coveredPreparation", "本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，仅译第三项，须一人一方且制品属所列传统工艺范围，其他排除情形另计", ["11111"], ["01111", "10111", "11011", "11101", "11110"]],
    ["浙江中药制剂管理的患者委托排除项", "（三）受患者委托，按照医师开具的处方（一人一方）应用中药传统工艺加工成的制品；", "patientCommission physicianPrescription individualPrescription traditionalProcess", "patientCommission && physicianPrescription && individualPrescription && traditionalProcess", "本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，只译受托按医师处方一人一方的第三项，传统工艺的认定由外部给定", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["河北中药制剂管理的患者委托排除项", "（三）受患者委托，医疗机构按照医师为该患者开具的处方应用中药传统工艺加工而成的制品。", "patientCommission medicalInstitution physicianPrescribedForSamePatient traditionalProcess", "patientCommission && medicalInstitution && physicianPrescribedForSamePatient && traditionalProcess", "本条首句为「以下情形不作为医疗机构中药制剂管理」，第三项要求医疗机构受患者委托，并依该患者的医师处方采用传统工艺", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["内蒙古中药制剂管理的患者委托排除项", "（三）受患者委托，按照本医疗机构医师处方应用煅、煨、炒、炙、烘、焙、漂、洗、泡、蒸、煮、烫、润、淬、水飞等中药传统工艺加工而成的制品。", "patientCommission prescriberAtSameInstitution traditionalProcess", "patientCommission && prescriberAtSameInstitution && traditionalProcess", "本条首句为「下列情形不作为医疗机构中药制剂管理」，仅核对受托、按本医疗机构医师处方及传统工艺条件，不作工艺判断", ["111"], ["011", "101", "110"]],
    ["安徽中药制剂管理的患者委托排除项", "（三）受患者委托，按医师处方（一人一方）应用中药传统工艺加工而成的制品；", "patientCommission physicianPrescription individualPrescription traditionalProcess", "patientCommission && physicianPrescription && individualPrescription && traditionalProcess", "本条首句为「以下情形不作为医疗机构中药制剂管理」，仅译第三项，核对患者委托、医师处方、一人一方及传统工艺", ["1111"], ["0111", "1011", "1101", "1110"]],
    ["贵州中药制剂管理的患者委托排除项", "（三）受患者委托，按照医师处方（一人一方）应用中药传统工艺加工而成的制品；", "patientCommission physicianPrescription individualPrescription traditionalProcess", "patientCommission && physicianPrescription && individualPrescription && traditionalProcess", "本条首句为「符合下列情形之一的，不纳入医疗机构中药制剂管理」，仅译第三项，一人一方和传统工艺均须外部确认", ["1111"], ["0111", "1011", "1101", "1110"]],
    # 条文补录 46401 起
    ["分项核对（监测管理义务的主体）", "艾滋病病原携带者、抗体阳性者以及与上述两种人员密切接触者必须按照艾滋病监测管理的有关规定，接受下列部分或者全部措施：", "carrier antibodyPositive closeContact", "carrier || (antibodyPositive || closeContact)", "按本条原文核对携带者、抗体阳性者及与这两类人员密切接触者，具体措施和适用范围另核", ["111", "110", "101", "100", "011"], ["000"]],
    ["分项核对（金融机构资产冻结处罚转引）", "金融机构和特定非金融机构对国家反恐怖主义工作领导机构的办事机构公告的恐怖活动组织和人员的资金或者其他资产，未立即冻结，造成有关资金或者其他资产转移等严重后果，或者一年内两次以上未依法立即冻结恐怖活动组织和人员的资金或者其他资产的，按照反恐怖主义法第八十三条规定的情节严重的情形予以处罚。", "financialInstitution designatedNonfinancial publicListAssets missedImmediateFreeze graveConsequence repeatedWithinYear", "(financialInstitution || designatedNonfinancial) && (publicListAssets && ((missedImmediateFreeze && graveConsequence) || repeatedWithinYear))", "限公告所涉资产。两个法定分支分别为未立即冻结且后果严重，或一年内至少两次未依法立即冻结。只译转引第八十三条情节严重的条件", ["111111", "111110", "111101", "111011", "111001"], ["111100", "111010", "111000", "110111", "110110"]],
    ["分项核对（非客运船舶载客出海禁令）", "（七）非客运船舶载客出海；", "nonPassengerVessel carriesPassengers goesToSea", "nonPassengerVessel && (carriesPassengers && goesToSea)", "仅译本条第七项所禁行为，主体为出海船舶及其生产作业人员，其余各项另计", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（转停产时的购销管理转引）", "使用易制毒化学品的单位因转产或者停产，处理非药品类易制毒化学品的，按照《易制毒化学品管理条例》规定的购销行为管理。", "userUnit changesProduction stopsProduction handlesNonDrugClass", "userUnit && ((changesProduction || stopsProduction) && handlesNonDrugClass)", "仅判断使用单位因转产或停产处理非药品类管制化学品时适用购销行为管理的分支", ["1111", "1101", "1011"], ["1110", "1100", "1010", "1001", "1000"]],
    ["分项核对（中药饮片再加工的处方条件）", "根据临床用药需要，医疗机构可以凭本医疗机构医师的处方", "clinicalNeed institution ownPhysicianPrescription", "clinicalNeed && (institution && ownPhysicianPrescription)", "仅译医疗机构因临床用药需要、凭本机构医师处方的许可前提，不推断制品种类和其他条件", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（矿山企业用品标准）", "矿山企业使用的下列设备、器材和防护用品，必须符合国家安全标准或者行业安全标准：", "listedItem nationalStandard industryStandard", "listedItem && (nationalStandard || industryStandard)", "矿山企业使用的物品是否列入本条由外部认定，仅译国家或行业安全标准二选一的合规要求", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（防火制度缺项）", "（二）防火安全制度；", "unitNeedsFireRegime hasFireRegime", "unitNeedsFireRegime && !hasFireRegime", "限单位根据需要应当建立健全本条第二项防火安全制度且尚未建立健全的情形，其他制度另计", ["10"], ["11", "01", "00"]],
    ["分项核对（禁用药剂）", "禁止使用国家明令禁止的药剂，防止污染环境。", "usesAgent nationallyProhibited", "usesAgent && nationallyProhibited", "仅译林业有害生物防治中国家明令禁止药剂的使用禁令，目录与行为事实须分别查明", ["11"], ["10", "01", "00"]],
    ["分项核对（检疫凭证缺项）", "依法需要实施检疫的林产品，应当附具检疫合格证明。", "forestProduct quarantineRequired hasCertificate", "forestProduct && (quarantineRequired && !hasCertificate)", "仅译依法需要检疫的林产品未附具检疫合格证明的情形", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（非军事用途限制）", "军事设施管理单位不得将军事设施用于非军事目的，但是因执行抢险救灾等紧急任务的除外。", "managingUnit nonMilitaryUse urgentDuty", "managingUnit && (nonMilitaryUse && !urgentDuty)", "仅译管理单位不得改变用途的分支，因抢险救灾等紧急任务而使用的情形明确排除", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（动物防疫合格证发给）", "前款规定的场所符合国家和省畜牧兽医行政管理部门规定的动物防疫条件的，由县级以上动物防疫监督机构发给动物防疫合格证。", "specifiedPremises nationalConditions provincialConditions issuingAuthority", "specifiedPremises && (nationalConditions && (provincialConditions && issuingAuthority))", "限前款场所已符合国家及省主管部门规定的条件时，核对县级以上动物防疫监督机构发证的职责，具体标准由外部认定", ["1111"], ["1110", "1101", "1100", "1011", "1010"]],
    ["分项核对（道地种性与保护种类）", "在保持道地种性前提下，鼓励利用现代科学技术进行保护种类的种质资源创新、品种复壮、品种改良等培育活动。", "preservesLocalTraits protectedType modernTechnology listedActivity", "preservesLocalTraits && (protectedType && (modernTechnology && listedActivity))", "只译受鼓励的保护种类培育活动，须保持道地种性并采用现代科学技术，活动类别由外部按列举核定", ["1111"], ["1110", "1101", "1100", "1011", "1010"]],
    ["分项核对（森林防火车辆通行费豁免）", "森林防火专用车辆执行森林防火任务时，免缴车辆通行费。", "dedicatedForestFireVehicle performingForestFireDuty", "dedicatedForestFireVehicle && performingForestFireDuty", "仅译专用车辆在执行森林防火任务时免缴车辆通行费的分支", ["11"], ["10", "01", "00"]],
    ["分项核对（接收凭证不全）", "（二）凭有效的检疫证明、畜禽标识接收动物；", "designatedOrCentralSite receivesAnimal validCertificate livestockIdentification", "designatedOrCentralSite && (receivesAnimal && (!validCertificate || !livestockIdentification))", "限动物定点或集中屠宰场所接收动物时缺少有效检疫证明或畜禽标识的第二项情形", ["1110", "1101", "1100"], ["1111", "1011", "1010", "1001", "1000"]],
    ["分项核对（拒不改正与调查延误）", "电信、互联网、金融业务经营者、服务提供者未落实实名查验、身份信息存储管理等制度，经主管部门责令改正后仍拒不改正，造成涉嫌恐怖活动调查延误的，按照《中华人民共和国反恐怖主义法》第八十六条第一款规定的情节严重的情形予以处罚。", "coveredProvider systemOmitted correctionOrdered stillRefuses causedDelay", "coveredProvider && (systemOmitted && (correctionOrdered && (stillRefuses && causedDelay)))", "限所列经营者或服务提供者，须未落实列明制度、经主管部门责令改正后仍拒不改正且导致所指调查延误，只判断转引情节严重分支", ["11111"], ["11110", "11101", "11100", "11011", "11010"]],
    ["分项核对（后建单位迁建责任）", "已经建成的建筑设施之间不符合防火、防爆安全距离要求的，由后建单位负责迁建。", "existingFacilities separationFails builtLater", "existingFacilities && (separationFails && builtLater)", "仅译既有设施之间防火防爆安全距离经依法认定不合要求时由后建单位负责迁建，技术认定由外部给定", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（科研立项基本条件）", "与实验动物有关的科研立项，科技成果的验收、鉴定、评奖，进行检定检验和以实验动物为原料或者载体生产产品的，应当把使用合格实验动物和具备相应等级的动物实验环境设施作为基本条件。", "projectOrEvaluation qualifiedAnimals adequateFacilities", "projectOrEvaluation && (qualifiedAnimals && adequateFacilities)", "只译与实验动物相关的科研立项或科技成果验收、鉴定、评奖须满足的两项基本条件，合格和等级均由外部确认，不推断审批结论", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（知情不拒绝）", "知情不拒绝原则，是指艾滋病检测机构在明确告知公民提供艾滋病检测服务前提下，公民不提出拒绝的，即视为同意接受检测。", "explicitNotice byTestingAgency declined", "explicitNotice && (byTestingAgency && !declined)", "仅译检测机构明确告知提供该项检测服务且公民没有提出拒绝时视为同意，告知和未拒绝须有明确事实", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（登记许可缺项）", "生产以农药为原药的卫生杀灭病媒生物药品，需进行农药登记和取得农药生产许可证。", "withinCategory registration license", "withinCategory && (!registration || !license)", "仅译本条第二句所指生产情形欠缺农药登记或农药生产许可证的分支，是否属于本类由外部核实", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（标志牌保护）", "移动、损坏标志牌；", "coveredSign movesSign damagesSign", "coveredSign && (movesSign || damagesSign)", "只译第七项禁止移动或损坏电力线路设施标志牌的分支，所属设施由外部确认", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（异常反应定义）", "预防接种异常反应，是指合格的疫苗在实施规范接种过程中或者实施规范接种后造成受种者机体组织器官、功能损害，相关各方均无过错的药品不良反应。", "qualifyingProduct duringOrAfterRegularVaccination causedInjury allWithoutFault adverseDrugReaction", "qualifyingProduct && (duringOrAfterRegularVaccination && (causedInjury && (allWithoutFault && adverseDrugReaction)))", "依本条核对产品合格、规范接种中或之后、因果损害、各方无过错及药品不良反应，专业认定由外部给定", ["11111"], ["11110", "11101", "11100", "11011", "11010"]],
    ["分项核对（权属变更备案缺项）", "设置人民防空警报设施的建筑物权属发生变更的，应当向所在地的县（市、区）人民防空主管部门办理备案手续。", "coveredBuilding ownershipChange filingAtLocalAuthority", "coveredBuilding && (ownershipChange && !filingAtLocalAuthority)", "限该类建筑物权属变更时未向所在地县级人民防空主管部门办理备案的情形", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（法院认定权限）", "中级以上人民法院在审判刑事案件的过程中，可以依法认定恐怖活动组织和人员。", "intermediateOrHigher criminalTrial lawfulBasis", "intermediateOrHigher && (criminalTrial && lawfulBasis)", "仅译中级以上人民法院在刑事案件审判过程中可以依法认定所列组织和人员的权限，公告程序另计", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（教育改造对象首项）", "下列恐怖活动罪犯、极端主义罪犯由监狱、看守所、社区矫正机构等分别进行教育改造、矫正：（一）被判处有期徒刑以上刑罚的；", "specifiedOffender fixedTermOrHigher", "specifiedOffender && fixedTermOrHigher", "仅判断两类罪犯中被判处有期徒刑以上刑罚的第一项，具体执行机关与其他刑罚另核", ["11"], ["10", "01", "00"]],
    ["分项核对（单独关押第三项）", "下列恐怖活动罪犯、极端主义罪犯由监狱、看守所单独关押：（一）恐怖活动、极端主义犯罪组织中的首要分子、共同犯罪中的主犯和罪行重大的；（二）服刑期间又犯罪或煽动、教唆其他罪犯违法犯罪的；（三）对抗教育改造且有暴力倾向的。", "specifiedOffender resistsEducation violentTendency", "specifiedOffender && (resistsEducation && violentTendency)", "仅译本条两类罪犯对抗教育改造且有暴力倾向的分支，由外部认定事实，前两项另计", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（第八十条转引）", "实施下列行为之一，情节轻微，尚不构成犯罪的，依照《中华人民共和国反恐怖主义法》第八十条的规定处罚：", "listedConduct minorCircumstances constitutesCrime", "listedConduct && (minorCircumstances && !constitutesCrime)", "所列任一行为已成立且情节轻微、尚不构成犯罪，具体行为和事实判断由外部给定", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（第八十一条转引首项）", "实施下列行为之一，情节轻微，尚不构成犯罪的，依照《中华人民共和国反恐怖主义法》第八十一条的规定处罚：（一）干涉他人宗教信仰自由的;", "interferesWithReligion minorCircumstances constitutesCrime", "interferesWithReligion && (minorCircumstances && !constitutesCrime)", "仅译干涉他人宗教信仰自由且情节轻微、尚不构成犯罪的分支", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（第八十八条第二款转引）", "特殊敏感时期、大型活动举办期间、突发紧急事件情况下，重点目标的管理单位和有关单位有下列情形之一的，依照《中华人民共和国反恐怖主义法》第八十八条第二款的规定处罚：", "sensitivePeriod majorEvent emergency coveredUnit listedCircumstance", "(sensitivePeriod || (majorEvent || emergency)) && (coveredUnit && listedCircumstance)", "限特殊敏感时期、大型活动举办期间或突发紧急事件情况下，相关单位有本条所列情形之一", ["11111", "11011", "10111", "10011", "01111"], ["11110", "11101", "11100", "11010", "11001"]],
    ["分项核对（第八十八条第一款转引）", "城市公交、轨道交通、铁路、民航等营运单位有下列情形之一的，依照《中华人民共和国反恐怖主义法》第八十八条第一款的规定处罚：", "coveredOperator listedCircumstance", "coveredOperator && listedCircumstance", "限本条列举范围内的营运单位且有本条所列情形之一，具体事实由外部认定", ["11"], ["10", "01", "00"]],
    ["分项核对（非重点单位的重要部位认定）", "未列为治安保卫重点单位的其他单位（以下统称治安保卫非重点单位）应当将下列部位、场所确定为治安保卫重要部位：", "withinCoveredUnits keyUnit listedPart", "withinCoveredUnits && (!keyUnit && listedPart)", "仅核对本条例适用单位未列为重点单位且对象已满足本条任一列举时的认定义务，具体地点另行认定", ["101"], ["111", "110", "100", "011", "010"]],
    ["分项核对（科研例外）", "但因科学研究，确需网捕、电子诱捕的除外。", "scientificResearch netsNecessary electronicCaptureNecessary", "scientificResearch && (netsNecessary || electronicCaptureNecessary)", "仅译本条对因科学研究确需所列方式的除外条件，不推定满足其他许可", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（紧急报告缺项）", "重要经济目标遭空袭时，重要经济目标单位应当立即向所在地人民防空指挥部报告情况，", "coveredUnit eventOccurred reportedImmediately properRecipient", "coveredUnit && (eventOccurred && (!reportedImmediately || !properRecipient))", "只译本条报告义务，事件及主体均已确定时核对是否立即向规定的属地机关报告，其他事项另计", ["1110", "1101", "1100"], ["1111", "1011", "1010", "1001", "1000"]],
    ["分项核对（行前教育免于重复）", "两年内再次出国(境)的，可以不重复开展行前教育。", "coveredGroup priorEducation travelsAgainWithinTwoYears", "coveredGroup && (priorEducation && travelsAgainWithinTwoYears)", "仅译本条所列团组与人员已接受行前教育且两年内再次出国境时可以不重复的情形，日期由外部核定", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（物种保护和科研例外）", "但因物种保护、科学研究确需网捕、电子诱捕以及植保作业等除外。", "speciesConservation research needsListedMethod", "(speciesConservation || research) && needsListedMethod", "只核对因物种保护或科学研究确需条文明列两种方式之一的分支，植保作业等另计", ["111", "101", "011"], ["110", "100", "010", "001", "000"]],
    ["分项核对（伴生放射性矿的定义条件）", "（二）伴生放射性矿，是指列入伴生放射性矿开发利用辐射环境管理名录，含有较高水平天然放射性核素浓度的稀土矿、磷酸盐矿等非铀矿。", "inCatalogue elevatedNaturalConcentration nonUraniumMineral", "inCatalogue && (elevatedNaturalConcentration && nonUraniumMineral)", "仅译第二项中的名录、较高水平和非铀矿三个条件，专业认定和名录归属均由外部给定", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（医源性传播的法定关系）", "医源性传播，是指由于医疗活动的开展而引起的某些传染病传播。", "coveredInfectiousSpread causedByMedicalActivity", "coveredInfectiousSpread && causedByMedicalActivity", "只译定义首句限定的传播事件与医疗活动间因果关系，由外部给定相应事件类别和因果认定", ["11"], ["10", "01", "00"]],
    ["分项核对（目的和行为要件）", "根据《中华人民共和国反恐怖主义法》第三条规定，出于恐怖主义目的，实施下列行为之一的，认定为恐怖活动：", "specifiedPurpose oneListedAct", "specifiedPurpose && oneListedAct", "仅译总句中法定目的与所列任一行为的合取关系，是否满足各项不得由本定义推定", ["11"], ["10", "01", "00"]],
    ["分项核对（科研教学例外）", "禁止采集或者使用未经艾滋病检测或者艾滋病检测阳性的人体组织、器官、细胞、骨髓、精液等，但用于艾滋病防治科研、教学的除外。", "coveredMaterial collectionOrUse untested positive specifiedResearchOrTeaching", "coveredMaterial && (collectionOrUse && ((untested || positive) && !specifiedResearchOrTeaching))", "仅核对采集或使用本条所列材料的禁令，未经检测或检测阳性均属该分支，原文明确例外限于艾滋病防治科研、教学用途，其他规范另计", ["11110", "11100", "11010"], ["11111", "11101", "11011", "11001", "11000"]],
    ["分项核对（科研教学例外）", "不得采集或者使用未经艾滋病检测或者艾滋病检测阳性的人体组织、器官、细胞、骨髓、精液等，但是用于艾滋病防治科研、教学的除外。", "coveredMaterial collectionOrUse untested positive specifiedResearchOrTeaching", "coveredMaterial && (collectionOrUse && ((untested || positive) && !specifiedResearchOrTeaching))", "仅核对采集或使用本条所列材料的禁令，未经检测或检测阳性均属该分支，原文明确例外限于艾滋病防治科研、教学用途，其他规范另计", ["11110", "11100", "11010"], ["11111", "11101", "11011", "11001", "11000"]],
    ["分项核对（国家管理规定适用）", "应当遵守国家有关病原微生物实验室生物安全管理的规定。", "listedActivity meetsNationalRules", "listedActivity && !meetsNationalRules", "仅核对本条前段列明的活动未遵守所引国家生物安全管理规定的分支，活动是否列入和合规事实须从外部确认", ["10"], ["11", "01", "00"]],
    ["分项核对（转基因农作物种子定义）", "本条例所称转基因农作物种子，是指利用基因工程技术改变基因组构成并用于农业生产的种子。", "seed genomeChangedByGeneticEngineering agriculturalUse", "seed && (genomeChangedByGeneticEngineering && agriculturalUse)", "只译本条定义中种子、基因组构成经基因工程改变和农业用途三个条件，事实均由外部确认", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（通知义务缺项）", "可能危及军用通信线路安全的，应当通知有关单位采取防范措施。", "responsibleManager observesListedActivity riskEstablished notified", "responsibleManager && (observesListedActivity && (riskEstablished && !notified))", "仅译管理单位发现条文明列活动且可能危及线路安全而未通知有关单位的情形，不判定具体风险", ["1110"], ["1111", "1101", "1100", "1011", "1010"]],
    ["分项核对（建设同意要件）", "应当征得作战工程管理单位的上级主管军事机关和当地军事设施保护委员会同意，", "specifiedConstruction superiorConsent localCommitteeConsent", "specifiedConstruction && (!superiorConsent || !localCommitteeConsent)", "仅译该款所列建设活动中两项同意缺少任一项的情形，取得同意不足以推出其他条件已满足", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（军事管理区法定分类）", "军事管理区是指国家采取严格措施予以保护的军事设施区域。", "militaryFacilityArea classifiedStrictProtection", "militaryFacilityArea && classifiedStrictProtection", "仅译第二句定义，国家保护类别和设施区域性质均由外部认定，不推断具体区域及其措施", ["11"], ["10", "01", "00"]],
    ["分项核对（燃放禁令兜底项）", "（三）其他影响安全的燃放行为。", "fireworksDischarge otherCase impairsSafety", "fireworksDischarge && (otherCase && impairsSafety)", "仅译第三项所列其他影响安全的燃放行为，是否落入前两项及是否影响安全由外部核定", ["111"], ["110", "101", "100", "011", "010"]],
    # 条文补录 47101 起
    ["分项核对（法定状态转换）", "国家决定实施国防动员后，承担转产、扩大生产军品和维修保障任务的单位，应当由动员准备状态转入动员实施状态，", "nationalDecision assignedUnit enteredImplementation", "nationalDecision && (assignedUnit && !enteredImplementation)", "仅译国家决定实施国防动员后，承担原文明列任务的单位未由准备状态转入实施状态的情形，不涉及任务实施方式", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（群众和生产保障）", "保护群众，保卫生产。", "withinClause protectsPublic protectsProduction", "withinClause && (protectsPublic && protectsProduction)", "限民兵、预备役部队担负本条第三项的战时任务，只核对保护群众、保卫生产两项是否均已落实", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（环境污染禁令）", "禁止向人民防空工程内部及其孔口附近排放废水、废气和倾倒废弃物。", "coveredLocation wasteWater wasteGas dumpsWaste", "coveredLocation && (wasteWater || (wasteGas || dumpsWaste))", "只译第一句。地点须属工程内部或孔口附近，三个行为分别为排放废水、排放废气、倾倒废弃物", ["1111", "1110", "1101", "1100", "1011"], ["1000", "0111", "0110", "0101", "0100"]],
    ["分项核对（生产与社会秩序）", "保卫生产，维护社会治安。", "withinClause protectsProduction maintainsOrder", "withinClause && (protectsProduction && maintainsOrder)", "限民兵、预备役人员担负本条第三项的战时任务，只核对保卫生产、维护社会治安两项是否均已落实", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（重要部位定义的范围）", "本条例所称治安防范重要部位是指对公共交通运营工作等起关键作用的下列部位和场所：", "listedSite essentialForTransit", "listedSite && essentialForTransit", "仅核对属于本条明列范围并对公共交通运营等工作起关键作用的条件，具体场所由外部认定", ["11"], ["10", "01", "00"]],
    ["分项核对（属地报告缺项）", "应当报告所在地军事设施管理单位，", "coveredActivity reportedToLocalManager", "coveredActivity && !reportedToLocalManager", "限第二款所指活动，核对是否欠缺向所在地管理单位的报告，不涉及设施细节或后续审批", ["10"], ["11", "01", "00"]],
    ["分项核对（规划义务）", "建设单位应当按照人民防空警报建设规划要求，", "coveredProject developer compliesWithPlan", "coveredProject && (developer && !compliesWithPlan)", "仅核对本条所列项目建设单位未遵循所引规划要求的情形，项目范围和规划执行情况由外部核实", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（批准要件）", "军事管理区管理单位以外的人员、车辆、船舶、潜航器等进入军事管理区，应当经军事管理区管理单位批准。", "outsideParty coveredEntry approvalByManager", "outsideParty && (coveredEntry && !approvalByManager)", "仅核对末句所列外部主体进入该款区域时欠缺管理单位批准的情形，批准不等于满足全部要求", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（方案报批）", "具体方案由军级以上主管军事机关提出，按照规定程序报批划定。", "competentProposer submittedAsRequired", "competentProposer && submittedAsRequired", "仅核对方案是否由条文指定层级以上的主管机关提出并按程序报批，实体条件和审批结论另计", ["11"], ["10", "01", "00"]],
    ["分项核对（停留禁令）", "不得停留或者从事其他固定性活动。", "withinScope stays performsFixedActivity", "withinScope && (stays || performsFixedActivity)", "仅译本条第二款中所列境外人员在该款适用场合下的两类禁止行为，不判断通行资格", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（项目要求）", "人民防空工程应当具有可行的平战功能转换措施，", "coveredProject hasFeasibleMeasures", "coveredProject && !hasFeasibleMeasures", "仅译人民防空工程欠缺条文所要求的可行措施的情形，项目归属、可行性由外部确认，不涉及具体措施", ["10"], ["11", "01", "00"]],
    ["分项核对（定义的排除条件）", "没有划入军事禁区、军事管理区的其他军事设施安全保护范围，", "coveredFacility inClosedZone inManagedZone", "coveredFacility && (!inClosedZone && !inManagedZone)", "仅核对本条所指其他军事设施未划入禁区且未划入管理区这一限定，不判断边界或保护要求", ["100"], ["111", "110", "101", "011", "010"]],
    ["分项核对（一般禁令）", "禁止军事禁区管理单位以外的人员、车辆、船舶进入军事禁区。", "outsideParty enters hasApplicableException", "outsideParty && (enters && !hasApplicableException)", "仅译所列外部主体进入禁区且不适用第二句例外的情形。确需进入并取得相应批准的例外由外部给定", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（滞留限制）", "但不得在通道内滞留。", "withinScope remainsInPassage", "withinScope && remainsInPassage", "仅核对本条所列国境外人员在本条所指通道内滞留的分支，不推断其他许可", ["11"], ["10", "01", "00"]],
    ["分项核对（无偿要求）", "根据人民防空通信、警报建设规划，需设置通信、警报点的建筑物，应在其顶层无偿预留", "planRequiresPoint reserved chargesFee", "planRequiresPoint && (reserved && chargesFee)", "限按规划需设置相应点位的建筑物，只核对因本条规定的预留事项收取费用的情形，其余要求另核", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（监控系统设置义务）", "野外（室外）使用国家规定的Ⅰ类、Ⅱ类、Ⅲ类放射源，运输国家规定的一类、二类放射性物品的单位，应当建立放射源或者放射性物品运输在线监控系统。", "listedOutdoorUse listedTransport establishedRequiredSystem", "(listedOutdoorUse || listedTransport) && !establishedRequiredSystem", "两类主体分别按原文中不同分类的适用范围独立认定，仅译适用单位未建立相应系统的情形，技术内容另计", ["110", "100", "010"], ["111", "101", "011", "001", "000"]],
    ["分项核对（照护职责）", "做好狂犬病患者的隔离、监护工作，", "withinScope isolation care", "withinScope && (isolation && care)", "仅译条文所列两项职责是否均已履行，患者认定和履行事实由外部给定，不涉及诊疗措施", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（一般保护义务）", "不得危害军事设施的安全和使用效能。", "coveredActivity harmsSafety harmsUse", "coveredActivity && (harmsSafety || harmsUse)", "限条文指明的地点与活动，仅译不得危害安全或使用效能的要求，适用与影响由外部确认", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（单位落实责任）", "水利工程、集中式饮用水水源、公共供水企业、自来水厂等单位应当落实反恐怖主义安全防范措施，", "coveredUnit fulfilledDuty", "coveredUnit && !fulfilledDuty", "限原文列举范围内的单位，核对首句规定的落实义务缺项，具体措施另计", ["10"], ["11", "01", "00"]],
    ["分项核对（适用对象范围）", "发现儿童计划免疫相关疾病麻疹、脊髓灰质炎、白喉等有流行指征时，应当对患者周围适龄儿童", "epidemicIndication inPatientVicinity ageEligible", "epidemicIndication && (inPatientVicinity && ageEligible)", "仅译本条所列疾病有流行指征时所涉儿童的范围，专业判断均由外部给定，不判断个人医学适宜性", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（规程适用）", "应当按井控操作规程操作，", "coveredOperation followsRequiredCode", "coveredOperation && !followsRequiredCode", "仅译本条列明作业未遵循井控操作规程的情形，作业与合规事实由外部给定", ["10"], ["11", "01", "00"]],
    ["分项核对（定义中的用途条件）", "本条例所称的烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的", "isFinishedProduct isListedMaterial designatedUse", "isFinishedProduct || (isListedMaterial && designatedUse)", "仅译烟花爆竹制品或条文所指物品用于生产烟花爆竹的两类情形，物品归类由外部给定，不涉及制作方式", ["111", "110", "101", "100", "011"], ["010", "001", "000"]],
    ["分项核对（证件核对）", "应当依法取得《民用爆炸物品生产许可证》《民用爆炸物品安全生产许可证》后，", "specifiedCase productionLicence safetyLicence", "specifiedCase && (!productionLicence || !safetyLicence)", "仅核对前半句所涉单位是否缺少两项法定证件之一，未判断其余许可或行为", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（划定职责）", "下列军事禁区应当在其外围划定安全控制范围：", "listedArea designationMade", "listedArea && !designationMade", "仅核对首句所指列举对象与未落实划定职责的情形，归类由外部给定，不涉及选址、边界或具体标准", ["10"], ["11", "01", "00"]],
    ["分项核对（划定职责）", "下列军事禁区应在其外围划定安全控制范围：", "listedArea designationMade", "listedArea && !designationMade", "仅核对首句所指列举对象与未落实划定职责的情形，归类由外部给定，不涉及选址、边界或具体标准", ["10"], ["11", "01", "00"]],
    ["分项核对（狩猎禁止条件）", "等危害人畜安全的方法狩猎。", "hunting endangersPeople endangersLivestock", "hunting && (endangersPeople || endangersLivestock)", "仅译原文所禁的危害人畜安全的狩猎方式，危害由外部认定，不据此判断未命中情形的合法性", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（建设行为限制）", "不得修筑围墙、设置铁丝网等障碍物。", "withinScope buildsWall installsOtherListedBarrier", "withinScope && (buildsWall || installsOtherListedBarrier)", "仅核对本条所指范围内修筑围墙或设置其他明列障碍物的禁令，适用范围由外部确认", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（用火限制）", "禁止从事烧窑、烧荒、", "withinScope harmful kilnBurning fieldBurning", "withinScope && (harmful && (kilnBurning || fieldBurning))", "仅译条文所指范围内危害安全的烧窑、烧荒两个分支，范围及影响由外部给定", ["1111", "1110", "1101"], ["1100", "1011", "1010", "1001", "1000"]],
    ["分项核对（标准适用）", "实验动物生产环境设施应当符合不同等级实验动物标准要求。", "coveredFacility applicableStandardMet", "coveredFacility && !applicableStandardMet", "仅译首句规定的环境设施未满足所属等级适用标准的情形，等级和标准符合性由外部判定，不涉及技术操作", ["10"], ["11", "01", "00"]],
    # 条文补录 48101 起
    ["分项核对（综合津贴）", "本市建立与经济社会发展水平相适应的统一的老年综合津贴制度，对符合条件的老年人，按照不同年龄段提供涵盖高龄营养、交通出行等方面需求的津贴，逐步提高老年人的社会福利水平。", "senior eligible ageBandUsed", "senior && (eligible && !ageBandUsed)", "限符合条件的老年人，核对是否欠缺分年龄段提供津贴的要求。具体资格与标准另核", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（企业管理责任）", "使用电动自行车从事快递、外卖等经营活动的企业应当落实安全生产主体责任，对本单位所属的电动自行车驾驶人以及用于本单位业务经营的电动自行车进行管理，", "inScope managesRiders managesBikes", "inScope && (!managesRiders || !managesBikes)", "限本条适用企业，核对所属驾驶人和用于本企业经营的电动自行车管理有无缺项", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（整改分工）", "对监督检查中发现的问题，市交通运输行政主管部门应当提出整改意见，轨道交通经营单位应当按照要求予以落实。", "issue advice implementation", "issue && (!advice || !implementation)", "监督检查发现问题后，分别核对市交通运输主管部门提出整改意见和经营单位按要求落实的职责", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（自行车例外）", "自行车（妥善包装且符合携带行李规定的折叠自行车除外）", "folding packed baggageRules", "folding && (packed && baggageRules)", "仅译自行车分支的例外，须为折叠自行车、妥善包装并符合携带行李规定。其他要求另核", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（公安机关职责）", "公安机关应当对轨道交通安全检查工作进行指导、检查和监督，", "guidance inspection oversight", "guidance && (inspection && oversight)", "仅核对指导、检查和监督三项行政职责，不涉及具体实施方式", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（出租限制）", "不得向无法提供合法有效身份证明的个人，或者未经监护人同意向不满十六周岁的未成年人出租房屋。", "renting identityUnavailable underSixteen guardianConsent", "renting && (identityUnavailable || (underSixteen && !guardianConsent))", "出租给个人时，核对无法提供合法有效身份证明或未满十六周岁且未经监护人同意的两个分支", ["1111", "1110", "1101", "1100", "1010"], ["1011", "1001", "1000", "0111", "0110"]],
    ["分项核对（联络方式）", "住房按间出租的，出租人除应当遵守本条例第二十一条规定外，还应当确定联络人员，并向物业服务企业或者业主委员会提供联络人员的联系方式；未委托物业服务企业实施物业管理且未成立业主委员会的，向村（居）民委员会提供联系方式。", "rentedByRoom serviceEntrusted ownersCommittee sentToResidents", "rentedByRoom && (!serviceEntrusted && (!ownersCommittee && !sentToResidents))", "只核对按间出租且未委托物业服务企业管理、未成立业主委员会时，欠缺向村居民委员会提供联络方式的情形", ["1000"], ["1111", "1110", "1101", "1100", "1011"]],
    ["分项核对（书面告知）", "相关公用事业经营企业发现租赁当事人违规使用电气、燃气设施存在安全隐患的，应当书面告知其及时采取措施消除隐患。", "irregularUse hazardDiscovered writtenNotice", "irregularUse && (hazardDiscovered && !writtenNotice)", "限本条相关公用事业经营企业，核对发现租赁当事人违规使用设施存在隐患后未按原文书面告知的情形", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（联系方式罚款的前提）", "违反本条例第二十二条第一款规定，出租人未向物业服务企业、业主委员会或者村（居）民委员会提供联络人员联系方式的，由公安机关责令限期改正；逾期未改正的，处二百元以上五百元以下罚款。", "missingContact correctionOrdered overdue", "missingContact && (correctionOrdered && overdue)", "仅限第一款未提供联络人联系方式、已被责令限期改正且逾期未改正的分支，金额另核", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（监督对象）", "文化行政主管等部门应当依法对城市书房日常运行情况进行监督管理，保障公共文化设施和公众活动的安全。", "publicFacilities publicActivities", "publicFacilities && publicActivities", "只核对文化行政主管等部门保障公共文化设施和公众活动两方面安全的职责", ["11"], ["10", "01", "00"]],
    ["分项核对（禁烧事项）", "（五）焚烧秸秆、废弃物", "protectedArea burnsStraw burnsWaste", "protectedArea && (burnsStraw || burnsWaste)", "限特别保护区，仅译第五项明列的焚烧秸秆、废弃物两个行为", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（报告义务）", "情节严重的，报告公安机关依法处理。", "specifiedConduct serious reported", "specifiedConduct && (serious && !reported)", "仅核对本句所指情形达到严重程度时是否欠缺向公安机关报告，具体事由和程度均由外部核实", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（乘车秩序）", "（四）强行上下车；", "forceBoard forceAlight", "forceBoard || forceAlight", "仅译第四项强行上车或强行下车两类禁止行为", ["11", "10", "01"], ["00"]],
    ["分项核对（托育机构职责）", "托育机构应当履行安全管理主体责任，建立健全安全保卫、消防、设施设备、食品药品等安全管理和安全责任制度，", "childcare safetyManagement accountability", "childcare && (!safetyManagement || !accountability)", "仅核对是否建立健全条文要求的安全管理制度和安全责任制度", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（古树定义）", "本条例所称古树为百年以上树龄的树木", "tree atLeastCentury", "tree && atLeastCentury", "仅译树龄满一百年的古树定义，包含一百年整，树龄由外部核实。名木另核", ["11"], ["10", "01", "00"]],
    ["分项核对（备案事项）", "运营单位应当将安全防护措施及专项整改方案报运营管理机构备案。", "inScope measuresFiled planFiled", "inScope && (!measuresFiled || !planFiled)", "限适用的运营单位，向运营管理机构备案的两项材料缺一即命中", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（乘车秩序）", "禁止下列危及轨道交通运营安全的行为：（一）非法拦截列车，阻碍屏蔽门、车门关闭，强行上下车；", "forceBoard forceAlight", "forceBoard || forceAlight", "只译第一项中的强行上车或强行下车，不排除同项其他行为", ["11", "10", "01"], ["00"]],
    ["分项核对（目录公布）", "禁止携带进站的物品目录，由公安机关会同交通运输主管部门制定并公告，", "jointlyDrafted announced", "jointlyDrafted && announced", "仅核对公安机关会同交通运输主管部门制定目录与公告两项职责", ["11"], ["10", "01", "00"]],
    ["分项核对（市级目录职责）", "禁止携带进站乘车的物品目录，由市公安机关会同市交通运输主管部门制定并公告。", "jointlyDrafted announced", "jointlyDrafted && announced", "仅核对市公安机关会同市交通运输主管部门制定并公告两项职责", ["11"], ["10", "01", "00"]],
    ["分项核对（行政监督职责）", "公安机关应当加强对安全检查工作的指导、检查和监督，", "guidance inspection oversight", "guidance && (inspection && oversight)", "仅核对公安机关加强指导、检查和监督三项职责", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（通行秩序）", "禁止在城市轨道交通车站站前广场、出入口周围五米范围内堆放杂物、摆摊设点、发放传单、乱停车辆、揽客拉客", "listedArea clutter stall flyers badParking soliciting", "listedArea && (clutter || (stall || (flyers || (badParking || soliciting))))", "只译第二句五类明列行为，限定范围由外部结合条文认定", ["111111", "111110", "111101", "111100", "111011"], ["100000", "011111", "011110", "011101", "011100"]],
    ["分项核对（设施设置）", "在城市轨道交通运营区域内设置广告设施或者商业网点，应当符合城市轨道交通车站规划布局方案和消防要求，不得影响城市轨道交通运营安全。", "inArea ad shop layout fireCode harmsSafety", "inArea && ((ad || shop) && (!layout || (!fireCode || harmsSafety)))", "限运营区域内广告设施或商业网点，核对未满足规划布局、消防要求或影响运营安全的分支", ["111111", "111101", "111100", "111011", "111010"], ["111110", "110110", "101110", "100111", "100110"]],
    ["分项核对（记录管理）", "城市轨道交通建设单位、运营单位应当建立安全风险分级管控和隐患排查治理双重预防机制，定期对城市轨道交通设施进行安全检查，并建立隐患排查、安全检查记录。", "builder operator hazardRecords inspectionRecords", "(builder || operator) && (!hazardRecords || !inspectionRecords)", "限建设单位或运营单位，核对隐患排查和安全检查记录有无缺项，其他职责另核", ["1110", "1101", "1100", "1010", "1001"], ["1111", "1011", "0111", "0011", "0010"]],
    ["分项核对（停运告知）", "（二）暂停部分车站、区段或者全线运营，未及时向有关部门报告或者向社会公告的。", "station segment fullLine reportMissing noticeMissing", "(station || (segment || fullLine)) && (reportMissing || noticeMissing)", "只核对第二项暂停运营的三种范围，以及报告或公告不及时的情形，处罚另核", ["11111", "11110", "11101", "11011", "11010"], ["11100", "11000", "10100", "10000", "01100"]],
    ["分项核对（继续发放条件）", "对在国家提倡一对夫妻生育一个子女期间符合政策的农村独生子女和两女家庭，按照规定继续发放奖励扶助金。", "policyPeriod rural policyCompliant onlyChild twoGirls", "policyPeriod && (rural && (policyCompliant && (onlyChild || twoGirls)))", "限指定政策期间符合政策的农村独生子女家庭或两女家庭，发放细节另核", ["11111", "11110", "11101"], ["11100", "11011", "11010", "11001", "11000"]],
    ["分项核对（奖励范围）", "在国家提倡一对夫妻生育一个子女期间，农村生育两个女孩并已绝育的夫妻，除享受第三十三条规定的奖励与优惠外，还领取不低于三千元的奖励费，", "coveredPeriod rural twoGirls specifiedStatus", "coveredPeriod && (rural && (twoGirls && specifiedStatus))", "仅译指定政策期间的农村夫妻、生育两个女孩、具备原文所列附加状态等条件，状态由外部认定，金额和其他待遇另核", ["1111"], ["1110", "1101", "1100", "1011", "1010"]],
    ["分项核对（职工待遇）", "女职工符合人口与计划生育有关规定终止妊娠，按照职工生育保险有关规定休假和享受生育津贴。", "employee qualifyingCase leaveBenefit allowance", "employee && (qualifyingCase && (!leaveBenefit || !allowance))", "限符合所引规定的女职工，仅核对休假与生育津贴两项待遇的缺项，专业事实由外部提供", ["1110", "1101", "1100"], ["1111", "1011", "1010", "1001", "1000"]],
    ["分项核对（公共秩序）", "对强行进站、拒不出站等扰乱公共秩序的，由公安机关依法处理。", "disorder forcedEntry refusesExit", "disorder && (forcedEntry || refusesExit)", "仅译公安机关依法处理的两类列举情形，是否扰乱公共秩序由外部判断", ["111", "110", "101"], ["100", "011", "010", "001", "000"]],
    ["分项核对（目录明示）", "禁止携带物品目录由轨道交通经营单位在车站醒目位置予以明示。", "operator displayed prominent", "operator && (!displayed || !prominent)", "仅核对经营单位是否在车站明示目录且位置醒目", ["110", "101", "100"], ["111", "011", "010", "001", "000"]],
    ["分项核对（逾期后果）", "轨道交通经营单位违反本条例规定，有下列行为之一的，由市交通运输行政主管部门责令限期改正；逾期不改正的，给予警告，可并处以一千元以上一万元以下罚款：", "listedViolation correctionOrdered overdue", "listedViolation && (correctionOrdered && overdue)", "限列举违法行为已被责令限期改正、逾期不改正时的警告分支，并处罚款是可选项", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（鉴定前提）", "经具有法定鉴定资格的组织按照规定程序鉴定确认，", "qualifiedBody requiredProcedure confirmed", "qualifiedBody && (requiredProcedure && confirmed)", "仅核对组织具备法定资格、遵守规定程序及作出鉴定确认，不判断医学事实或后续措施", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（假期待遇）", "在规定假期内照发工资，不影响福利待遇和全勤评奖。", "inLeave wages welfare attendanceAward", "inLeave && (!wages || (!welfare || !attendanceAward))", "只核对法定假期内照发工资、福利待遇和全勤评奖不受影响的缺项", ["1110", "1101", "1100", "1011", "1010"], ["1111", "0111", "0110", "0101", "0100"]],
    ["分项核对（休假工资）", "本条例所指的休假均为日历天数。休假期占用正常工作日的，所占用的工作日期间带薪。", "coveredLeave normalWorkday paid", "coveredLeave && (normalWorkday && !paid)", "按单日核对本条例休假占用正常工作日而未带薪的情形", ["110"], ["111", "101", "100", "011", "010"]],
    ["分项核对（采购使用禁令）", "（十）无标签的预包装食品、食品添加剂；", "canteen supplier purchase useProduct listedUnlabelled", "(canteen || supplier) && ((purchase || useProduct) && listedUnlabelled)", "仅核对学校食堂或供餐单位采购、使用第十项所列无标签物品的情形", ["11111", "11101", "11011", "10111", "10101"], ["11110", "11100", "11010", "11001", "11000"]],
    ["分项核对（备案审查）", "人民代表大会常务委员会组成人员对备案审查工作情况报告的审议意见，经人民代表大会常务委员会主任会议研究，连同备案审查工作情况报告，一并交由有关制定机关研究处理。", "meetingStudied opinionsSent reportSent", "meetingStudied && (opinionsSent && reportSent)", "核对主任会议研究后将审议意见连同报告一并交由有关制定机关研究处理，两项移交须针对同一事项", ["111"], ["110", "101", "100", "011", "010"]],
    ["分项核对（保健费范围）", "持有《独生子女父母光荣证》的城镇居民家庭，自领证之月起，每月发给独生子女保健费十元，至子女满十四周岁止。", "urban holdsCertificate fromIssueMonth beforeFourteen", "urban && (holdsCertificate && (fromIssueMonth && beforeFourteen))", "只核对持证城镇居民家庭、已到领证月且子女未满十四周岁的情形，不据此确定满龄当月的结算方式", ["1111"], ["1110", "1101", "1100", "1011", "1010"]],
]
WELFARE_TESTS_KINDS={row[0] for row in WELFARE_TESTS_ITEMS}
KINDS.update(WELFARE_TESTS_KINDS)
WELFARE_TESTS_INTRO='''import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

'''

def _commissioned_item(src):
    """在医疗机构中药制剂管理的排除清单中，单独核对患者委托这一项。"""
    heading, sep, tail = src.partition('（一）')
    if not sep or heading not in (
        '符合下列情形之一的，不纳入医疗机构中药制剂管理：',
        '以下情形不作为医疗机构中药制剂管理：',
        '下列情形不作为医疗机构中药制剂管理：',
    ):
        return src
    marker = '（三）受患者委托，'
    if tail.count(marker) != 1 or tail.count('（二）') != 1:
        return src
    before, _, after = tail.partition(marker)
    return marker + after if '（二）' in before else src

def welfare_tests_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    src=_visible_provision(src)
    src=_commissioned_item(src)
    src=_reviewed_excerpt(src)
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
    if kind.startswith('分项核对（'):
        proposition=re.sub(r'(!?)([A-Za-z][A-Za-z0-9_]*)', lambda m: m[2]+' = '+('false' if m[1] else 'true'), expr)
        proposition=proposition.replace('&&','∧').replace('||','∨')
        return f'''-- {note}。
def {name} ({fields} : Bool) : Bool :=
  {expr}
theorem rule_{tag} ({fields} : Bool) :
    {name} {fields} = true ↔ {proposition} := by
  simp [{name}]
{examples}'''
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
    # 条文补录40601 起
    ["年度评估与报送", "关键信息基础设施的运营者应当自行或者委托网络安全服务机构对其网络的安全性和可能存在的风险每年至少进行一次检测评估，并将检测评估情况和改进措施报送相关负责关键信息基础设施安全保护工作的部门。", "annualReview", "(selfReview commissionedQualifiedService resultsReported improvementsReported : Bool) (checks : Nat)", "(selfReview || commissionedQualifiedService) && decide (1 ≤ checks) && resultsReported && improvementsReported", "年度评估与报送。限关键信息基础设施运营者，委托须为网络安全服务机构，按同一年度合格评估次数与报给相关负责部门的两项材料判断。", ["true false true true 1", "false true true true 2"], ["false false true true 1", "true false true true 0", "false true false true 1", "false true true false 1"]],
    ["在建工程抵押债务限额", "以在建工程设定抵押权的，其担保的债务以该房地产项目已完工部分的价值为限，但应扣除依法已预售部分和已设定抵押部分的价值。", "securedDebt", "(completed presold priorMortgaged debt : Nat)", "decide (debt + presold + priorMortgaged ≤ completed)", "在建工程抵押债务限额。各项为同一货币单位，限预售与已有抵押无重复且合计不超完工部分价值的情形。", ["100 20 10 70", "100 0 0 100"], ["100 20 10 71", "100 0 0 101"]],
    ["公布即施行的起算边界", "本条例自公布之日起施行。", "onPublication", "(publicationDay evaluationDay : Nat)", "decide (publicationDay ≤ evaluationDay)", "公布即施行的起算边界。以经核对的公布日和待判断日连续日序为输入，不据此判定当前效力。", ["100 100", "100 101"], ["100 99"]],
    ["专门委员会正副主任委员人数", "专门委员会设主任委员一人，副主任委员三至五人，委员若干人。", "committeeHeads", "(chairs deputies : Nat)", "chairs == 1 && decide (3 ≤ deputies) && decide (deputies ≤ 5)", "专门委员会正副主任委员人数。不对普通委员数量作额外限制。", ["1 3", "1 5"], ["0 3", "2 4", "1 2", "1 6"]],
    ["农产品气候品质评价证书有效期", "农产品气候品质评价证书有效期为三年。", "certificatePeriod", "(agroClimateCertificate : Bool) (years : Nat)", "agroClimateCertificate && years == 3", "农产品气候品质评价证书有效期。核对规定期限整年数，不推算届满时点。", ["true 3"], ["true 2", "true 4", "false 3"]],
    ["窃电金额的费用核算", "窃电金额按照窃电量和国家规定的电价确定。窃电量＝窃电日数×日窃电时间×窃电设备容量窃电金额＝窃电量×国家规定的电价＋国家规定的其他应收费用", "chargeForPower", "(days hoursPerDay capacity price extras total : Nat)", "total == days * hoursPerDay * capacity * price + extras", "窃电金额的费用核算。按精确整单位输入天数、日时长、设备容量、国家规定电价、国家规定的其他应收费用，计量单位相配且无舍入。", ["2 3 5 4 7 127", "1 1 1 2 1 3"], ["2 3 5 4 7 120", "2 3 5 4 7 126"]],
    ["特别保护区城垣两侧", "特别保护区：\\（一）外城垣、内城垣及其内外两侧各5米以内；", "specialWalls", "(innerOrOuterWallSide : Bool) (cm : Nat)", "innerOrOuterWallSide && decide (cm ≤ 500)", "特别保护区城垣两侧。仅第一项内外城垣两侧，按距墙厘米数核对。", ["true 500", "true 0"], ["true 501", "false 500"]],
    ["重点保护区垣墙范围", "重点保护区：\\（一）外城垣两侧、内城垣两侧、御花园围墙外侧距垣墙5至20米的范围；", "priorityWalls", "(designatedWallSide : Bool) (cm : Nat)", "designatedWallSide && decide (500 ≤ cm) && decide (cm ≤ 2000)", "重点保护区垣墙范围。限第一项两城垣两侧或御花园围墙外侧，按厘米闭区间检查，不解决与其他分区的交界归属。", ["true 500", "true 2000"], ["true 499", "true 2001", "false 1000"]],
    ["一般保护区外城垣外侧", "一般保护区：\\（一）除特别保护区和重点保护区的都城遗址外城垣外侧20米以内的全部区域；", "ordinaryOuter", "(outsideCapitalWall specialZone keyZone : Bool) (cm : Nat)", "outsideCapitalWall && !specialZone && !keyZone && decide (cm ≤ 2000)", "一般保护区外城垣外侧。按厘米核对第一项并优先排除特别和重点保护区。", ["true false false 2000", "true false false 600"], ["true false false 2001", "true true false 600", "true false true 600", "false false false 600"]],
    ["植物园面积和规划依据", "植物园总面积136公顷，其范围以国家批准的建园规划为准。", "botanicExtent", "(perApprovedPlan : Bool) (hectares : Nat)", "perApprovedPlan && hectares == 136", "植物园面积和规划依据。范围符合国家批准建园规划须由外部核实。", ["true 136"], ["true 135", "true 137", "false 136"]],
    ["民族乡企业招工", "上级政府在开发利用民族乡区域内资源办企业时，所需要的职工，应在民族乡招收一部分，其中要有少数民族。", "localRecruits", "(higherGovUsingTownResources : Bool) (staff localHires localMinorityHires : Nat)", "higherGovUsingTownResources && decide (0 < localMinorityHires) && decide (localMinorityHires ≤ localHires) && decide (localHires ≤ staff)", "民族乡企业招工。限上级政府开发利用乡内资源办企业，本地招收须含少数民族，不设原文未明订的比例。", ["true 5 2 1", "true 1 1 1"], ["true 5 2 0", "true 5 0 0", "true 5 6 1", "false 5 2 1"]],
    ["经营管理者年度电气线路检测义务", "人员密集场所，文物保护单位，易燃易爆危险品生产、经营、储存场所，以及存放可燃、易燃物资的仓库，其经营管理者应当每年至少进行一次电气线路检测，检测记录应当存档备查。", "annualLineCheck", "(listedSiteOperator recordsArchived : Bool) (yearlyChecks : Nat)", "listedSiteOperator && recordsArchived && decide (1 ≤ yearlyChecks)", "经营管理者年度电气线路检测义务。对象是否属于本条场所及检测记录是否存档由外部核实。", ["true true 1", "true true 2"], ["true true 0", "true false 1", "false true 1"]],
    ["高速公路用地边界", "高速公路用地范围为高速公路两侧隔离栅外缘起一米内的区域。", "highwayLand", "(outsideFence : Bool) (cm : Nat)", "outsideFence && decide (cm ≤ 100)", "高速公路用地边界。距两侧隔离栅外缘向外的距离以厘米给定。", ["true 100", "true 0"], ["true 101", "false 50"]],
    ["高速公路建筑控制区", "高速公路用地两侧外缘起五十米，高速公路弯道内侧、互通立交、大型桥梁外侧一百米为高速公路建筑控制区。", "highwayBuildingZone", "(specialSection : Bool) (cm : Nat)", "decide (cm ≤ (if specialSection then 10000 else 5000))", "高速公路建筑控制区。特殊段指弯道内侧、互通立交、大型桥梁外侧，从对应法定外缘向外按厘米计。", ["false 5000", "true 10000"], ["false 5001", "true 10001"]],
    # 条文补录41001 起
    ["首次任教试用期", "取得教师资格的人员首次任教，应有1年试用期。", "firstAppointment", "(teacherQualified firstTeaching : Bool) (months : Nat)", "teacherQualified && firstTeaching && months == 12", "首次任教试用期。限已取得教师资格的首次任教人员，以整月表示一年。", ["true true 12"], ["true true 11", "true true 13", "false true 12", "true false 12"]],
    ["矿山违法行为罚款区间", "对《矿山安全法》第四十三条规定的违法行为，除责令停止生产、吊销采矿许可证和营业执照外，需要处以罚款的，数额为50000元至100000元。", "minePenalty", "(articleFortyThree fineRequired : Bool) (yuan : Nat)", "articleFortyThree && fineRequired && decide (50000 ≤ yuan) && decide (yuan ≤ 100000)", "矿山违法行为罚款区间。是否符合所引第四十三条且需要罚款由外部核实，不判断其他措施。", ["true true 50000", "true true 100000"], ["true true 49999", "true true 100001", "true false 50000"]],
    ["矿山企业劳动防护用品", "矿山企业发放的劳动防护用品必须是合格产品，发放量不得低于国家制定的标准。", "protectiveSupplies", "(qualified : Bool) (issued minimum : Nat)", "qualified && decide (minimum ≤ issued)", "矿山企业劳动防护用品。按同种用品相同计量单位核对合格与发放量国家下限。", ["true 8 8", "true 9 8"], ["true 7 8", "false 8 8"]],
    ["乘车人携带危险物品的罚款", "乘车人携带易燃易爆等危险物品的，处五十元罚款。", "passengerFine", "(passenger carryingDangerousGoods : Bool) (yuan : Nat)", "passenger && carryingDangerousGoods && yuan == 50", "乘车人携带危险物品的罚款。仅判断本条适用人员、行为及规定金额。", ["true true 50"], ["true false 50", "true true 49", "true true 51"]],
    ["受保护动物禁猎禁捕期", "每年的4月至11月为省保护的有益的或者有重要经济、科学研究价值的鸟类、兽类野生动物的禁猎期。每年的11月至翌年的7月为省保护的有益的或者有重要经济、科学研究价值的两栖、爬行类野生动物的禁捕期。", "closedPeriod", "(birdOrMammal : Bool) (month : Nat)", "decide (1 ≤ month) && decide (month ≤ 12) && (if birdOrMammal then decide (4 ≤ month ∧ month ≤ 11) else decide (11 ≤ month ∨ month ≤ 7))", "受保护动物禁猎禁捕期。限省保护且满足本条价值条件的动物，真指鸟兽，假限两栖爬行，分别核对禁猎和禁捕月份。", ["true 4", "true 11", "false 11", "false 1", "false 7"], ["true 3", "true 12", "false 8", "false 10", "false 0", "false 13"]],
    ["毗邻海域临时使用证", "在本省毗邻海域内使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。", "temporarySeaUse", "(adjacentWaters exclusiveUse seriousImpactPossible : Bool) (months : Nat)", "adjacentWaters && exclusiveUse && seriousImpactPossible && decide (months < 3)", "毗邻海域临时使用证。限特定海域排他使用，重大影响可能性由外部核对，以已满月数判断不足三个月。", ["true true true 2"], ["true true true 3", "true false true 2", "true true false 1"]],
    ["综合性运动会举办周期", "省、省辖市、县（市）每四年举办一届综合性体育运动会。", "sportsCycle", "(listedLevel generalGames : Bool) (years : Nat)", "listedLevel && generalGames && years == 4", "综合性运动会举办周期。只判断本条省、省辖市、县市级综合运动会的相邻届次间隔。", ["true true 4"], ["true true 3", "true true 5", "false true 4"]],
    ["少数民族人员考试照顾分值", "少数民族人员参加就业文化考试、报考技工学校的照顾二十分；参加招聘干部文化考试的照顾十分。", "examAdjustment", "(minority cadreRecruitment : Bool) (points : Nat)", "minority && points == (if cadreRecruitment then 10 else 20)", "少数民族人员考试照顾分值。真指招聘干部文化考试，假限就业文化考试或报考技工学校。", ["true true 10", "true false 20"], ["true true 20", "true false 10", "false true 10"]],
    ["业主人数合并计数", "本条例规定的业主人数和总人数，按照下列方法认定：业主人数按照专有部分的数量计算，一个专有部分按照一人计算。但建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算；", "ownerBlocks", "(sameBuyer unsoldOrUndelivered : Bool) (units persons : Nat)", "decide (0 < units) && (sameBuyer || unsoldOrUndelivered) && persons == 1", "业主人数合并计数。仅核对同一买受人的专有部分或建设单位尚未出售或已售未交付部分各作为一组计一人。", ["true false 2 1", "false true 3 1"], ["true false 2 2", "false true 0 1", "false false 2 1"]],
    ["高标准粮田的连片分级", "本条例中用语的含义：（一）\"百亩方\"是指耕地集中连片，面积大于或等于100亩、小于1000亩的高标准粮田；\"千亩方\"是指耕地集中连片，面积大于或等于1000亩、小于10000亩的高标准粮田；\"万亩方\"是指耕地集中连片，面积大于或等于10000亩的高标准粮田。", "fieldScale", "(contiguous highStandard : Bool) (mu rankCode : Nat)", "contiguous && highStandard && decide (100 ≤ mu) && rankCode == (if mu < 1000 then 1 else if mu < 10000 then 2 else 3)", "高标准粮田的连片分级。按整亩核对集中连片耕地，编号一至三依次为百亩方、千亩方与万亩方。", ["true true 100 1", "true true 999 1", "true true 1000 2", "true true 9999 2", "true true 10000 3"], ["true true 99 1", "true true 1000 1", "true true 10000 2", "false true 100 1"]],
    ["亲属捐献后的排序条件", "患者申请人体器官移植手术，其配偶、直系血亲或者三代以内旁系血亲曾经捐献遗体器官的，在同等条件下优先排序。", "familyPriority", "(applicant equalConditions donorSpouseOrDirect collateralDonor : Bool) (generations : Nat)", "applicant && equalConditions && (donorSpouseOrDirect || (collateralDonor && decide (1 ≤ generations) && decide (generations ≤ 3)))", "亲属捐献后的排序条件。仅译申请移植手术时同等条件下的行政排序，亲属须曾捐献遗体器官，代数由外部给定。", ["true true true false 0", "true true false true 3"], ["true true false true 4", "true false true false 0", "true true false false 2"]],
    ["同向多车道的法定最高时速", "同方向划有二条以上机动车道且没有限速标志、标线的，城市道路最高时速为七十公里，封闭的机动车专用道路和公路最高时速为九十公里。", "roadLimit", "(urban unmarked : Bool) (lanes kmPerHour : Nat)", "unmarked && decide (2 ≤ lanes) && kmPerHour == (if urban then 70 else 90)", "同向多车道的法定最高时速。仅核对无标志也无标线的情形，真为城市道路，假限原文所指封闭机动车专用道路和公路。", ["true true 2 70", "false true 3 90"], ["true true 1 70", "true false 2 70", "false true 2 70"]],
    ["主要渔具网目下限", "主要渔具的网目不得小于下列标准：中速网囊网9厘米，三层刺网中间层网衣8厘米，刺网（丝网，不含刁子网）7厘米，流刺网12厘米，稀大网取鱼部分网衣7厘米，卡子钓的卡子长度6厘米。", "fishingMesh", "(driftNet : Bool) (cm : Nat)", "decide ((if driftNet then 12 else 9) ≤ cm)", "主要渔具网目下限。真限流刺网，假限中速网囊网，按整厘米核对。", ["true 12", "false 9"], ["true 11", "false 8"]],
    ["自费留学保留期限", "归侨、侨眷自费出国留学，从出境之日起保留公职或者学籍一年。", "overseasStudy", "(returneeOrRelative selfFundedAbroad retainedFromDeparture : Bool) (months : Nat)", "returneeOrRelative && selfFundedAbroad && retainedFromDeparture && months == 12", "自费留学保留期限。仅归侨侨眷自费出国留学，自出境日起保留公职或学籍一年。", ["true true true 12"], ["true true false 12", "true true true 11", "false true true 12"]],
    ["海盐场保护区域", "海盐场应划定合理的保护区。盐场防护堤临海正面一千米以内和两侧五百米以内的潮间带（含纳潮沟、运输航道）及场外排洪沟，为盐场保护区。", "saltArea", "(outsideDrain intertidal inFront atSide : Bool) (meters : Nat)", "outsideDrain || (intertidal && ((inFront && decide (meters ≤ 1000)) || (atSide && decide (meters ≤ 500))))", "海盐场保护区域。分开场外排洪沟和堤外潮间带的两个方向，以整米表示相应距离。", ["true false false false 1001", "false true true false 1000", "false true false true 500"], ["false true true false 1001", "false true false true 501", "false false true false 100"]],
    ["航道行政执法人员公务要求", "航道行政执法人员执行公务时必须有二人以上，统一佩带\"航道行政管理\"或\"中国航道征费\"胸章，穿着工作服，并出示\"中华人民共和国航道行政检查证\"或\"中华人民共和国航道征费稽查证\"。", "waterwayStaff", "(onDuty properBadge uniform validDocumentShown : Bool) (staff : Nat)", "onDuty && properBadge && uniform && validDocumentShown && decide (2 ≤ staff)", "航道行政执法人员公务要求。佩章和出示证件分别以原文允许的两种合法类型之一为前提。", ["true true true true 2"], ["true true true true 1", "true false true true 2", "true true true false 2"]],
    ["盘阳河沿岸森林资源政策范围", "巴马盘阳河干流沿岸山地自然地形中的第一层山脊以内或者沿岸平地五百米以内及其主要支流沿岸二百米以内的森林资源逐步以生态公益林为主，严格控制项目建设占用林地。", "forestPolicy", "(mainFlat tributary : Bool) (meters : Nat)", "(mainFlat && decide (meters ≤ 500)) || (tributary && decide (meters ≤ 200))", "盘阳河沿岸森林资源政策范围。仅限巴马盘阳河干流沿岸平地或主要支流沿岸，按各自距离核对，山地区域另计。", ["true false 500", "false true 200"], ["true false 501", "false true 201", "false false 100"]],
    ["自治区临时海域使用证", "在自治区管辖海域内持续使用特定海域不足三个月，可能对国防安全、海上交通安全和其他用海活动造成重大影响的排他性用海活动，参照本条例有关规定办理临时海域使用证。", "regionalSeaUse", "(withinRegion exclusiveUse seriousImpactPossible : Bool) (continuousMonths : Nat)", "withinRegion && exclusiveUse && seriousImpactPossible && decide (continuousMonths < 3)", "自治区临时海域使用证。限自治区管辖海域的特定海域，连续使用按已满月数计，重大影响可能性依原文所列事项外部判断。", ["true true true 2"], ["true true true 3", "false true true 2", "true true false 2"]],
    ["漓江公益林管理范围", "漓江干流两岸山地自然地形中的第一层山脊以内或者两岸平地五百米以内及其一级支流两岸二百米以内的森林资源以公益林为主，严格控制使用林地限额。", "riverZone", "(mainPlain primaryTributary : Bool) (meters : Nat)", "(mainPlain && decide (meters ≤ 500)) || (primaryTributary && decide (meters ≤ 200))", "漓江公益林管理范围。仅译干流两岸平地和一级支流两岸，距离从所选河岸起算，不含干流山地。", ["true false 500", "false true 200"], ["true false 501", "false true 201", "false false 200"]],
    # 条文补录41601 起
    ["核事故状态与法定响应等级的对应", "核电厂核事故应急状态按照核事故严重程度由低到高分为应急待命、厂房应急、场区应急和场外应急四级，分别对应四级响应、三级响应、二级响应和一级响应。", "responseClassification", "(stateRank level : Nat)", "decide (1 ≤ stateRank ∧ stateRank ≤ 4) && stateRank + level == 5", "核事故状态与法定响应等级的对应。状态编号一到四依次为应急待命、厂房应急、场区应急、场外应急，仅核对行政分级关系。", ["1 4", "2 3", "3 2", "4 1"], ["0 5", "5 0", "4 2", "2 2"]],
    ["规划协调管控区的划定", "本条例所称“规划协调管控区”系依据《四川天府新区总体规划（2010—2030年）（2015年版）》划定的毗邻天府新区的现成都、眉山2市共24个乡镇（街道），总面积约1100平方公里。", "coordinatedArea", "(matchesPlan coversChengduAndMeishan : Bool) (townships : Nat)", "matchesPlan && coversChengduAndMeishan && townships == 24", "规划协调管控区的划定。以符合所引版本规划的毗邻区域为前提，核对两市乡镇街道总数，不将约数面积作硬边界。", ["true true 24"], ["true true 23", "true true 25", "false true 24", "true false 24"]],
    ["社会公共墓地绿化比例", "社会公共墓地整体规划应科学合理，建筑设施与整体布局、自然景观应和谐一致，绿化面积应达可绿化面积的90%以上。", "cemeteryGreen", "(greenable planted : Nat)", "decide (0 < greenable) && decide (planted ≤ greenable) && decide (9 * greenable ≤ 10 * planted)", "社会公共墓地绿化比例。仅在可绿化面积为正且绿化面积不超过它的同单位数据上计算，不判定规划布局。", ["100 90", "100 100", "101 91"], ["100 89", "101 90", "0 0"]],
    ["无证经营相关罚款区间", "违反本条例第十七条、第十八条的规定，无证生产繁殖和冷藏蚕种，或者对无证的生产单位发放原种的，没收蚕种及其收入，并处相当于违法所得二至五倍的罚款。", "unlicensedPenalty", "(citedViolation : Bool) (gain fine : Nat)", "citedViolation && decide (2 * gain ≤ fine) && decide (fine ≤ 5 * gain)", "无证经营相关罚款区间。原文所引条款和具体违法事实已经核实，罚款与违法所得同单位，没收部分另计。", ["true 10 20", "true 10 50"], ["true 10 19", "true 10 51", "false 10 30"]],
    ["养殖场的明列规模条件", "本条例中的养殖场，是指养殖户常年存栏量为三百头以上的猪、羊，三千羽以上的鸡、鸭和五十头以上的牛的畜禽养殖场，以及其他类型的畜禽养殖场。", "livestockCounts", "(pigOrSheep chickenOrDuck cattle : Bool) (count : Nat)", "(pigOrSheep && decide (300 ≤ count)) || (chickenOrDuck && decide (3000 ≤ count)) || (cattle && decide (50 ≤ count))", "养殖场的明列规模条件。每次仅选择一种畜禽，按常年存栏头数或羽数比较，其他类型不作排除。", ["true false false 300", "false true false 3000", "false false true 50"], ["true false false 299", "false true false 2999", "false false true 49"]],
    ["农机轻微事故的两个分支", "农机事故分为轻微事故、一般事故、重大事故和特大事故四类:（一）轻微事故:轻伤1至2人或者直接经济损失500元以下;（二）一般事故:重伤1至2人，或者轻伤3至10人，或者直接经济损失500元以上5000元以下;（三）重大事故:死亡1至2人，或者重伤3至10人，或轻伤10人以上，或者直接经济损失5000元以上20000元以下;（四）特大事故:死亡3人以上;或者重伤10人以上，或者直接经济损失20000元以上。", "minorAccident", "(lightInjuries directLossYuan : Nat)", "decide (1 ≤ lightInjuries ∧ lightInjuries ≤ 2) || decide (directLossYuan ≤ 500)", "农机轻微事故的两个分支。仅判断第一项的文字条件，存在多个等级同时命中时不作最终分级。", ["1 501", "2 800", "0 500"], ["0 501", "3 501"]],
    ["星云湖运行水位区间", "星云湖最高运行水位为1723.35米（1985国家高程基准，下同），最低运行水位为1721.65米。", "lakeLevel", "(uses1985Datum : Bool) (centimeters : Nat)", "uses1985Datum && decide (172165 ≤ centimeters) && decide (centimeters ≤ 172335)", "星云湖运行水位区间。按一九八五国家高程基准以厘米无舍入表示，限最高和最低两项。", ["true 172165", "true 172335"], ["true 172164", "true 172336", "false 172250"]],
    ["公路用地宽度下限", "公路两侧边沟（截水沟、坡脚护坡道）外缘起，国道、省道不少于3米范围的土地和县道、乡道、村道、专用公路不少于2米范围的土地为公路用地。", "highwayWidth", "(nationalOrProvincial : Bool) (cm : Nat)", "decide ((if nationalOrProvincial then 300 else 200) ≤ cm)", "公路用地宽度下限。按单侧指定外缘起算的整厘米数，真为国省道，假限县乡村道及专用公路。", ["true 300", "false 200"], ["true 299", "false 199"]],
    ["地方病重病区的行政认定", "本条例所称的地方病重病区指：有三种以上地方病流行的县（市、区）或者虽流行病种在三种以下，但患病率尚未达到国家控制标准的县（市、区）。", "endemicCounty", "(countyOrEquivalent belowControlTarget : Bool) (kinds : Nat)", "countyOrEquivalent && (decide (3 ≤ kinds) || (decide (kinds ≤ 3) && belowControlTarget))", "地方病重病区的行政认定。限确有地方病流行的县市区，输入流行病种数及患病率尚未达到国家控制标准的外部判断。", ["true false 3", "true true 2"], ["true false 2", "false true 3"]],
    ["不正当竞争有关财物的可处罚款", "经营者违反本条例第二十九条（三）项规定，销售、转移、隐匿、销毁与不正当竞争行为有关的财物的，监督检查部门可根据情节处以被销售、转移、隐匿、销毁财物的价款的一倍至三倍的罚款。", "assetsPenalty", "(priorViolation disposedOfRelatedProperty : Bool) (price fine : Nat)", "priorViolation && disposedOfRelatedProperty && decide (price ≤ fine) && decide (fine ≤ 3 * price)", "不正当竞争有关财物的可处罚款。违反所引条款并实施四种处置之一，按对应财物价款同单位计算，是否罚款另定。", ["true true 10 10", "true true 10 30"], ["true true 10 9", "true true 10 31", "false true 10 10"]],
    ["查验记录及凭证保存期限", "畜禽进厂（场）台账登记记录、畜禽屠宰检验过程和畜禽产品检验结果、畜禽产品出厂（场）查验记录、畜禽产品无害化处理情况及其相关凭证保存期限不得少于二年。", "retentionFloor", "(specifiedRecord : Bool) (months : Nat)", "specifiedRecord && decide (24 ≤ months)", "查验记录及凭证保存期限。仅原文明列记录和相关凭证，两年按二十四个完整月表示。", ["true 24", "true 25"], ["true 23", "false 24"]],
    ["坎儿井暗渠重型车辆通行限制", "坎儿井暗渠地上两侧各三十米内，限制重型机动车辆通行。", "canalTraffic", "(heavyVehicle aboveEitherSide : Bool) (cm : Nat)", "heavyVehicle && aboveEitherSide && decide (cm ≤ 3000)", "坎儿井暗渠重型车辆通行限制。按地上两侧相应距离厘米数判断，限制并非一律禁止。", ["true true 3000", "true true 0"], ["true true 3001", "false true 100", "true false 100"]],
    ["高速公路摩托车罚款", "驾驶机动车在高速公路上有下列行为之一的，处200元罚款：（一）发生故障时未按规定停车或者警告标志未设置在故障车来车方向150米以外或者未按规定开启危险报警闪光灯的；\\（二）机动车在高速公路上发生故障或者交通事故，无法正常行驶，未由专门救援车、清障车拖曳、牵引的；（三）驾驶摩托车未戴安全头盔或者摩托车未在最右侧行车道上行驶的；", "motorcycleFine", "(drivingHighway motorcycle helmet rightmostLane : Bool) (fineYuan : Nat)", "drivingHighway && motorcycle && (!helmet || !rightmostLane) && fineYuan == 200", "高速公路摩托车罚款。仅判断第三项任一违法行为和法定罚款金额，不计算其他违章。", ["true true false true 200", "true true true false 200"], ["true true true true 200", "true true false true 199", "true false false false 200"]],
    ["城市地震小区划要求", "下列地区应当开展地震小区划工作：（一）地震重点监视防御区内的城市和位于地震动参数0.15g以上的城市；", "seismicZoning", "(city inPriorityArea : Bool) (hundredthsG : Nat)", "city && (inPriorityArea || decide (15 ≤ hundredthsG))", "城市地震小区划要求。仅第一项，地震动参数以百分之一重力加速度为单位，重点监视防御区内城市另列。", ["true true 14", "true false 15"], ["true false 14", "false true 16"]],
    # 条文补录41801 起
    ["血站调剂的行政程序", "本省血站之间调剂临床用血的，由调剂双方血站自行协商处理，并向省人民政府卫生健康部门备案；本省血站与外省血站之间调剂临床用血的，由省人民政府卫生健康部门按照国家有关采供血管理规定组织实施。", "bloodAdministration", "(bothInProvince crossProvince negotiated filed organizedByProvince : Bool) ", "(bothInProvince && negotiated && filed) || (crossProvince && organizedByProvince)", "血站调剂的行政程序。限本省或本省与外省两种互斥情形，省内自行协商向省卫生健康部门备案，跨省由该部门依法组织。", ["true false true true false", "false true false false true"], ["true false true false false", "true false false true false", "false true true true false"]],
    ["国家规定的优先适用", "对涉及国家秘密、安全和利益的单位或者场所，国家在安全技术防范产品的选择、使用或者安全技术防范系统的设计、安装、运营服务等方面有规定的，从其规定。", "nationalRule", "(coveredLocation listedSubject nationalRuleExists : Bool) ", "coveredLocation && listedSubject && nationalRuleExists", "国家规定的优先适用。只核对法定单位场所、事项范围及相关国家规定存在三项前提。", ["true true true"], ["false true true", "true false true", "true true false"]],
    ["无偿献血者本人第一档费用待遇", "无偿献血者享受下列优惠：（一）献血量累计不满八百毫升的，献血后五年以内，本人临床用血时，免费使用本人献血量三倍的血液；", "feeEntitlement", "(ownClinicalUse withinFiveYears : Bool) (totalDonated individualDonation freeAmount : Nat)", "ownClinicalUse && withinFiveYears && decide (totalDonated < 800) && freeAmount == 3 * individualDonation", "无偿献血者本人第一档费用待遇。限累计不满八百毫升且献血后五年以内，按外部核定的本人献血量计算免费额度，不涉及采集或临床用量。", ["true true 799 200 600", "true true 700 300 900"], ["true true 800 200 600", "true false 700 200 600", "true true 799 200 200"]],
    ["重点保护野生动物的交售凭证和对象", "经人工驯养繁殖的国家和省重点保护野生动物的子二代（第三代）或其产品，需要出售的，必须凭驯养繁殖许可证向具有经营利用野生动物或其产品资格的单位交售。", "saleRequirement", "(coveredThirdGenerationAnimalOrProduct saleNeeded licenseHeld eligibleBuyer : Bool) ", "coveredThirdGenerationAnimalOrProduct && saleNeeded && licenseHeld && eligibleBuyer", "重点保护野生动物的交售凭证和对象。限原文指定子二代动物或产品需出售时，核对持证与受让单位资格。", ["true true true true"], ["true true false true", "true true true false", "false true true true"]],
    ["伦理审查委托的法定分支", "开展细胞和基因相关研究的单位，未设立伦理审查委员会或者伦理审查委员会无法胜任审查需要的，相关单位可以书面形式委托有能力的机构伦理审查委员会或者区域伦理审查委员会开展伦理审查。", "delegateEthics", "(noCommittee committeeUnable written competentInstitution regionalCommittee : Bool) ", "(noCommittee || committeeUnable) && written && (competentInstitution || regionalCommittee)", "伦理审查委托的法定分支。仅限本条相关研究单位，接受方分别指有能力的机构伦理审查委员会或区域伦理审查委员会。", ["true false true true false", "false true true false true"], ["false false true true false", "true false false true false", "false true true false false"]],
    ["种子生产基地的资格要件", "种子生产基地应当具备与种子生产相适应的生产条件和符合技术规范要求的隔离条件，具有相应的配套设施以及技术人员。", "productionSite", "(adequateProduction meetsIsolationNorm hasFacilities hasTechnicalStaff : Bool) ", "adequateProduction && meetsIsolationNorm && hasFacilities && hasTechnicalStaff", "种子生产基地的资格要件。各项是否符合外部规范由主管认定，仅核对四项并列要求。", ["true true true true"], ["false true true true", "true false true true", "true true false true", "true true true false"]],
    ["临床用血互助金的金额", "下列公民需要临床用血的，须到所在地献血管理机构办理用血证明，并交纳临床用血费和两倍于临床用血费的用血互助金：（一）有工作单位，其所在单位未完成年度献血任务，本人及其配偶和直系亲属均未献血的；（二）无工作单位，本人及其配偶和直系亲属均未献血的。５５周岁以上的公民需要临床用血的，凭本人《居民身份证》用血，交纳临床用血费，免交用血互助金。", "mutualFee", "(needsClinicalUse coveredUnderFirstOrSecond exempt : Bool) (clinicalFee contribution : Nat)", "needsClinicalUse && coveredUnderFirstOrSecond && !exempt && contribution == 2 * clinicalFee", "临床用血互助金的金额。限第一项或第二项身份情形，同时排除原文五十五周岁以上凭身份证免交者，费用同单位，办理证明另计。", ["true true false 100 200", "true true false 80 160"], ["true true true 100 200", "true false false 100 200", "true true false 100 100"]],
    # 条文补录42001 起
    ["省级种质资源登记义务", "利用财政资金育成或者引进的新种质、新品种，育种者或者引进者应当向省种质资源库（圃）送交适量种质材料登记保存。", "registerPlantMaterial", "(publiclyFunded newVarietyOrResource bred introduced : Bool) ", "publiclyFunded && newVarietyOrResource && (bred || introduced)", "省级种质资源登记义务。限财政资金育成或引进新种质新品种的育种者或引进者，不处理数量。", ["true true true false", "true true false true"], ["true true false false", "false true true false", "true false true false"]],
    ["无储存经营许可的场所限制", "取得不带储存的危险化学品经营许可证的单位，不得将危险化学品储存在供货单位和用户单位符合安全条件的专用仓库、专用场地或者专用储存室之外的场所。", "licensedLocation", "(licenseWithoutStorage supplierOrUser compliant dedicatedFacility : Bool) ", "licenseWithoutStorage && !(supplierOrUser && compliant && dedicatedFacility)", "无储存经营许可的场所限制。仅判断首句禁令，专用设施限原文三类，供货或用户单位及安全条件须已核实。", ["true false true true", "true true false true", "true true true false"], ["true true true true", "false false false false"]],
    ["危险化学品生产项目选址要求", "新建、改建、扩建危险化学品生产项目的选址应当位于化工园区内或者化工重点监控点企业的监控范围内。", "projectSiting", "(listedConstruction chemicalPark designatedEnterpriseZone : Bool) ", "listedConstruction && (chemicalPark || designatedEnterpriseZone)", "危险化学品生产项目选址要求。核对所列新改扩项目与首句两类选址之一，不判断另行审批条件。", ["true true false", "true false true"], ["true false false", "false true true"]],
    ["乡属企业单独编组的允许条件", "组建民兵组织除按照《民兵工作条例》规定的编组范围和原则执行外，还应遵守下列规定：（一）生产比较稳定，适龄青年较多，符合建立民兵组织条件的乡属企业，可单独编组；", "separateOrganization", "(townshipEnterprise stableProduction manyEligible qualifies : Bool) ", "townshipEnterprise && stableProduction && manyEligible && qualifies", "乡属企业单独编组的允许条件。只核对第一项企业条件，资格人数和引用规范要求从外部给定。", ["true true true true"], ["true false true true", "true true false true", "true true true false"]],
    ["定点屠宰的行政适用范围", "自治区对猪、牛、羊、禽等动物实行定点屠宰，但农村牧区自宰自食的除外。", "designatedSlaughter", "(listedAnimal ruralOrPastoral selfSlaughterForSelf : Bool) ", "listedAnimal && !(ruralOrPastoral && selfSlaughterForSelf)", "定点屠宰的行政适用范围。仅核对首句列举的动物类别及农村牧区自宰自食例外。", ["true false true", "true true false"], ["true true true", "false true false"]],
    ["渔业投入品的定义", "本条例下列用语的含义：渔业投入品，是指水产品生产过程中使用或者添加的物质，包括渔用饲料和饲料添加剂、渔药、水质改良剂、底质改良剂等产品。", "fisheryInputs", "(aquaticProduction used added : Bool) ", "aquaticProduction && (used || added)", "渔业投入品的定义。以物质为对象，仅核对水产品生产中使用或者添加的条件。", ["true true false", "true false true"], ["true false false", "false false true"]],
    ["场所周边集会游行示威的许可例外", "在下列场所周边距离10米至300米内，不得举行集会、游行、示威，经自治区人民政府批准的除外：（一）国宾下榻处；", "permitException", "(listedGathering aroundGuestResidence regionApproved : Bool) (meters : Nat)", "listedGathering && aroundGuestResidence && !regionApproved && decide (10 ≤ meters) && decide (meters ≤ 300)", "场所周边集会游行示威的许可例外。限第一项，按整米闭区间判断且排除获自治区人民政府批准的情形。", ["true true false 10", "true true false 300"], ["true true false 9", "true true false 301", "true true true 200"]],
    ["食用农产品的禁售分支", "禁止销售下列食用农产品：（一）含有国家禁止使用的农药、兽药、化学物质和其他可能危害人体健康物质的；", "produceSaleBan", "(edibleAgriculturalProduct offeredForSale containsProhibitedSubstance : Bool) ", "edibleAgriculturalProduct && offeredForSale && containsProhibitedSubstance", "食用农产品的禁售分支。只处理第一项含国家禁止使用物质的销售，物质类别由外部核实。", ["true true true"], ["true true false", "true false true", "false true true"]],
    ["上岗操作前的必要条件", "从业人员上岗作业前应当进行本岗位安全检查，确认安全后方可进行操作。", "beforeWork", "(checkedOwnPost confirmedSafe : Bool) ", "checkedOwnPost && confirmedSafe", "上岗操作前的必要条件。以从业人员上岗作业前为判断时点，限首句本岗位已检查且确认安全。", ["true true"], ["true false", "false true"]],
    ["单独建组织的地区和单位", "乡（镇）、街道和人员生产稳定、适龄青年在三十人以上的企业事业单位，应当单独建立民兵组织。", "separateBody", "(townOrStreet organization stableWorkforce : Bool) (eligible : Nat)", "townOrStreet || (organization && stableWorkforce && decide (30 ≤ eligible))", "单独建组织的地区和单位。限乡镇街道或人员生产稳定且适龄青年达门槛的企事业单位，不处理后句安排。", ["true false false 0", "false true true 30"], ["false true true 29", "false true false 30", "false false true 30"]],
    ["地震监测台网的定义", "本条例下列用语的含义：地震监测台网，是由若干地震监测台站组成的用于地震信息检测、传输和处理的地震观测网络。", "quakeNetwork", "(multipleStations observationNetwork detects transmits processes : Bool) ", "multipleStations && observationNetwork && detects && transmits && processes", "地震监测台网的定义。限地震台站组成的观测网络，核对地震信息检测传输和处理三项功能。", ["true true true true true"], ["false true true true true", "true true true false true", "true true true true false"]],
    # 条文补录44201 起
    ["死亡报告卡的受理机关与二十四小时时限", "责任疫情报告人发现原报告传染病病人死亡时，应当于二十四小时内向原接受报告的卫生防疫机构报出传染病病人死亡报告卡；", "deathReportWindow", "(noticedDeathOfPreviouslyReportedPatient originalAgency deathReportCard : Bool) (elapsedMinutes : Nat)", "noticedDeathOfPreviouslyReportedPatient && originalAgency && deathReportCard && decide (elapsedMinutes ≤ 24 * 60)", "死亡报告卡的受理机关与二十四小时时限。限责任疫情报告人，自发现原报告病人死亡起以整分钟核对首项。", ["true true true 0", "true true true 1440"], ["true true true 1441", "true false true 12", "true true false 23", "false true true 10"]],
    ["离开户籍所在地须告知联系方式的期限分支", "基干民兵、预备役部队人员离开户籍所在地超过三十天的，应当将本人的通信联系方式告知所属基层人民武装部或者预备役连，在接到召回通知后必须按时归队。", "contactNoticeDuty", "(coreMilitia reserveUnitPersonnel : Bool) (daysAway : Nat)", "(coreMilitia || reserveUnitPersonnel) && decide (30 < daysAway)", "离开户籍所在地须告知联系方式的期限分支。按离开天数核对，超过三十天才触发，告知对象及召回义务另计。", ["true false 31", "false true 31"], ["true false 30", "false true 29", "false false 40"]],
    ["回收证明的最低保存期", "农业农村主管部门任命的兽医应当检查待宰畜禽健康状况，回收进入畜禽定点屠宰厂（点）待宰畜禽附有的动物检疫证明，并将有关信息上传至动物检疫管理信息化系统。回收的动物检疫证明保存期限不得少于十二个月。", "recordRetention", "(recoveredCertificate : Bool) (monthsKept : Nat)", "recoveredCertificate && decide (12 ≤ monthsKept)", "回收证明的最低保存期。只译动物检疫证明回收后保存满十二个月这一项，月份按已届满的完整月计。", ["true 12", "true 13"], ["true 11", "false 20"]],
    ["地下电缆保护区首项", "地下电力电缆线路保护区：地下电缆为电缆线路地面标桩两侧各0.75米所形成的两平行线内的区域；", "buriedCableZone", "(underground : Bool) (distanceCm : Nat)", "underground && decide (distanceCm ≤ 75)", "地下电缆保护区首项。输入相对于地面标桩连线的两侧垂直距离，按厘米表示，未处理水域电缆。", ["true 0", "true 75"], ["true 76", "false 71"]],
    ["发电厂与变电站专用管道保护区", "发电厂、变电站专用的输水、输油、供热、冲灰管道的保护区为两侧各一点五米所形成的两平行线内的区域。", "utilityPipeZone", "(dedicatedToPlantOrSubstation listedPipeline : Bool) (distanceCm : Nat)", "dedicatedToPlantOrSubstation && listedPipeline && decide (distanceCm ≤ 150)", "发电厂与变电站专用管道保护区。距条列管道两侧的横向距离按厘米计，限输水、输油、供热、冲灰四类。", ["true true 150", "true true 0"], ["true true 151", "true false 42", "false true 50"]],
    ["一般地区架空电力线路前两档边线延伸范围", "架空电力线路的保护区为导线边线向外侧水平延伸并垂直于地面所形成的两平行线内的区域。在一般地区各级电压导线的边线延伸距离如下：1至10千伏5米；35至66千伏10米；", "overheadGeneralZone", "(generalArea : Bool) (kilovolts offsetCm : Nat)", "generalArea && ((decide (1 ≤ kilovolts ∧ kilovolts ≤ 10) && decide (offsetCm ≤ 500)) || (decide (35 ≤ kilovolts ∧ kilovolts ≤ 66) && decide (offsetCm ≤ 1000)))", "一般地区架空电力线路前两档边线延伸范围。仅核对导线边线外侧的水平距离，电压用整千伏，距离用厘米，其他档次不据此判定。", ["true 1 500", "true 10 0", "true 35 1000", "true 66 1000"], ["true 10 501", "true 35 1001", "true 34 500", "true 67 0", "false 10 10"]],
    ["电力电缆线路保护区的第一项", "电力电缆线路保护区：（一）地下电缆：线路地面标桩两侧各0.75米所形成的两平行线内的区域；", "cableLandBoundary", "(buriedCable : Bool) (lateralCm : Nat)", "buriedCable && decide (lateralCm ≤ 75)", "电力电缆线路保护区的第一项。以地下电缆地面标桩为基准，核对两侧零点七五米即七十五厘米之内的部分。", ["true 75", "true 74"], ["true 76", "false 30"]],
    ["发电厂条列管道侧面保护区", "发电厂的输水、输油、输煤、供热、排灰、送气等管道保护区为管道侧面向外延伸3米所形成的区域。", "powerPlantPipe", "(plantPipeline namedType : Bool) (distanceCm : Nat)", "plantPipeline && namedType && decide (distanceCm ≤ 300)", "发电厂条列管道侧面保护区。仅译六种明列管道，从侧面向外延伸的距离换算成厘米计。", ["true true 300", "true true 1"], ["true true 301", "true false 1", "false true 18"]],
    ["输送管路保护区界限", "发电、供电专用的输水、输油、供热、冲灰管道（沟）的保护区（以下统称输送管路保护区）为距管道（沟）两侧各一点五米内的区域。", "supplyPipe", "(powerSupplyOrGeneration dedicatedListedLine : Bool) (distanceCm : Nat)", "powerSupplyOrGeneration && dedicatedListedLine && decide (distanceCm ≤ 150)", "输送管路保护区界限。仅限发电或供电专用的所列管道或沟，按两侧距离厘米计。", ["true true 0", "true true 150"], ["true true 151", "true false 25", "false true 25"]],
    ["水文测量过河索道两岸固定建筑物周边", "水文测验河段的保护范围为水文基本测验断面上、下游各五百米和水文测量过河索道两岸固定建筑物外二十米以内区域；", "hydroRopeway", "(bankFixture : Bool) (externalCm : Nat)", "bankFixture && decide (externalCm ≤ 2000)", "水文测量过河索道两岸固定建筑物周边。仅核对首项中自固定建筑物外缘起算的二十米部分，限适用首项的有堤防河道。", ["true 2000", "true 10"], ["true 2001", "false 60"]],
    ["两河堤脚外分向保护范围", "黄河河道堤防安全保护区的范围：黄河堤脚外临河五十米，背河一百米；沁河堤脚外临河三十米，背河五十米。", "riverLevee", "(yellowRiver qinRiver towardWater : Bool) (meters : Nat)", "(yellowRiver && !qinRiver && decide (meters ≤ (if towardWater then 50 else 100))) || (qinRiver && !yellowRiver && decide (meters ≤ (if towardWater then 30 else 50)))", "两河堤脚外分向保护范围。只核对黄河与沁河按堤脚计的距离，按所在河段二选一、临河或背河区分，距离按整米计，库区另计。", ["true false true 50", "true false false 100", "false true true 30", "false true false 50"], ["true false true 51", "true false false 101", "false true true 31", "false true false 51", "false false true 0", "true true true 0"]],
    # 条文补录44701 起
    ["新兵被除名并处罚款的二至五倍界限", "新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名的，依照本条例第三十三条关于拒不改正的规定处罚，并处的罚款金额按照入伍地当年义务兵家庭优待金二倍以上五倍以下执行。", "serviceBenefitFine", "(intentToEvade refusesDuties leavesUnit expelled : Bool) (annualBenefit fine : Nat)", "intentToEvade && (refusesDuties || leavesUnit) && expelled && decide (2 * annualBenefit ≤ fine ∧ fine ≤ 5 * annualBenefit)", "新兵被除名并处罚款的二至五倍界限。限本条逃避服役目的及法定事由，基数为入伍地当年义务兵家庭优待金，与罚款同单位，第三十三条其他处罚另计。", ["true true false true 100 200", "true false true true 100 500"], ["true true false true 100 199", "true false true true 100 501", "false true false true 100 250", "true false false true 100 250", "true true false false 100 250"]],
    ["本地区检疫对象调查的法定年间隔", "各级植物检疫机构对本地区的植物检疫对象应每三年至五年调查一次，重点对象一年调查一次，并根据调查结果编制检疫对象分布资料。", "surveyInterval", "(prioritySubject : Bool) (years : Nat)", "if prioritySubject then years == 1 else decide (3 ≤ years ∧ years ≤ 5)", "本地区检疫对象调查的法定年间隔。限各级植物检疫机构，重点对象单列，年间隔按完整调查周期输入，资料编制义务另计。", ["true 1", "false 3", "false 4", "false 5"], ["true 0", "true 2", "false 2", "false 6"]],
    ["废弃放射源返还的承诺书期限", "对废弃放射源，使用单位应当在终止使用之日起三个月内根据回收承诺书返回原生产单位、原出口方或者送交放射性废物集中贮存单位；", "returnTimeLimit", "(accordingToCommitment originalProducer originalExporter : Bool) (months : Nat)", "accordingToCommitment && (originalProducer || originalExporter) && decide (months ≤ 3)", "废弃放射源返还的承诺书期限。仅译使用单位按承诺书返还原生产单位或原出口方时的时间条件，以终止使用日起实际相对月数检查整月边界，集中贮存及不能返还另计。", ["true true false 0", "true false true 3"], ["true false true 4", "true false false 2", "false true false 1"]],
    ["其他电力设施第一项厂站保护范围", "其他电力设施保护区：（一）发电厂、变电站、换流站、开关站等厂（站）保护区：厂、站围墙外延伸3米所形成的区域；", "plantFence", "(listedStation : Bool) (outsideCm : Nat)", "listedStation && decide (outsideCm ≤ 300)", "其他电力设施第一项厂站保护范围。仅核对所列厂站围墙向外的横向距离，单位厘米。", ["true 0", "true 300"], ["true 301", "false 5"]],
    ["道路交通警告标志的方向和距离", "机动车在道路上发生交通事故以及其他原因妨碍交通又难以移动，或者泼漏油污等物质影响道路交通安全的，驾驶人应当持续开启危险报警闪光灯，并在有来车方向50米至100米处设置警告标志等设施扩大示警距离，夜间还应当同时开启示廓灯和后位灯，并迅速报警。", "roadWarningSign", "(vehicleObstructedAndImmobile spillAffectsSafety approachingDirection : Bool) (distanceMeters : Nat)", "(vehicleObstructedAndImmobile || spillAffectsSafety) && approachingDirection && decide (50 ≤ distanceMeters ∧ distanceMeters ≤ 100)", "道路交通警告标志的方向和距离。仅按条列事件和来车方向核对整米区间，妨碍交通且难移动与泼漏影响安全分列，灯光及报警另计。", ["true false true 50", "false true true 100"], ["true false true 49", "false true true 101", "true false false 80", "false false true 75"]],
    ["应急反应等级与行政确认权限", "鼠疫应急反应等级的确认：特别重大鼠疫疫情（Ⅰ级）由国家卫生计生行政部门予以确认；重大鼠疫疫情（Ⅱ级）由省卫生计生行政部门予以确认，或者报国家卫生计生行政部门予以确认；较大鼠疫疫情（Ⅲ级）由市（州）卫生计生行政部门予以确认，或者报省卫生计生行政部门予以确认；一般鼠疫疫情（Ⅳ级）由县（市、区）卫生计生行政部门予以确认，或者报市（州）卫生计生行政部门予以确认。", "epidemicAuthority", "(reportedUp : Bool) (grade authority : Nat)", "decide (1 ≤ grade ∧ grade ≤ 4) && (if reportedUp then decide (2 ≤ grade) && authority + 1 == grade else authority == grade)", "应急反应等级与行政确认权限。等级按一至四输入，卫生计生行政部门依国家、省、市州、县市区编码一至四，二至四级另有上报上一级确认路径，不判定事件级别。", ["false 1 1", "false 2 2", "false 3 3", "false 4 4", "true 2 1", "true 3 2", "true 4 3"], ["false 0 0", "false 5 5", "true 1 0", "true 4 2", "false 2 1", "true 2 2"]],
    ["提交终止建议的时间与程序前提", "鼠疫疫情按照应急预案完成控制应急处理工作，连续九日无继发病例，应急指挥部可提交终止疫情的建议，按照鼠疫控制应急预案规定的程序，终止疫情应急处理工作。", "terminationProposal", "(planWorkComplete : Bool) (successiveDays : Nat)", "planWorkComplete && decide (9 ≤ successiveDays)", "提交终止建议的时间与程序前提。限应急指挥部已按预案完成所列工作后，核对连续无继发病例满九日的条件，仅允许提交建议，非自动终止。", ["true 9", "true 10"], ["true 8", "false 9"]],
    ["血小板捐献权益的全血折算记账", "献血者捐献单采血小板的，每捐献一人份血小板按照献血全血四百毫升计算。", "donationCredit", "(units creditedMl : Nat)", "decide (0 < units) && creditedMl == units * 400", "血小板捐献权益的全血折算记账。限已捐献的正整数人份与折算毫升数核对，仅表示条例计入的权益额度。", ["1 400", "2 800", "3 1200"], ["0 0", "1 399", "1 401", "2 400"]],
    ["新兵被除名的定额并处罚款区间", "新兵以逃避服兵役为目的，拒绝履行职责或者逃离部队，被军队除名的，依照本条例第三十六条关于拒不改正的规定处罚，并处以五千元以上五万元以下罚款。", "newRecruitFine", "(evasionIntent refusesDuty deserted expelled : Bool) (fineYuan : Nat)", "evasionIntent && (refusesDuty || deserted) && expelled && decide (5000 ≤ fineYuan ∧ fineYuan ≤ 50000)", "新兵被除名的定额并处罚款区间。限原文两类行为之一，核对逃避服役目的和已被除名事实，按整元计，第三十六条的其他处罚另计。", ["true true false true 5000", "true false true true 50000"], ["true true false true 4999", "true false true true 50001", "false true false true 8000", "true false false true 8000", "true true false false 9000"]],
    # 条文补录44901 起
    ["公路用地外缘挖砂取土禁令", "公路渡口和中型以上公路桥梁周围二百米，高路堤等特殊路段两侧二百米，公路隧道上方和洞口外一百米，国道、省道、县道的公路用地外缘起向外一百米，乡道的公路用地外缘起向外五十米范围内，禁止挖砂、取土、采石、采矿、倾倒废弃物、进行爆破作业及其他危及公路、公路桥梁、公路隧道、公路渡口安全的活动。", "highwayLandStrip", "(townshipRoad nationalProvincialOrCountyRoad listedExcavation : Bool) (outsideMetres : Nat)", "listedExcavation && ((townshipRoad && decide (outsideMetres ≤ 50)) || (nationalProvincialOrCountyRoad && decide (outsideMetres ≤ 100)))", "公路用地外缘挖砂取土禁令。仅核对乡道与国省县道两档，输入同一公路用地外缘向外的距离，按整米计，桥梁渡口等另计。", ["true false true 50", "false true true 100"], ["true false true 51", "false true true 101", "false false true 1", "true false false 40"]],
    ["采矿危及公路安全的用地外缘分档", "在下列范围内禁止从事采矿、采石、取土、爆破作业等危及公路及其设施安全的活动:（一）国道、省道、县道的公路用地外缘起向外一百米，乡道、村道的公路用地外缘起向外五十米；", "miningNearRoad", "(countyOrHigher townshipOrVillage hazardousMining : Bool) (outsideMetres : Nat)", "hazardousMining && ((countyOrHigher && decide (outsideMetres ≤ 100)) || (townshipOrVillage && decide (outsideMetres ≤ 50)))", "采矿危及公路安全的用地外缘分档。只译第一项，首组限国省县道，第二组为乡村道，距离按外缘向外整米计。", ["true false true 100", "false true true 50"], ["true false true 101", "false true true 51", "false false true 0", "false true false 25"]],
    ["国家基准气候站与基本气象站周边高度限制", "禁止实施下列危害国家基准气候站、国家基本气象站探测环境的行为:（一）在国家基准气候站观测场周边2000米探测环境保护范围内或者国家基本气象站观测场周边1000米探测环境保护范围内修建高度超过距观测场距离1/10的建筑物和构筑物、种植高度超过距观测场距离1/10的树木、作物等；", "meteorologicalSiteHeight", "(referenceStation basicStation coveredConstructionOrPlanting : Bool) (distanceCm heightCm : Nat)", "coveredConstructionOrPlanting && ((referenceStation && decide (distanceCm ≤ 200000)) || (basicStation && decide (distanceCm ≤ 100000))) && decide (distanceCm < 10 * heightCm)", "国家基准气候站与基本气象站周边高度限制。限第一项建筑、构筑物或树木作物，距观测场距离与高度均按厘米输入，恰为十分之一不满足超过。", ["true false true 200000 20001", "false true true 100000 10001"], ["true false true 200000 20000", "false true true 100001 12000", "true false false 30 4", "false false true 100 12"]],
    ["国家一般气象站周边高度限制", "禁止实施下列危害国家一般气象站探测环境的行为:（一）在观测场1000米范围内实施爆破、钻探、采石、挖砂、取土等危及地面气象观测场安全的活动；（二）在观测场周边800米探测环境保护范围内修建高度超过距观测场距离1/8的建筑物和构筑物、种植高度超过距观测场距离1/8的树木、作物等；", "ordinaryStationHeight", "(ordinaryStation listedConstructionOrPlanting : Bool) (distanceCm heightCm : Nat)", "ordinaryStation && listedConstructionOrPlanting && decide (distanceCm ≤ 80000 ∧ distanceCm < 8 * heightCm)", "国家一般气象站周边高度限制。只译第二项建筑物、构筑物与树木作物，高度和距观测场距离用厘米，八分之一等号不触发。", ["true true 80000 10001", "true true 1600 201"], ["true true 80000 10000", "true true 80001 20000", "false true 500 200", "true false 500 200"]],
    ["航运设施周边取土禁令", "禁止在航运枢纽、船闸、引航道过渡段上下游各一千米范围内从事爆破、取土。", "waterwaySoilRemoval", "(navigationHub lockGate approachTransition takingSoil : Bool) (metres : Nat)", "(navigationHub || lockGate || approachTransition) && takingSoil && decide (metres ≤ 1000)", "航运设施周边取土禁令。只核对列举三类设施上下游各一千米范围，距离按整米计。", ["true false false true 1000", "false true false true 1", "false false true true 1000"], ["true false false true 1001", "false false false true 2", "true false false false 100"]],
    ["申请驾驶大中型长途客车的经历和记录要求", "申请驾驶大中型长途客车以及运载爆炸物品、易燃易爆化学物品、剧毒、放射性等危险物品的机动车驾驶人，应当有三年以上驾驶该型机动车的驾驶经历，并且在申请之日前三年内无重大以上道路交通责任事故和前三个记分周期内无满分记录。", "coachDriverEligibility", "(largeOrMiddleCoach noMajorLiabilityInThreeYears noFullScoreInThreeCycles : Bool) (sameTypeYears : Nat)", "largeOrMiddleCoach && noMajorLiabilityInThreeYears && noFullScoreInThreeCycles && decide (3 ≤ sameTypeYears)", "申请驾驶大中型长途客车的经历和记录要求。以申请日前同型机动车完整驾驶年数、前三年内无重大以上道路交通责任事故及前三个记分周期无满分记录核对，其他车型未译。", ["true true true 3", "true true true 4"], ["true true true 2", "true false true 4", "true true false 4", "false true true 3"]],
    ["不同规模公路桥梁及渡口周边采石限制", "在下列范围内，不得进行挖砂、采石、取土、倾倒废弃物、实施爆破作业等活动：（一）大中型公路桥梁和渡口周围二百米；（二）小型公路桥梁周围一百米；", "bridgeQuarry", "(largeOrMediumOrFerry smallBridge quarrying : Bool) (metres : Nat)", "quarrying && ((largeOrMediumOrFerry && decide (metres ≤ 200)) || (smallBridge && decide (metres ≤ 100)))", "不同规模公路桥梁及渡口周边采石限制。仅对第一、二项核对，按与相应设施的整米距离分组。", ["true false true 200", "false true true 100"], ["true false true 201", "false true true 101", "false false true 1", "true false false 1"]],
    ["长乐海蚌资源增殖保护区面积记载", "长乐海蚌资源增殖保护区（以下简称保护区）范围为:从立桩礁正西3612米开始，折向正南3914米到达梅花五显鼻二级渔港外扩500米界线，转沿长乐市梅花镇东侧沿线至江田镇海螺塔以东十米等深线附近的海域，总面积20697公顷。", "reserveArea", "(isChangleReserve : Bool) (hectares : Nat)", "isChangleReserve && hectares == 20697", "长乐海蚌资源增殖保护区面积记载。核对本条所指保护区的总面积公顷数，不依据单一面积判定地域归属。", ["true 20697"], ["true 20696", "true 20698", "false 20697"]],
    ["危及村道安全的采石范围", "禁止在村道的公路用地外缘起向外五十米、大中型桥梁和渡口周围二百米、隧道上方和洞口外一百米范围内从事采石、爆破等危及村道安全的活动。", "villageRoadQuarry", "(byRoadLand byBridgeOrFerry byTunnel unsafeQuarrying : Bool) (distanceM : Nat)", "unsafeQuarrying && ((byRoadLand && decide (distanceM ≤ 50)) || (byBridgeOrFerry && decide (distanceM ≤ 200)) || (byTunnel && decide (distanceM ≤ 100)))", "危及村道安全的采石范围。每次取一个参照物，依次为村道用地外缘、大中型桥梁和渡口、隧道上方或洞口外，距离按整米输入。", ["true false false true 50", "false true false true 200", "false false true true 100"], ["true false false true 51", "false true false true 201", "false false true true 101", "false false false true 20", "true false false false 1"]],
    ["黄河工程渠堤外侧的管理范围", "黄河涵闸、虹吸、提灌站工程的管理范围：从工程上游防冲槽起至下游防冲槽以下一百米（包括渠堤外侧各二十五米）。", "yellowRiverCanal", "(listedProject longitudinallyInside : Bool) (externalDistanceM : Nat)", "listedProject && longitudinallyInside && decide (externalDistanceM ≤ 25)", "黄河工程渠堤外侧的管理范围。限涵闸、虹吸和提灌站，纵向在上游防冲槽至下游防冲槽以下一百米的范围内，只核对渠堤两侧分别向外二十五米的部分。", ["true true 25", "true true 0"], ["true true 26", "false true 1", "true false 20"]],
    ["学校周边危险物品场所设施设立禁令", "学校周围直线延伸二百米范围内禁止设立易燃易爆、剧毒、放射性、腐蚀性等危险物品的生产、经营、储存、使用场所或者设施。", "schoolHazardSites", "(listedHazard activityCovered venueOrFacility : Bool) (distanceM : Nat)", "listedHazard && activityCovered && venueOrFacility && decide (distanceM ≤ 200)", "学校周边危险物品场所设施设立禁令。限原文明列物品及生产经营储存使用四类活动，以学校周围直线距离整米核对。", ["true true true 200", "true true true 1"], ["true true true 201", "false true true 1", "true false true 1", "true true false 1"]],
    ["农村公路用地外缘采矿分档", "禁止在下列范围内从事采矿、采石、取土、爆破作业等危及农村公路、公路桥梁、公路渡口和公路隧道安全的活动：（一）县道的公路用地外缘起向外100米，乡道、村道的公路用地外缘起向外50米；", "ruralRoadMining", "(countyRoad townshipOrVillage harmfulMining : Bool) (metres : Nat)", "harmfulMining && ((countyRoad && decide (metres ≤ 100)) || (townshipOrVillage && decide (metres ≤ 50)))", "农村公路用地外缘采矿分档。仅处理第一项县道与乡村道，限危及农村公路安全的行为，以外缘向外的整米距离核对。", ["true false true 100", "false true true 50"], ["true false true 101", "false true true 51", "false false true 1", "true false false 5"]],
    ["危及公路安全的采石行为与外缘距离", "禁止在下列范围内从事采矿、采石、取土、爆破作业，停放装载危险物品的车辆等危及公路、公路桥梁、公路隧道、公路道口安全的行为：（一）国道、省道、县道的公路用地外缘起向外100米，乡道的公路用地外缘起向外50米；", "roadsideQuarry", "(nationalProvincialOrCounty township unsafeQuarry : Bool) (outsideMetres : Nat)", "unsafeQuarry && ((nationalProvincialOrCounty && decide (outsideMetres ≤ 100)) || (township && decide (outsideMetres ≤ 50)))", "危及公路安全的采石行为与外缘距离。仅译第一项国省县道及乡道，按用地外缘向外整米核对。", ["true false true 100", "false true true 50"], ["true false true 101", "false true true 51", "false false true 1", "false true false 1"]],
    ["高速公路隧道周围倾倒废弃物禁令", "禁止从事下列危及高速公路隧道安全的行为：（一）在隧道上方和洞口外一百米范围内挖砂、采石、取土、倾倒废弃物、爆破作业等；", "expresswayTunnelDumping", "(aboveTunnel outsideEntrance threatensSafety wasteDumping : Bool) (distanceM : Nat)", "(aboveTunnel || outsideEntrance) && threatensSafety && wasteDumping && decide (distanceM ≤ 100)", "高速公路隧道周围倾倒废弃物禁令。限第一项危及隧道安全的倾倒，按所列位置与整米距离判断。", ["true false true true 100", "false true true true 99"], ["false true true true 101", "false false true true 50", "true false false true 2", "true false true false 3"]],
    # 条文补录45301 起
    ["人口密集地区之外架空线路延伸宽度表", "架空电力线路的保护区：导线边线向外侧水平延伸并垂直于地面所形成的两平行面内的区域。在厂矿、城镇等人口密集地区之外的地区，各电压等级导线的边线向外侧水平延伸的距离为：-----------------------------------------------------------------------电压等级导线的边线向外侧水平延伸的距离----------------------------------------------------------------------1---10千伏5米35---110千伏10米220**---**330千伏15米500千伏20米-----------------------------------------------------------------------在厂矿、城镇等人口密集地区，各电压等级导线的边线在计算最大风偏情况下，距离建筑物的最小水平安全距离为：-----------------------------------------------------------------------电压等级距离建筑物最小水平距离----------------------------------------------------------------------10千伏绝缘导线0.75米10千伏裸导线1.5米35千伏3.0米66---110千伏4.0米154---220千伏5.0米330千伏6.0米500千伏8.5米-----------------------------------------------------------------------", "outsideDenseArea", "(notDense : Bool) (voltageKV offsetCm : Nat)", "notDense && ((decide (1 ≤ voltageKV ∧ voltageKV ≤ 10) && offsetCm == 500) || (decide (35 ≤ voltageKV ∧ voltageKV ≤ 110) && offsetCm == 1000) || (decide (220 ≤ voltageKV ∧ voltageKV ≤ 330) && offsetCm == 1500) || (voltageKV == 500 && offsetCm == 2000))", "人口密集地区之外架空线路延伸宽度表。只译第一表四个电压档，比较整千伏及边线向外侧水平延伸的法定厘米数，未译第二表建筑物间距。", ["true 1 500", "true 10 500", "true 35 1000", "true 110 1000", "true 220 1500", "true 330 1500", "true 500 2000"], ["false 500 2000", "true 11 500", "true 35 999", "true 220 1501", "true 501 2000", "true 500 1500"]],
    # 条文补录 46401 起
    ["献血记录的同意和间隔界限", "采供血机构对献血者每次采集血液量一般为200毫升，在征得献血者同意后，最多不得超过400毫升，每两次采集间隔时间不得少于6个月。", "consentLimit", "(consent : Bool) (ml monthsElapsed : Nat)", "decide (0 < ml ∧ ml ≤ 400 ∧ 6 ≤ monthsElapsed) && (decide (ml ≤ 200) || consent)", "只比对原文的记录界限。采集量按正数毫升计，二百毫升是一般量，超过一般量单独核对同意，间隔为实足月，不判断个人适格性。", ["false 200 6", "true 400 6", "true 201 7"], ["false 201 6", "true 401 6", "true 400 5"]],
    ["特种行业录像留存期限分档", "典当业经营者应当将视频监控录像资料留存两个月以上，前款规定的其他特种行业经营者应当将视频监控录像资料留存一个月以上。", "retentionMonths", "(pawnshop : Bool) (monthsKept : Nat)", "decide ((if pawnshop then 2 else 1) ≤ monthsKept)", "限前款已列明的经营者，真为典当业，假为前款所列其他特种行业。按已留存的完整月数比较，不决定具体起算日期。", ["true 2", "false 1", "true 3"], ["true 1", "false 0"]],
    ["证件违法并处项目与罚款范围", "由发证部门吊销证件，没收违法所得，并处以三百至一千元的罚款。", "licencePenalty", "(listedViolation revokedByIssuer incomeConfiscated : Bool) (yuan : Nat)", "listedViolation && revokedByIssuer && incomeConfiscated && decide (300 ≤ yuan ∧ yuan ≤ 1000)", "前句规定的违法事实须已认定。仅核对发证部门吊销证件、没收违法所得与并处罚款，金额以整元计。", ["true true true 300", "true true true 1000"], ["true true true 299", "true true true 1001", "true false true 500", "true true false 500", "false true true 500"]],
]
RANGE_AND_TIME_KINDS={row[0] for row in RANGE_AND_TIME_ROWS}
KINDS.update(RANGE_AND_TIME_KINDS)
RANGE_AND_TIME_INTRO='''import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

'''
def range_and_time_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    src=_reviewed_excerpt(src)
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

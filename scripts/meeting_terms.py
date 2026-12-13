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

INTRO='''import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

'''
def render_clause(tag,kind,quote):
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

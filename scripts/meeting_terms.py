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

INTRO='''import LocalLaw.MeetingTerms

/- 只核对名义年数与两届第一次会议之间的任期时段。以本届第一次会议为起点，
下届第一次会议时按换届处理。任职资格、其他终止情形和实际会议时刻另行核实。
自动节选，待人工复核。
-/
namespace LocalLaw.Supplement
open LocalLaw.MeetingTerms

'''
def render_clause(tag,kind,quote):
    if kind in CHAMBER_KINDS:return chamber_output(tag,kind,quote)
    label,office,years,body=parse(quote)
    assert kind==label
    return f'''def check_{tag} : Rule := ⟨"{office}", {years}, "{body}"⟩
theorem rule_{tag} (x : Record) : review check_{tag} x = .current ↔
    x.nominalYears = {years} ∧ x.firstMeeting ≤ x.atTime ∧ x.atTime < x.nextFirstMeeting :=
  current_iff check_{tag} x
example : tests check_{tag} =
    [.before, .current, .current, .succeeded, .differentTerm, .differentTerm, .inconsistent] := by rfl'''

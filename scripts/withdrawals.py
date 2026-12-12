"""法规案和议案的撤回。按原句区分议程前的权利、表决前的审议终止程序。"""
import re
from conditional import SKIP,FILTER
from branches import EXTRA
from catalogues import BAD
NAMES={'议程前撤回权核对':'early','表决前撤回程序核对':'listed'}
KINDS=set(NAMES)
ITEM=r'(地方性法规案|法规案|议案|地方性法规草案|法规草案)'
AUTH=r'((?:自治州|自治区|自治县|本级|本市|本省|市|省|州|县|区|本州)?(?:人民代表大会|人大)?(?:及其常务委员会|及其常委会|常务委员会|常委会|大会)?)'
EARLY=re.compile(r'向'+AUTH+'提出的'+ITEM+r'，在列入(?:会议|大会会议|常务委员会会议|常委会会议|大会)?议程前，提案人(有权|可以)撤回(，但应当(?:以书面形式提出|书面提出|书面说明理由|说明理由))?。')
OFFICE=r'((?:省|市|州|县|自治区|本级)?(?:人民代表大会|人大)?(?:常务委员会|常委会|大会)?)'
LATE=re.compile(r'(?:已经|已)?列入'+OFFICE+r'会议议程的'+ITEM+r'，在交付(?:会议|大会|大会全体会议|常务委员会会议|常委会会议)?表决前，提案人要求撤回的，((?:应当|必须)(?:以书面形式说明理由|书面说明理由|提出书面报告，说明理由|提出书面报告并说明理由|提出书面报告|说明理由)，)?经((?:大会)?主席团|(?:市|省|州)?(?:人大)?(?:常委会|常务委员会)?主任会议)同意，(?:(?:并)?向((?:本次|市|省|州)?(?:人大)?(?:大会|常务委员会|常委会|大会全体会议|全体会议))报告，)?(?:会议)?对该'+ITEM+r'的审议(?:即行|即)?终止。')
def parse(q):
    m=EARLY.fullmatch(q)
    if m:
        chamber,item,verb,note=m.groups('')
        if not chamber or chamber.startswith('及') or chamber in ('本级','本市','市','省','州','县','区','自治区','本州'):return
        return '议程前撤回权核对',chamber,item,note,'',''
    m=LATE.fullmatch(q)
    if not m:return
    chamber,item,note,authority,recipient,again=m.groups('')
    if item!=again:return
    if authority.endswith('主席团') and ('常' in chamber or '常' in recipient):return
    if authority.endswith('主任会议') and (chamber.endswith('大会') or recipient=='大会'):return
    return '表决前撤回程序核对',chamber,item,note,authority,recipient

def select(text):
    if '撤回' not in text or '议程' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,BAD)):return
    if re.search('另有|除外|除非|不适用|例外|特殊情况|前款|不同意撤回|不得撤回|无法撤回|另行|法律另|本条规定|视为|其余|不准撤回',x):return
    selected=[]
    for q in re.findall(r'[^。]+。',x):
        info=parse(q)
        if info and x.count(q)==1:selected.append([info[0],q,list(map(len,info[1:]))])
    if selected:return max(selected,key=lambda a:len(a[1]))

INTRO = '''import LocalLaw.Withdrawals

/- 议程前只核对提案人行使撤回权的条件。已列入议程时，只核对交付表决前
请求撤回、说明理由、书面形式、同意机关和报告对象等原文列明的审议终止手续。
书面请求、书面报告和书面理由分别核实。未列的要求仍须结合适用版本及其他条款核实。
结果仅表示已列的手续是否齐备，不直接断定议案效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Withdrawals

'''

def render_clause(tag,kind,quote):
    label,chamber,item,note,authority,recipient=parse(quote)
    assert label==kind
    phase=NAMES[kind]
    mode='report' if '书面报告' in note else 'reasons' if '书面说明理由' in note or '书面形式说明理由' in note else 'request' if '书面' in note else 'none'
    reasons='说明理由' in note
    def opt(v):return f'some "{v}"' if v else 'none'
    ok='.rightExercised' if phase=='early' else '.terminationSteps'
    cases=','.join('.missingStep' if cond else ok for cond in ('书面' in note,reasons,authority,recipient))
    prefix='.rightExercised, .wrongPhase' if phase=='early' else '.wrongPhase, .terminationSteps'
    return f'''def check_{tag} : Rule := ⟨"{chamber}", "{item}", .{phase}, .{mode}, {str(reasons).lower()},
    {opt(authority)}, {opt(recipient)}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missingStep ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [{prefix}, .wrongPhase, .pending, .wrongProposer, .missingStep,
     {cases}, .pending, .outside] := by rfl'''

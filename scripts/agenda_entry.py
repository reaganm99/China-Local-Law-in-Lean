"""议程条款的启动前提。仅核对会议、议题、列入及明示的表决前阶段。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
ITEMS={'议案':'motion','法规案':'regulation','地方性法规案':'localRegulation','法规草案':'draft','地方性法规草案':'localDraft'}
KINDS={'会议议程入口核对','议程及表决前阶段核对'}
MEETING=r'((?:省|市|州|县|区|本级|本市|本省|自治州|自治区|本州)?(?:人民代表大会|代表大会|人大|大会)?(?:常务委员会|常委会)?会议)'
MATCH=re.compile(r'((?:已经|已)?列入)'+MEETING+'议程的('+'|'.join(ITEMS)+r')，(在交付(?:会议|大会|大会全体会议|常务委员会会议|常委会会议)?表决前，)?([^。；：]{3,195})[。；]')
EXCLUDE=re.compile(r'不列入|不予列入|本条|另行|除外|但|前条|前述|上述规定|[;:!?]|重新列入')
def parse(q):
    m=MATCH.fullmatch(q)
    if not m or EXCLUDE.search(q):return
    intro,meeting,item,before,procedure=m.groups('')
    if not before and re.search('交付[^，。；]{0,9}表决前|提请表决前|在表决前|付表决之前',procedure):return
    if not re.search('审议|审查|表决|修改|撤回|审理|说明|报告|通过|听取|发给|征求|印发|公布|决定|提出|列席|参加',procedure):return
    if any(q.count(a)!=q.count(b) for a,b in [('（','）'),('《','》'),('(',')')]):return
    forum='standing' if '常务委员会' in meeting or '常委会' in meeting else 'contextual' if meeting=='会议' else 'congress'
    return ('议程及表决前阶段核对' if before else '会议议程入口核对'),intro,meeting,item,before,procedure,forum

def select(text):
    if '列入' not in text or '议程的' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:-1]))]

INTRO='''import LocalLaw.AgendaEntry

/- 核对有关程序启动时是否已列入同次会议议程。仅提出议案不能代替列入议程。
明示“在交付表决前”时另核所处阶段。仅写“会议”时要从上下文确定该会议。
议题类型以原文措辞为准。后续审议、同意、报告等步骤和例外须另行核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AgendaEntry

'''

def render_clause(tag,kind,quote):
    label,intro,meeting,item,before,procedure,forum=parse(quote)
    assert label==kind
    probes=['notListed','entryMet','tooLate' if before else 'entryMet','pending',
            'differentMeeting','pending','differentItem','pending']
    probes+=['entryMet' if mode==forum else 'differentMeeting' for mode in ('congress','standing','contextual')]
    probes+=['entryMet' if word==item else 'differentItem' for word in ITEMS]
    outputs=', '.join('.'+v for v in probes)
    return f'''def check_{tag} : Rule :=
  ⟨"{meeting}", .{forum}, .{ITEMS[item]}, {str(bool(before)).lower()}, "{procedure}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .entryMet ↔ entryConditions check_{tag} e :=
  entry_iff check_{tag} e
example : tests check_{tag} =
    [{outputs}] := by rfl'''

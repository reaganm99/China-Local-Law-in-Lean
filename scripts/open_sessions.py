"""按会议公开、议程、日程、会期及会议情况分别核对。暂不公开仅限有明文的有关议程。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD
LABEL={'limited':'会议公开和议程暂缓条件','standard':'会议信息公开项目核对'}
KINDS=set(LABEL.values())
NAME=r'(?:(?:省|市|县|区|自治区|自治州|省级|本级)?(?:人民代表大会|人大)(?:常务委员会|常委会)?|常务委员会|常委会)'
HEAD=re.compile(r'('+NAME+r')会议公开举行([。，])('+NAME+r')?会议(?:的)?(会期、)?议程、日程和会议情况(?:应当|予以)公开。')
EXCEPTION=re.compile('必要时[，,]经主任会议决定，可以暂不公开有关议程。')
def parse(q):
    z=HEAD.match(q)
    if not z or z[3] and z[3]!=z[1]:return
    exc=q[z.end():]
    if exc and not EXCEPTION.fullmatch(exc):return
    return LABEL['limited' if exc else 'standard'],z[1],bool(z[4]),bool(exc)
def select(text):
    if '会议公开举行' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD)):return
    z=HEAD.match(x)
    if not z:return
    t=EXCEPTION.match(x,z.end())
    q=x[:t.end() if t else z.end()]
    if re.search('不公开|例外|除外|暂缓|保密|另有规定',x[len(q):]):return
    r=parse(q)
    if r:return [r[0],q,[len(r[1]),int(r[2]),int(r[3])]]
INTRO='''import LocalLaw.OpenSessions

/- 仅核对公开举行及所列会议信息的公开情况。适用的会议、必要性、决定与实际公开范围先由外部核实。
原文明示可以暂不公开有关议程时，仍查其余议程、日程、会议情况及明列的会期。
未列本项例外时只核对一般公开路径。旁听办法和其他事项另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OpenSessions

'''

def render_clause(tag,kind,quote):
    typ,name,period,exc=parse(quote)
    assert typ==kind
    a,b,c=str(period).lower(),str(exc).lower(),str(not period).lower()
    return f'''def check_{tag} : Rule :=
  ⟨"{name}会议", {a}, {b}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} {{e with agenda := .relevantPartDelayed}} = true ↔
      e.sameSession = true ∧ e.meetingOpen = true ∧
      (check_{tag}.periodListed = false ∨ e.periodPublished = true) ∧
      e.timetablePublished = true ∧ e.proceedingsPublished = true ∧
      check_{tag}.deferralListed = true ∧ e.necessary = true ∧ e.directorsDecided = true ∧
      e.restPublic = true :=
  delayed_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, {c}, false, false, false, {b}, false, false, false, false, false, false] := by rfl'''

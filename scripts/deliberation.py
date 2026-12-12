"""核对搁置审议与暂不付表决两条互为替代的事实和年数条件。"""
import re
from conditional import FILTER,SKIP
from branches import EXTRA
from catalogues import BAD
KINDS={'议案搁置与暂缓表决期限核对'}
YEARS={'一':1,'二':2,'两':2,'三':3}
RULE=re.compile(r'((?:已)?列入[^；。，：]{0,22}?(?:常务委员会|常委会)会议(?:议程|审议)的(?:地方性)?法规案)，(因[^；。：]{2,95}?分歧(?:意见)?，?搁置(?:审议)?满([一二两三])年的)，(?:或者|或)(因暂不(?:交付|付|提请)表决(?:，)?(?:经过|已满|满)([一二两三])年(?:仍)?(?:没有|未)再次列入[^；。，：]{0,19}?(?:常务委员会|常委会)会议议程(?:审议)?的)，')
def parse(q):
    m=RULE.fullmatch(q)
    if not m:return
    h,a,n,b,k=m.groups()
    if '重大' not in a or not ('较大' in a or '重大分歧' in a):return
    if any(t in a for t in ('但是','除外','不同意','经表决','前款','不再','无须','过半数','尚未','未满','或者因','可以','应当','本条','下列')):return
    if any(s.count(i)!=s.count(j) for s in (h,a,b) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return '议案搁置与暂缓表决期限核对',h,a,b,YEARS[n],YEARS[k]

def select(text):
    if '搁置' not in text or '表决' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,BAD)):return
    for sentence in re.findall('[^。]+。',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1 or not re.search('终止审议|延期审议|审议终止',sentence[len(q):]):continue
        info=parse(q)
        if info:
            kind,h,a,b,n,k=info
            return [kind,q,[len(h),len(a),len(b),n,k]]

INTRO = '''import LocalLaw.Deliberation

/- 仅核对进入后续审议处理程序的两项备选事由。搁置须符合分歧原因和满年要求，
暂不付表决须分别核实经过年数和期间未再列入相应议程。两段的起算和周年计算均由外部提供。
年数不能合并。后续建议、决定、报告、延期与例外另核，不凭期限推断审议自动终止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Deliberation

'''

def render_clause(tag,kind,quote):
    label,h,a,b,n,k=parse(quote)
    assert kind==label
    return f'''def check_{tag} : Rule := ⟨"{h}", "{a}", "{b}", {n}, {k}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .yes ↔ threshold check_{tag} e :=
  threshold_iff check_{tag} e
example : tests check_{tag} =
    [.no, .yes, .yes, .unknown, .no, .yes, .yes, .no, .unknown, .unknown,
     .no, .yes, .no] := by rfl'''

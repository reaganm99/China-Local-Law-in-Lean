"""识别同句中明列的“可以……，也可以……”选项，保留各自前提。"""
import re
from alternatives import BAD,HAZARDS,SKIP,FILTER,EXTRA
from conditional import AVOID
KINDS={'两条可选路径核对'}
RULE=re.compile(r'([^。；：]{1,135}?)可以([^。；：]{2,100})，也可以([^。；：]{2,100})[。；]')
BAD_CHOICE=re.compile('不得|禁止|不可以|未能|下列|另行规定|应当|必须|补正后|无须|拒绝|免予|无法|除非|前项|中止|其余|前述|但是|不再|不适用|尚未|适用前|本条第|不服从|[,;:!?]|，由其|，由.+?决定|授予|侦查|证据保全|或者由其他|选择一项|不宜|强制|同时选择|同时申请')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD_CHOICE.search(q) or q.count('可以')!=2:return
    pre,left,right=m.groups()
    if pre.endswith(('不','也','、','和','而','或者','还','均不','是否','不能','未')):return
    if left==right or pre.count('，')>3 or any(('，' in a or a.startswith(('，','或','及','也','而','、','不再','和','但','，由','其余'))) for a in [left,right]):return
    if any(t.count(a)!=t.count(b) for t in (pre,left,right) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return '两条可选路径核对',pre,left,right

def select(text):
    if '也可以' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (BAD,HAZARDS,SKIP,FILTER,EXTRA,AVOID)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

'''

def render_clause(tag,kind,quote):
    label,pre,a,b=parse(quote)
    assert label==kind
    return f'''def check_{tag} : Rule := ⟨"{pre}", "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence) (choice : Selection) :
    review check_{tag} e choice = .available ↔ fitsOption check_{tag} e choice :=
  review_iff check_{tag} e choice
example : tests check_{tag} =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl'''

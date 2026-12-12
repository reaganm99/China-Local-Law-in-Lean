"""按适用范围首句核对地域、主事项以及原句另列的管理活动。"""
import re
from alternatives import SKIP,FILTER,EXTRA,BAD,HAZARDS
from conditional import AVOID
KINDS={'地域与主事项核对','地域和管理活动扩展核对'}
REGION=r'((?:本省|本市|本自治区|本自治州|本州|自治区|自治州|本县|本区)行政区域内)'
SUBJECT=r'([^。：；]{3,156}?)'
DOC=r'本(?:条例|规定|办法|实施办法|细则|实施细则|决定|规则)'
FRONT=re.compile(DOC+r'适用于'+REGION+SUBJECT+'。')
BACK=re.compile('在?'+REGION+SUBJECT+'，?(?:均)?适用'+DOC+'。')
EXT=re.compile(r'(.{3,142}?)(以及其|及其|和其|以及相关的|及相关的|和相关的|及与之相关的|以及与之相关的|以及|及|和)((?:有关|相关)?(?:监督管理|管理|监督检查|服务管理|监督和管理|监督与管理)(?:活动|工作)?)')
BAD_SCOPE=re.compile('行政区域外|以外|除外|不适用|适用于|本条例|本办法|区域内|区域之外|另有|另行|免于|应当|可以|不得|不含|不包括|但|除[^，]{0,40}外|不在|参照|下列|适用|有特殊规定|另作规定|按照.+执行|不属|一律|；|：|[;:!?]|[，、和及与的或]$')
def parse(q):
    m=FRONT.fullmatch(q) or BACK.fullmatch(q)
    if not m:return
    region,subject=m.groups()
    if BAD_SCOPE.search(subject) or subject.count('，')>1 or subject.startswith(('，','、','或','和','以及','及其','；','除','应','且')):return
    ext=EXT.fullmatch(subject)
    if ext:
        main,word,extra=ext.groups()
        if main.endswith(('监督','组织实施','组织和','的组织','、','，','或者','以及','的','及','和','与','及其','或','和其','经营者','等的')):return
    else:main,word,extra=subject,'',''
    if any(t.count(a)!=t.count(b) for t in (main,extra) for a,b in [('（','）'),('《','》'),('(',')')]):return
    if '，' in main and not re.search(r'，以及|，及其|，从事|，包括',main):return
    return ('地域和管理活动扩展核对' if extra else '地域与主事项核对'),region,main,word,extra

def select(text):
    if '行政区域内' not in text or '适用' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    q=x.split('。',1)[0]+'。'
    if x.count(q)!=1:return
    info=parse(q)
    if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

'''

def render_clause(tag,kind,quote):
    label,place,main,word,extra=parse(quote)
    assert kind==label
    ext=f'(some "{word+extra}")' if extra else 'none'
    branch='.related, .both, .noMatch, .related, .pending' if extra else '.noMatch, .principal, .noMatch, .pending, .noMatch'
    return f'''def check_{tag} : Rule := ⟨"{place}", "{main}", {ext}⟩
theorem rule_{tag} (e : Evidence) :
    matched (review check_{tag} e) ↔ (e check_{tag}).withinArea "{place}" = .yes ∧
      (e check_{tag}).excluded = .no ∧
      ((e check_{tag}).primary "{main}" = .yes ∨ extensionFact check_{tag} (e check_{tag}) = .yes) :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [.principal, {branch}, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl'''

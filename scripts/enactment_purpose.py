"""地方性法规制定条款。将目的、明示依据及本地实际分栏核对，不解读被援引的法律。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={(True,True):'制定目的与依据及本地背景核对',(True,False):'制定目的与明列依据核对',
       (False,True):'制定目的与本地前提核对',(False,False):'制定目的中多项目标核对'}
KINDS=set(LABEL.values())
HEAD=re.compile(r'(为了|为)([^。；：]{4,332})[，,](?:特)?制定本(?:条例|办法|规定|规则|守则|实施办法|实施细则|细则)。')
BASIS=re.compile(r'(?:根据|依据|依照|按照|遵照).{2,192}')
LOCAL=re.compile(r'(?:结合|联系)[^，,]{0,30}(?:实际|实际情况|具体情况|实际需要|具体实际)')
PUNCT=re.compile(r'[，,]')
REJECT=re.compile(r'涉及国家秘密|涉密|保密|血液|生物|临床|动物|病毒|传染|养殖|疫情|疾病|医药|用药|药物|检验|检疫|检测|防护|应急|毒|危险|监控|警察|武装|枪|弹药|战时|军事|侦查|治安|作战|攻击|安检|防卫|安防|军队|暴力|军人|爆|安全防范|消防|预警|防空|生化|恐怖|样本|战备|特种设备|已经|出于|；|;|：|:|“根据')
def parse(q):
    z=HEAD.fullmatch(q)
    if not z or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,REJECT)):return
    parts=PUNCT.split(z[2])
    if any(not 2<=len(s)<=195 or s.count('《')!=s.count('》') or s.count('（')!=s.count('）') or s.count('“')!=s.count('”') for s in parts):return
    local=parts.pop() if parts and LOCAL.fullmatch(parts[-1]) else ''
    basis=parts.pop() if parts and BASIS.fullmatch(parts[-1]) else ''
    if not 1<=len(parts)<=12 or not local and not basis and len(parts)<2:return
    if any(s.startswith(('以','和','或','以及','及','根据','依照','依据','按照','遵循','结合','联系','制定','《','等','有关','依照','在','通过','从')) or s.endswith(('的','、','与','及','等','和')) or re.search('实际情况|结合本|依据《|法律法规的规定|，制定|根据《|依法制定|\\b及\\b|制定本',s) for s in parts):return
    if len(set(parts))!=len(parts) or any(len(s)<4 for s in parts):return
    if basis and not re.search('法|规定|决定|意见|章程|条例|宪章|办法|规章|要求|决议|规则|纲要|政策|制度|细则|文件|《',basis):return
    if basis and any(w in basis for w in ('结合本','结合实际','联系本','制定本','为依据')):return
    if basis and (basis.count('《')!=basis.count('》') or '、根据' in basis):return
    if any(s in (local,basis) for s in parts):return
    return LABEL[bool(basis),bool(local)],parts,basis,local
def select(text):
    if not text.startswith('第一条　'):return
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if any(w in q for w in ('/-','-/','http',chr(96)*3,'�')):return
    r=parse(q)
    if r:return [r[0],q,[len(r[1]),*map(len,r[1]),len(r[2]),len(r[3])]]

INTRO='''import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

'''

def render_clause(tag,kind,quote):
    typ,goals,basis,local=parse(quote)
    assert typ==kind
    fields=', '.join('"'+s+'"' for s in goals)
    opt=lambda s:'some "'+s+'"' if s else 'none'
    return f'''def check_{tag} : Rule :=
  ⟨[{fields}], {opt(basis)}, {opt(local)}⟩
theorem rule_{tag} (e : Review) :
    linked check_{tag} e = true ↔ e.sameVersion = true ∧ check_{tag}.goals ≠ [] ∧
      (∀ g ∈ check_{tag}.goals, e.supported g = true) ∧
      (∀ s, check_{tag}.basis = some s → e.traced s = true) ∧
      (∀ s, check_{tag}.background = some s → e.identified s = true) :=
  linked_iff check_{tag} e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [true, false, false, false, false, {str(not basis).lower()}, {str(not local).lower()}, false] := by rfl'''

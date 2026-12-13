"""分开核对同一主体的积极义务和紧接其后的禁令。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL='对应履行行为与禁止行为'
KINDS={LABEL}
BLOCK=re.compile(r'前款|上款|下列|除外|以外|除非|另有|但是|但有|除按|除本|参照前|不必|无须|无需|不需要|免于|免除|不适用|不受|无需|不得不|不应|不准|可以|有权|下列|以下各|不得以外|应予|严禁|禁止|责令|处罚|未按|未能|所指|所称|违反|未经|不予|条件下|根据需要|情节|不履行|即可|[：:（()）；;“”"!?！？]|本款|另行|规定的除外|依法查处|等情形')
PATTERN=re.compile(r'(.{2,95}?)(应当|必须)(.{2,108}?)(，并且|，并|，且|，也|，同时|，均|，)(不得)([^，。]{2,87})。')
def parse(q):
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK)):return
    z=PATTERN.fullmatch(q)
    if not z or len(re.findall('应当|必须|不得',q))!=2:return
    ctx,duty,first,link,ban,second=z.groups()
    if ctx.startswith(('除','但','或者','并','可以','不','禁止','未','严禁','无','既','且','再','违反','其余','仅','本条')):return
    if ctx.endswith(('是否','不','未','不能','可以','应否','已经','属于','规定的','该','如','包括','本应','或者','和','及')):return
    if not ctx.rstrip('，') or ctx==first or first==second:return
    if re.search('的[，,]|，.{0,19}(?:单位|个人|人民政府|部门|主管机关|委员会|组织|机构|负责人|企业|经营者|当事人|管理人|行政机关|代表|所有人|使用人)(?:也|还|另|并)?$|的$|[前时后][，,]|；|[。]|^当|^在.{0,38}时，|未履行|或者，|，由|始得|方可|才可|否则|并应|并由|但',first):return
    if second.startswith(('不','再无','违反前款','未经','除','另','由其','另有','规定的')) or second.endswith(('时','者除外','除外','的','为','条件下')):return
    if any(s.count('《')!=s.count('》') or s.count('【')!=s.count('】') or s.endswith('、') for s in (ctx,first,second)):return
    return LABEL,ctx,duty,first,link,ban,second

def select(text):
    if '不得' not in text or ('应当' not in text and '必须' not in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '不得' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,ctx,duty,first,link,ban,second=parse(quote)
    assert label==kind
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", "{first}", "{second}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .bothMet ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      e.performed check_{tag}.required = .yes ∧ e.occurred check_{tag}.forbidden = .no) ∧
    (review check_{tag} e = .bothFailed ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      e.performed check_{tag}.required = .no ∧ e.occurred check_{tag}.forbidden = .yes) :=
  outcomes check_{tag} e
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl'''

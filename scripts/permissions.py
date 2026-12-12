"""识别可以、有权引出的行为，核对前置事实与明列主体。"""
import re
from conditional import (SKIP, FILTER, AVOID, STOP, ACTOR, BAD_ACTOR,
                         BAD_PREFIX, BAD_ACTION, phase_ok)
from branches import EXTRA

KINDS={'条件许可行为','条件权利行使','主体许可行为','主体权利行使'}
RULE=re.compile(r'(?:([^，；。！？：]{3,92})，)?([^，；。！？：]{0,44}?)(可以|有权)([^，；。！？：]{2,112})[。；]')
LIMIT=re.compile(r'作为|以此|兵役|动员令|作战|警械|安防|侦查|强制隔离|强制传唤|必要时，|但|或者由|视情|原则上|按照其|以及其他情形|前条|该款|另行|可以不|有权机关|有权部门|有权单位|免予|免于|豁免|另有|不再|从其|情形之一|有下列|个以上条件|经其|法律另|另作|为限|方可|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]')
ROLE_STOP=re.compile('可以|必要|时由|有权|负责|有义务|请示|支持|鼓励|有下列|确需|报送|督促|委托|经批准|认为|提请|经同意|责成|以外|依法|因|违反|允许|按照|如果|以其|需经|及时|无权|必须|规定|委派|指定|授权|认定|要求|提出|申请的|属于|不是|是由|未按|对于|是指|向|批准|督促|组织开展|转交')
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('可以' in x or '有权' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        m=RULE.fullmatch(q)
        if not m or x.count(q)!=1 or LIMIT.search(q):
            continue
        cond,actor,word,act=m.groups('')
        if not (cond or actor) or (cond and not (cond.endswith('的') or phase_ok(cond,word))):
            continue
        if BAD_PREFIX.search(cond) or STOP.search(cond+actor) or STOP.search(act) or BAD_ACTION.search(act):
            continue
        if actor and (not ACTOR.fullmatch(actor) or BAD_ACTOR.search(actor) or ROLE_STOP.search(actor) or BAD_PREFIX.search(actor)):
            continue
        if act.startswith(('由','是','为','视为','作为','机关','部门','单位','的','不','免','按照本','依法不','依据本','认定为','视同')) or len(act)<3:
            continue
        if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (cond,actor,act)):
            continue
        kind=('条件' if cond else '主体')+('许可行为' if word=='可以' else '权利行使')
        return [kind,q,[len(cond),len(actor),len(act)]]

INTRO = '''import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

'''

def render_clause(tag,kind,quote):
    cond,actor,word,act=RULE.fullmatch(quote).groups('')
    mode,res=('may','.allowed') if word=='可以' else ('right','.entitled')
    mid='.outside, .pending' if cond else f'{res}, {res}'
    def option(t):
        return f'some "{t}"' if t else 'none'
    return f'''def check_{tag} : Rule := ⟨.{mode}, {option(cond)}, {option(actor)}, "{act}"⟩
theorem rule_{tag} (x : Request) :
    basis check_{tag} x = {res} ↔ established check_{tag} x :=
  basis_iff check_{tag} x
example : tests check_{tag} =
    [{res}, {mid}, .outside, .outside, .pending, .pending, .outside] := by rfl'''

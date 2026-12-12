"""按职责条款分别核对直接负责与职责分工限定的任务。"""
import re
from conditional import SKIP, FILTER, STOP, AVOID, BAD_PREFIX, BAD_ACTOR
from branches import EXTRA
from reach import OFFICE
KINDS={'直接负责事项','职责分工事项'}
RULE=re.compile(r'([^。；，：]{2,65}?)(负责|(?:应当)?(?:按照|根据|依照|按|在)各自(?:的)?(?:职责|职能)(?:分工|范围内|权限|范围|内)?，?)([^。；：]{3,145})[。；]')
INVALID=re.compile(r'负责|委托|报经|以及其他|所在|申请|经由|审核|按照|根据|依照|涉及|从事|协助|在|经批准|办理|委派|其职责|分别|作出|建立|设立|确定|交由|转交|提请|指定|批准|会同|监督检查|受理|授权|指导|提供|报送|督促|查处|为本|依法|属于|统一|提出|通过|履行|领导|管理的|向|对|由')
UNSAFE=re.compile(r'但|另有|下列|的，|时，|前，|后，|：|；|[()（）][0-9一二三四五六七八九十]|任免|负责人的|负责人[，、]|前条|有权|[“”"\\#*<>…:!！?？;]|适用本|各自职责|除外|本款|本项|或者由|分别由|本条|其他有关法律')
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('负责' in x or '各自' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        m=RULE.fullmatch(q)
        if not m or x.count(q)!=1:
            continue
        who,term,task=m.groups()
        if not OFFICE.search(who) or INVALID.search(who) or BAD_PREFIX.search(who) or BAD_ACTOR.search(who):
            continue
        if '，' in task or '负责' in task[1:] or STOP.search(who+task) or UNSAFE.search(who+task) or task.startswith(('人','，','的','制','部门','单位','机构','机关','同志','领导','和','或者','范围','权限')):
            continue
        if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (who,task)):
            continue
        return ['直接负责事项' if term=='负责' else '职责分工事项',q,[len(who),len(term),len(task)]]

INTRO = '''import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

'''

def render_clause(tag,kind,quote):
    who,term,task=RULE.fullmatch(quote).groups()
    basis='direct' if term=='负责' else 'allocated'
    diff='.missing, .missing' if basis=='direct' else '.outside, .pending'
    return f'''def check_{tag} : Rule := ⟨.{basis}, "{who}", "{task}"⟩
theorem rule_{tag} (x : Record) :
    assess check_{tag} x = .missing ↔
      x.inScope check_{tag}.office check_{tag}.matter = .yes ∧
      allocation check_{tag} x = .yes ∧ x.performed check_{tag}.office check_{tag}.matter = .no :=
  missing_iff _ _
example : tests check_{tag} =
    [.performed, .missing, {diff}, .outside, .pending, .pending] := by rfl'''

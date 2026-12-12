"""区分列明分母的过半数分支。"""
import re
from conditional import FILTER,SKIP,BAD_PREFIX
from branches import EXTRA
from catalogues import BAD
TABLE={'全体代表':'allMembers','全体委员':'allMembers','全体成员':'allMembers','全体组成人员':'allMembers','到会人员':'present','出席人员':'present','出席人':'present','出席会议的代表':'present','到会代表':'present','投票的村民':'voted'}
LABELS={'allMembers':'全体过半数核对','present':'到会过半数核对','voted':'投票人数过半核对'}
KINDS=set(LABELS.values())
RULE=re.compile(r'([^。；：]{0,162}?)('+'|'.join(sorted(TABLE,key=len,reverse=True))+r')(的?)过半数(通过|同意)[，。；]')
REJECT=re.compile('另有|其他条件|以上|未获|未能|未超|没获|不满|不足|不超过|未过|没有|不到|不少于|超过|仅有|低于|未取得|未达|不达|不得|尚未|未得到|除外|免予|不适用|但|否则|例外|未予|前款|改为|[，]未|无须|无需|不得|否决|连同|未被|及其|少于|缺席|委托投票|代为投票|不经|必须有|代投|通讯投票|[;:!?【】]')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD_PREFIX.match(q) or REJECT.search(q) or q.count('过半数')!=1:return
    head,body,de,task=m.groups()
    if head.endswith(('不','未','无','和','或','或者','低于','须有','超过','未有','及','达到','不足')):return
    if not head or any(head.count(a)!=head.count(b) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return LABELS[TABLE[body]],head,body,de,task

def select(text):
    if '过半数' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,BAD)):return
    for line in re.findall(r'[^；。]+[；。]',x):
        m=RULE.match(line)
        if not m:continue
        q=m[0]; info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO = '''import LocalLaw.Majorities

/- 只计算原文明示的过半数要件。计数依次为全体、到会、投票和赞成人数，
适用于每人一票、投票者均到会的情形。分母为零或计数矛盾时不能据此判定。
事项、资格、出席门槛、票的效力、其他程序和例外另核。达到人数门槛不能单独推出决定有效。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Majorities

'''

def render_clause(tag,kind,quote):
    label,head,body,de,task=parse(quote)
    assert label==kind
    pool=TABLE[body]
    a='.insufficient' if pool=='allMembers' else '.exceedsHalf'
    b='.exceedsHalf' if pool=='voted' else '.insufficient'
    return f'''def check_{tag} : Rule := ⟨"{head}", "{body}", .{pool}⟩
theorem rule_{tag} (b : Ballot) :
    assess check_{tag} b = .exceedsHalf ↔
      consistent b ∧ 0 < denominator check_{tag} b ∧
      denominator check_{tag} b / 2 + 1 ≤ b.support :=
  threshold_iff check_{tag} b
example : tests check_{tag} =
    [.insufficient, .exceedsHalf, .exceedsHalf, {a}, {b}, .invalid, .invalid,
     .invalid, .invalid] := by rfl'''

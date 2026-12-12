"""核对明示前提、主管机关及责令改正的内容和时限要求。"""
import re
from conditional import SKIP, FILTER, AVOID, BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK

KINDS={'责令事项核对','限期指令核对','立即指令核对'}
RULE=re.compile(r'([^。；：！？]{4,155}?的)，由([^，。；：！？]{2,52}?)(依法|应当依法|应当)?责令(限期|立即)?(改正|整改|纠正|停止违法行为|停止建设|停止施工|恢复原状|停止侵害|改正违法行为|纠正违法行为)[，；。]')
OFFICE=re.compile(r'(?:部门|机关|政府|委员会|组织|管理局|管理机构|管理处|执法机构|主管机构|机构|单位|街道办事处|办事处|监督局|执法局|执法队|管理所|管理办公室)$')
BAD=re.compile(r'公安|治安|侦查|医药|武装|动物|麻醉|放射|国防|防空|间谍|防范|药物|遗传|禁毒|消毒|军事|狩猎|剧毒|攻击|细胞|网络安全|毒药|侵害人身|防护|爆破|前款|其一|前项|上述|依前|以下行为|另有|本条第|另行|前述|免于|不予|但|例外|从轻|减轻|下列|以下规定|以上规定|下述|上一款|“|”|"|\\|#|「|」|※|…')
BADHEAD=re.compile(r'责令|查处|给予|另按|处以|受到|有权|并处|报请|可以|提请|承担|复议|追究|经查处|警告|处罚决定|经处理|拒不改正|由[^，]*$')
BADOFFICE=re.compile(r'或者|并|决定|会同|处以|可以|责令|责成|规定|应当|责成|没收|依法|提请|报请|分别|根据|责罚|经查|对其|委托|移交|视情|按照|采取|处罚|实施|给予|处理|予以|以及')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):return
    cond,office,marker,timing,content=m.groups('')
    if BAD_PREFIX.search(cond) or BADHEAD.search(cond) or cond.count('，')>3:return
    if not OFFICE.search(office) or BADOFFICE.search(office):return
    if any(t.count(i)!=t.count(j) for t in (cond,office) for i,j in [('（','）'),('《','》'),('(',')')]):return
    label={'限期':'限期指令核对','立即':'立即指令核对','':'责令事项核对'}[timing]
    return label,cond,office,marker,timing,content

def select(text):
    if '责令' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(s in x for s in ('/-','-/','http','```','\ufffd')):return
    if any(r.search(x) for r in (SKIP,FILTER,AVOID,EXTRA,BLOCK,BAD)):return
    for part in re.findall('[^。]+。',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1:continue
        parsed=parse(m[0])
        if parsed:return [parsed[0],m[0],list(map(len,parsed[1:]))]

INTRO = '''import LocalLaw.Rectifications

/- 按所引分支核对责令事项。适用前提含援引条款、规范词、管辖、对象和例外，须另据全文核实。
发令机关、是否发出相应指令、是否明示所要求的“限期”或“立即”分别核对。
unmarked 仅表示所引责令用语未明示这两个词。期限长短、后续履行、其他措施及法律效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Rectifications

'''

def render_clause(tag,kind,quote):
    label,cond,office,marker,timing,content=parse(quote)
    assert label==kind
    mode={'限期':'deadline','立即':'immediate','':'unmarked'}[timing]
    cases={'限期':'.matched, .timingGap, .timingGap, .pending',
           '立即':'.timingGap, .matched, .timingGap, .pending',
           '':'.matched, .matched, .matched, .matched'}[timing]
    return f'''def check_{tag} : Rule := ⟨"{cond}", "{office}", "{marker}", .{mode}, "{content}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ matched check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .wrongOffice, .missing, .pending, .pending, .pending,
     {cases}] := by rfl'''

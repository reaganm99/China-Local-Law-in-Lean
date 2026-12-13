"""核对明文所列机关设立的基金、委员会或专家库，区分授权、筹备和实际设立。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

LABEL={'fund':'基金或专项资金的设立记录','committee':'委员会的设立记录','panel':'专家库的设立记录'}
KINDS=set(LABEL.values())
HEAD=re.compile(r'((?:本级|本市|本省|各级|各|全省|当地|地方各级|自治区|自治州|乡镇|乡（镇）|省|市|区|县|州|区县|市、县|县（市、区）|省、市、县|市、区|市、县（区）|市、县（市、区）|县级以上|同级|区、县|乡、镇|县级以上地方|省、设区的市|省、市、县（市、区）|省级|上级|市、区县|乡（镇）、街道|市和区|市和区、县|市、县级|县级|自治县|省和设区的市)?(?:人民政府|人民代表大会|人民代表大会常务委员会|人大常委会|常务委员会|人大|街道办事处|村民委员会|居民委员会|村民会议|村民代表会议|业主大会|业主委员会|职工代表大会|工会))(依法)?设立([^。；：，、（）《》“”]{1,42}?(?:基金|资金|委员会|专家库))(，[^。；：]+)?。')
BLOCK=re.compile('拒绝|追究|免除|不设|责令|另有|应急|公告送达|处以|拒不|除.*外|其中|但是|以外|不符合|根据前|前款|本条|或者|核准后|涉及|有条件的|药|血液|临床|医疗|实验|枪|生物|病毒|疾病|警|武装|作战|毒|军|疫|事故|犯罪|爆|治安|呼吸|感染|养殖|暴力|安防|危险|动物|培养基|样品|侦查|消防|武器|监控|侦察|救援|害虫|技术防范|病原|安全检查|检验|检测|攻击')
def parse(q):
    if not 8<=len(q)<=213 or q.count('设立')!=1:return
    z=HEAD.fullmatch(q)
    if not z or any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK)):return
    office,qual,target,rest=z.groups('')
    if re.search('联系点和|资金等|用于|经批准|其他|依法|并|应当|可以|牵头|按照|协助|对.*的|的设|以下|会同|接受|分别|^的|决定|，|立法工作机构|由|依照|管理的|协商|以上|同级|县级|相应的|及时|专项工作机构|承担|具体负责|负责|必要|符合|根据|工作需要|以上|有条件|职责|国家规定|委托|审议|经费|主任|审查后|经费|聘请|设立的|人民政府|建立|制定|或|事项|条件',target):return
    mode='panel' if target.endswith('专家库') else 'committee' if target.endswith('委员会') else 'fund'
    return LABEL[mode],mode,office,qual,target,rest
def select(text):
    if '设立' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '设立' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.CreationRecords

/- 仅核对指定机关及对象的实际设立记录。先在外部核实适用地域、时点、权限、对象和例外。
明列“依法”时还须核实依据。缺少材料不表示未设立。筹备、获准、后续管理和具体用途另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CreationRecords
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,actor,qual,name,rest=parse(quote)
    assert typ==kind and qual in ('','依法')
    law=bool(qual)
    term='e.lawful = .yes ∧ ' if law else ''
    field={'fund':'fundCreated','committee':'committeeCreated','panel':'panelCreated'}[mode]
    opts=', '.join(str(mode!=x).lower() for x in ('fund','committee','panel'))
    return f'''def check_{tag} : Rule :=
  ⟨"{actor}", "{name}", .{mode}, {str(law).lower()}⟩
theorem rule_{tag} (e : Evidence) (h : e.scope = .yes) :
    hasRecord check_{tag} e ↔ e.authority "{actor}" = .yes ∧ e.sameTarget "{name}" = .yes ∧
      {term}e.{field} = .yes := by
  simp [hasRecord, check_{tag}, recorded, h]
example : tests check_{tag} =
    [true, false, false, false, {str(not law).lower()}, {opts}, false] := by rfl'''

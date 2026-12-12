"""核对地方政府和其所属部门的层级、地域和明示任务。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

LEVELS=['province','city','dividedCity','countyCity','county','district','township','town']
GROUPS={}
def register(names,levels):
    for name in names.split():
        assert name not in GROUPS
        GROUPS[name]=levels.split()

register('县级以上 县级以上地方','province city dividedCity countyCity county district')
register('县级 县级地方 县（市、区） 县（市、区）级 县（区、市） 区（市）县 区（县、市） 区、县（市） 县（市）区 县、市、区','countyCity county district')
register('市、县（市、区） 市、县（区、市） 市、县（市）区 市、县、市辖区和县级市 市、县（市）、区 市和县（市、区） 市、区（县、市） 市、区、县（市） 市、县级 市、区（市）县 市、县（市）和区 市、区（市、县） 市和区（市）县 市、县（市、区）两级','city countyCity county district')
register('市、县（区） 市、区（县） 市、县、区 市、区、县 市和区、县 市和县（区） 市、县和区 市和区（县） 市、区和县 市、县（区）两级','city county district')
register('市和区 市、区 市、区两级 市、各区 市、辖区','city district')
register('市、县 市和县 市、县两级','city county')
register('市、县（市）','city county countyCity')
register('市、县级市、区 市、区（市）','city countyCity district')
register('省、设区的市 省和设区的市 设区的市级以上 设区的市以上','province dividedCity')
register('省、市 省和市','province city')
register('省、市、县（市、区） 省、各市、县（市、区）','province city county countyCity district')
register('省、设区的市、县（市、区）','province dividedCity county countyCity district')
register('县（区） 区（县） 区、县 县、区 区和县','county district')
register('乡镇 乡（镇） 乡、镇 乡和镇','township town')
for key,level in [('省','province'),('市','city'),('设区的市','dividedCity'),('县级市','countyCity'),
                  ('县','county'),('区','district'),('乡','township'),('镇','town')]:
    register(key,level)
FORMS={'应当':'duty','必须':'duty','可以':'power','有权':'power','负责':'assignment'}
KINDS={'层级职责核对','层级履行核对','层级权限核对'}
LABEL={'duty':'层级履行核对','power':'层级权限核对','assignment':'层级职责核对'}
BOTH={'及其有关部门','及有关部门','及其相关部门','及相关部门','和有关部门','和相关部门','和其有关部门','及其所属部门','及其各部门','及其职能部门','和其所属部门','及其工作部门'}
RULE=re.compile(r'([^，；。：]{1,21}?)人民政府([^，；。：]{0,24}?)(应当|必须|可以|有权|负责)([^；。：]{3,175})[。；]')
BAD_DEP=re.compile(r'^(?:和|与|及|的?其他|会同|指定|所属的|、|委托|对|根据|按照|是|或者)|以及|等有关|和其他|人民政府|及其|可以|应当|组织实施|不得|确定的|(?:部门|机关|机构|委员会|组织|单位)和|或者|人民代表大会|批准|指定的|会同|履行|负责|要求|、|检查|依据|建立')
BAD_TASK=re.compile(r'^(?:人|同志|的|或者|为其|按其|就其|，|和|与|及|、)|前述|前项|本条|，但|，否则|除非|例外|另行规定|下列|有下述|，由|，经|，.*(?:部门|人民政府|单位|机构|组织|委员会|机关|学校|企业|当事人)(?:依法|也|还)?(?:应当|必须|可以|有权|负责|不得)|的除外|不得|下述|应当由|[;:!?]')
def parse(q):
    m=RULE.fullmatch(q)
    if not m:return
    level,dep,form,task=m.groups()
    if level not in GROUPS or BAD_TASK.search(task):return
    if dep and dep not in BOTH and (not dep.endswith(('部门','主管机关','管理机构','行政机关','管理委员会','管理局','委员会')) or BAD_DEP.search(dep)):return
    if any(w in task for w in FORMS if w!='负责') or (form=='负责' and task.startswith(('人员','人','部门','单位','机构','同志'))):return
    if any(t.count(a)!=t.count(b) for t in (level,dep,task) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return LABEL[FORMS[form]],level,dep,form,task

def select(text):
    if '人民政府' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))+[len(GROUPS[info[1]])]]

INTRO='''import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

'''

def render_clause(tag,kind,quote):
    label,word,dep,modal,task=parse(quote)
    assert label==kind
    levels=GROUPS[word]
    form=FORMS[modal]
    dept=re.sub(r'^(及其|和其|及|和)','',dep) if dep in BOTH else dep
    body=f'(some "{dept}")' if dept else 'none'
    names=', '.join('.'+x for x in levels)
    success={'duty':'fulfilled','power':'empowered','assignment':'assigned'}[form]
    probes=[success if k in levels else 'differentLevel' for k in LEVELS]
    probes+=(['missing','pending'] if form=='duty' else [success,success])
    probes+=['outside','pending','pending','differentBody','pending','notApplicable','pending']
    probes+=([success,success,'pending'] if dep in BOTH else
             ['differentBody',success,'differentBody'] if dep else [success,'differentBody','pending'])
    outputs=', '.join('.'+o for o in probes)
    return f'''def check_{tag} : Rule :=
  ⟨"{word}人民政府", [{names}], {body}, {str(dep in BOTH).lower()}, .{form}, "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .differentLevel ↔
    (e check_{tag}).area = .yes ∧ ∃ k, (e check_{tag}).category = some k ∧
      k ∉ check_{tag}.named := other_level_iff check_{tag} e
example : tests check_{tag} =
    [{outputs}] := by rfl'''

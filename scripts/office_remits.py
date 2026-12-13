"""按明示机关、组织或单位核对管辖范围和行为记录。"""
import re
from conditional_routes import safe,clean,DROP,EXCEPTION
OPS={'负责':'responsible','主管':'responsible','应当':'duty','必须':'duty','可以':'permission','不得':'prohibition','有权':'entitlement'}
LABEL={k:'机构身份与'+v+'记录' for k,v in zip(['responsible','duty','permission','prohibition','entitlement'],['职责','应办事项','可选事项','禁止事项','权利行使'])}
KINDS=set(LABEL.values())
ANS={'responsible':('carriedOut','absent'),'duty':('carriedOut','absent'),'permission':('used','unused'),'entitlement':('used','unused'),'prohibition':('detected','notSeen')}
HEAD=re.compile('([^，。；：]{1,66}?(?:政府|部门|机关|机构|委员会|办事处|大会|主席团|代表团|组织|单位|企业|法院|检察院|管理局|社会团体|人民团体|办公室|理事会|管理处|联合会|协会|工会|学校|服务中心|办事机构|街道办|合作社|公司|村委会|居委会|人大常委会|常委会|人民政协|管理人|经营者|经营单位|服务机构|管理单位|事业单位|用人单位|建设单位|基层组织|代表小组|会议|议事机构|服务组织|公用事业单位|负责人|单位负责人|经营主体|服务企业|大会主席团|执法人员|行政人员))('+ '|'.join(OPS)+')(.{2,225})。')
def parse(q):
    m=HEAD.fullmatch(q)
    if not m or not safe(q) or DROP.search(q) or EXCEPTION.search(q):return
    who,op,what=m.groups()
    if re.search('^(?:接受|由|向|将|经|对|从|报|为|因|按照|涉及|在|自|根据|如果|与|有关规定|除|未经|或者|如|并|禁止|属于|经由|关于|此外)|应当|可以|不得|必须|有权|未按|未依法|对其|所称|是否|认为|要求|责令|督促|提请|领导|委托其|指定其|建议|不履行|并由',who):return
    if re.search('对|向|负责制|工作实行|由|负责(?!人)|对于|不得|组织并|实行|提出|还需|适用|履行|不履行|实行|接受|报请|执行|行使|按照|承担|依法|按照|有权|申请|控制|进行|，|批评|采用|参加|办理|使用|未经|选举产生|出席',who):return
    if any(who.count(a)!=who.count(b) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if what.startswith(('制','的','人','机关','单位','部门','机构','，','、','不','同志','范围','责任','或者','有权')) or what.endswith(('的','等','或','和','及','除外','期间','后','时')):return
    if re.search('应当|可以|不得|必须|有权(?!人|证)|严禁|禁止|，由|，经|，如|，若|，对[^，]{1,15}的，|另有规定|另有约定|无需|免于|不必|不再|未按|的，',what):return
    mode=OPS[op]
    return LABEL[mode],mode,who,op,what
def select(text):
    if not any(w in text for w in OPS):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
def render_clause(tag,kind,quote):
    typ,mode,who,op,what=parse(quote)
    assert typ==kind and quote==who+op+what+'。'
    yes,no=ANS[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{what}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = finding check_{tag}.role true ↔ e.sameCase = true ∧
    e.identity check_{tag}.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_{tag}.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_{tag}.office check_{tag}.remit = .yes :=
  seen_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .{no}, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl'''

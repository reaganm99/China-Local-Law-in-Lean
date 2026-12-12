"""核对“依法”所限定的义务、许可、权利和办理主体。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from rectifications import BADOFFICE
FORMS={'应当':'duty','必须':'duty','可以':'permission','有权':'right','由':'assigned'}
LABELS={'duty':'依法履行事项核对','permission':'依法许可事项核对','right':'依法行权事项核对','assigned':'依法办理主体核对'}
KINDS=set(LABELS.values())
RULE=re.compile(r'((?:[^。；：]{1,105}，)?)([^，。；：]{1,55}?)(应当|必须|可以|有权)依法([^。；：]{2,125})[。；]')
ASSIGN=re.compile(r'([^。；：由]{0,125})由([^，。；：]{2,56})依法([^。；：]{2,125})[。；]')
REJECT=re.compile(r'下列|不予|尚未|未能|没有|不得|未依|未按|不按|不依|另行规定|从其|前项|以上规定|另作|免于|但是|无须|无需|其他情形|不再|前条|上述|本条|但|除非|不应当|不可以|不具有|强制措施|案件侦查|刑事|刑罚|追究|罪|执行职务|拘留|监控|枪|毒|警务|网络安全|治安|医疗|强制执行|人身伤害|安全防范|安防|灾害预警|安全检查|[,;:!?]')
ACTOR=re.compile(r'(?:政府|部门|局|机关|组织|办公室|机构|单位|企业|管理人|受托人|所有人|使用人|社会团体|管理处|委员会|常委会|办事处|人民代表大会|代表团|主席团|会议|学校|个人|公民|村民|居民|申请人|人|代表|经营者|劳动者|管理者|所有者|消费者|投资者|职工|工会|公司|协会|法院|检察院|组织者|业主|执法队|工作人员|组织和个人|服务提供者|经营户|教师|人员|成员|监护人|业主大会|联合会|团体|合作社|承包方|当事人|各方|双方|行政相对人)$')
BAD_ACTOR=re.compile(r'^向|^由|^从|^以|^因|^为|^在|^未经|^对|^依|^经|^当|^有权|^由其|^并|^给|^委托|^接受|^除|^等|^属于|^提请|^涉及|^提出|^需要|^依法|^申请办理|^指定|^建议|^要求|^责令|如有|凡是|责成|根据|不履行|告知|请求|需要|责令|要求|不得|有权|可以|必须|应当|通知|规定由|经由|根据|受理|申请办理|未履行|或由|提请|交由|聘请|规定的其他|会同|移送|决定由')
BAD_ACTION=re.compile(r'^设立的|^成立的|^取得的|^已经|^应当|^由|^或者|^不|^和|^，|^及|^、|^等|^取得.+的，|^登记的|^审批的|^制定的|^负责的|^办理的|^批准的|^作出的|^需要|^实施的|^可以|^享有的|^进行的|^所|^应|的，|，由|，但|有权|可以|必须|应当|禁止|不得|应予|不需要|前述|方可|，[^，]{1,22}负责|，经|，其|，或者由|[的和与及向、]$')
def parse(q):
    if REJECT.search(q) or q.count('依法')!=1:return
    m=RULE.fullmatch(q)
    if m:pre,who,word,task=m.groups()
    else:
        m=ASSIGN.fullmatch(q)
        if not m:return
        pre,who,task=m.groups()
        word='由'
        if BADOFFICE.search(who) or pre.endswith(('应当','可以','必须','可','应','理','自','不','或','如果')):return
    if not ACTOR.search(who) or BAD_ACTOR.search(who) or BAD_ACTION.search(task):return
    if '应当' in pre or '可以' in pre or '必须' in pre or '有权' in pre or '由' in pre:return
    if task.count('，')>2 or pre.count('，')>3:return
    if any(t.count(a)!=t.count(b) for t in (who,task,pre) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return LABELS[FORMS[word]],pre,who,word,task

def select(text):
    if '依法' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

'''

def render_clause(tag,kind,quote):
    label,pre,actor,op,task=parse(quote)
    assert label==kind
    form=FORMS[op]
    none={'assigned':'assignmentOnly','duty':'notPerformed','right':'unexercisedRight','permission':'optionUnused'}[form]
    return f'''def check_{tag} : Rule := ⟨"{pre}", "{actor}", .{form}, "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .confirmed ↔ verified check_{tag} e :=
  verified_iff check_{tag} e
example : tests check_{tag} =
    [.confirmed, .deviation, .pending, .{none}, .{none}, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl'''

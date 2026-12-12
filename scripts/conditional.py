"""识别原文中由“的，”引出、具有单一规范词的条件句。"""
import re
from limits import SKIP

KINDS = {'条件义务','条件禁止'}
BODY = re.compile(r'([^，；。！？：]{3,88}的)，([^，；。！？：]{0,28}?)(应当|必须|不得)([^，；。！？：]{2,96})。')
STOP = re.compile(r'应当|必须|不得|不准|严禁|禁止|不应|可以|有权|下列|但是|除外|另有规定|前款|本条|以上规定|按照前|参照前|第二款|第三款|第四款|另行处理|无需|不必|《[^》]*$|[“”"\\#*<>；：…]|第[一二三四五六七八九十百零]+[款项]|未经核实')
ACTOR = re.compile(r'.*(?:政府|部门|机关|单位|委员会|责任人|申请人|当事人|组织|个人|管理人|所有权人|经营者|所有人|使用人|服务人|负责人|机构|企业|人民法院|检察院|代表|学校|业主|建设方|公司|村民|居民|公民|职工|管理者|承包人|承包方|承租人|出租人|开发商|驾驶人|经营人|产权人|用人单位|权利人|义务人|劳动者|人员|消费者|社会团体|协会|管理局|经营户|受理人|法人|行政相对人|受托人|委托人|投标人|招标人|监护人|执法机构|理事会|经营单位|出让人|受让人|人民团体|人民代表大会|常委会|主管机关|执法部门|单位和个人)$')
AVOID = re.compile(r'属于下列|有下列|凡有|除.{1,22}外|不适用|除非|依法追究刑事责任|给予处分|但[有是，]|不受.{1,8}限制|可以免|不需要|例外|参照本|未按前|按前|除依法|另有约定|免予|不要求')
FILTER = re.compile(r'枪|武器|刀具|防爆|军火|制毒|爆破|毒品|菌种|炭疽|培养基|安检|传染病病原|炸药|爆炸装置|战斗|作战|军用设施|军事设施|导弹|炮弹|弹头|枪械|射击|毒素|实验动物|基因工程|生物制品|实验操作|特种设备操作|核材料|生物安全|活体样本|养殖技术|药剂|放射性|涉枪|反恐|暴力袭击|枪弹|军械|基因编辑|武装|爆炸品|病毒|病菌|病虫害|配制|火药|定向爆破|感染性|枪炮|枪支|核酸|细菌|实验室|药物剂量|疫苗|药品使用|病理|病原体|军事秘密|袭击|操作规程|信息系统漏洞')
BAD_PREFIX = re.compile(r'^(?:但|并|且|否则|或者|以及|同时|然而|因此|其中|其余|从而|仍|由其|除|而|对于上述|对此|[（(［【①②③④⑤⑥⑦⑧⑨⑩])')
BAD_ACTOR = re.compile(r'^(?:因|经|向|由|在|对|从|对于|按照|依据|需要|相关的|通过|申请办理|要求|除|委托|负责|接受|取得|未|根据|经由|为了|报请|通知|其他的)|督促|责令|建议|要求|责成|规定|、等')
BAD_ACTION = re.compile(r'^(?:再|亦|仍|不再|无需|另有|依照其|由其|适用前|从其|除|不予|可以|免于|且)|的除外|除外|不得|另行规定|按照该|按照其|本款|下列|规定的除外')

def guarded(text, timed=False):
    x = re.sub(r'[\s\u200b\ufeff]', '', text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or SKIP.search(x) or FILTER.search(x) or AVOID.search(x):
        return
    if (not timed and '的，' not in x) or any(v in x for v in ('/-','-/','http','```','\ufffd')):
        return
    for part in x.split('。')[:-1]:
        q = part+'。'
        m = (PHASE if timed else BODY).fullmatch(q)
        if not m or x.count(q)!=1:
            continue
        cond,actor,word,action = m.groups()
        if timed and (not phase_ok(cond,word) or '前条' in q or '前述' in q):
            continue
        if BAD_PREFIX.match(cond) or STOP.search(cond+actor) or STOP.search(action) or BAD_ACTION.search(action):
            continue
        if actor and (not ACTOR.fullmatch(actor) or BAD_ACTOR.search(actor)):
            continue
        if re.search(r'(^|[（(])[一二三四五六七八九十0-9]+[)）]|[；;,:！!?？】]',''.join(m.groups())):
            continue
        if any(a.count('（')!=a.count('）') or a.count('《')!=a.count('》') for a in (cond,actor,action)):
            continue
        if timed:
            label = '批准或同意等前提' if cond.startswith('未经') else ('阶段禁止' if word=='不得' else '阶段义务')
            return [label,q,[len(cond),len(actor)]]
        return ['条件禁止' if word=='不得' else '条件义务',q,[len(cond),len(actor)]]

PAIR = re.compile(r'([^，；。！？：]{2,40})(应当|必须)([^，；。！？：]{2,68})，并(?:且)?([^，；。！？：]{2,68})。')
PAIR_STOP = re.compile(r'或者|另有|必要时|视情况|确需|如有|需要时|如果|经批准后|对于|特殊情况|情形下|酌情|条件的|未通过|未完成|经同意|根据需要|经审查|并非|并不|且不|选择|原则上|方可|还需|未能|视情|除非|，由')
KINDS.add('并列义务')


def pair(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or '，并' not in x or not x.endswith('。') or SKIP.search(x) or FILTER.search(x) or AVOID.search(x):
        return
    if any(v in x for v in ('/-','-/','http','```','\ufffd')):
        return
    for part in x.split('。')[:-1]:
        q=part+'。'
        m=PAIR.fullmatch(q)
        if not m or x.count(q)!=1 or PAIR_STOP.search(q):
            continue
        actor,word,a,b=m.groups()
        if STOP.search(actor+a+b) or not ACTOR.fullmatch(actor) or BAD_ACTOR.search(actor) or BAD_PREFIX.match(actor):
            continue
        if a==b or BAD_ACTION.search(a) or BAD_ACTION.search(b) or b.startswith(('非','不','未','将其作为','由','可','且')):
            continue
        if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or re.search(r'[；;,:！!?？】]',t) for t in (actor,a,b)):
            continue
        return ['并列义务',q,[len(actor),len(a),len(b)]]


PHASE = re.compile(r'([^，；。！？：]{4,90})，([^，；。！？：]{0,28}?)(应当|必须|不得)([^，；。！？：]{2,96})。')
MORE = {'阶段义务','阶段禁止','批准或同意等前提'}
KINDS.update(MORE)


def phase_ok(cond, word):
    if cond.startswith('未经'):
        return word=='不得' and cond.endswith(('许可','批准','同意','授权','核准','审查同意','审查批准'))
    if re.search('及时$|临时$|小时$|同时$|当时$|平时$|目前$|以前$|以后$|前后$|期间内$|日前$|月前$|年前$|天前$|工作日后$|至今|事前$|事后$|日后$|[0-9一二三四五六七八九十]+时$|本规定施行|本条例施行|本办法施行|[前后]者|情况下|除.{0,20}外|届时$',cond):
        return False
    if cond.endswith(('时','前','后','期间','过程中')):
        return True
    return cond.startswith('在') and cond.endswith(('活动中','工作中','程序中','管理中','会议中','服务中'))


def select(text):
    return guarded(text) or pair(text) or guarded(text, True)


INTRO = '''import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

'''


def render_clause(tag, kind, quote):
    if kind=='并列义务':
        a,word,b,c=PAIR.fullmatch(quote).groups()
        variant,expected='both','.aligned, .opposed, .opposed'
    else:
        a,b,word,c=(PHASE if kind in MORE else BODY).fullmatch(quote).groups()
        if kind in ('条件义务','阶段义务'):
            variant,expected='duty','.aligned, .opposed, .aligned'
        else:
            variant,expected='ban','.opposed, .aligned, .opposed'
    if any('"' in part or '\\' in part for part in (a,b,c)):
        raise ValueError(quote)
    return f'''def check_{tag} : Clause := .{variant} "{a}" "{b}" "{c}"
theorem rule_{tag} (f : Key → Fact) :
    evaluate check_{tag} f = .opposed ↔ Opposed check_{tag} f :=
  opposed_iff _ _
example : probes check_{tag} =
    ({expected}, .actionPending, .outside, .scopePending) := by decide'''

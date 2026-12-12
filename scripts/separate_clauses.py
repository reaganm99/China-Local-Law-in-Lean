"""逐句区分同一条号中两个分句所列主体各自应做或不得做的事项。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID,BAD_ACTOR,BAD_PREFIX
from permissions import ROLE_STOP

FORM={'应当':'must','必须':'must','不得':'mustNot'}
LABEL={('must','must'):'两项义务分句核对',('mustNot','mustNot'):'两项禁止分句核对',
       ('must','mustNot'):'先义务后禁止分句核对',('mustNot','must'):'先禁止后义务分句核对'}
KINDS=set(LABEL.values())
CLAUSE=re.compile(r'([^。，；：]{2,52}?)(应当|必须|不得)([^。；：]{3,165})[。；]')
ACTOR=re.compile(r'(?:人民政府|部门|办公室|行政机关|机关|管理局|机构|委员会|常委会|办事处|部门|主管单位|单位|公司|企业|业主|组织|代表|团体|组织者|管理者|经营者|消费者|法人|自然人|公民|个人|居民|村民|委员|经营户|建设者|所有权人|使用权人|权利人|监护人|责任人|持有人|申请人|当事人|管理人|所有人|使用人|出租人|承租人|投标人|招标人|代理人|业主大会|业主委员会|物业服务人|经营管理人|工会|协会|行业组织|学校|高等院校|院校|家庭|教师|家长|学生|劳动者|用人单位|职工|新闻媒体|公共场所|场所管理人|物业服务企业|法院|检察院|人民代表大会|居民会议|村民会议|街道办事处|人民团体|作业人员|工作人员|从业人员|执法人员|主管人员|志愿者|义务人|执行人|村集体经济组织|自治组织|社会公众|服务提供者|养犬人|驾驶人|驾驶员|律师|专业人员|建设方|承包方|有关方面|联席会议|会员|代表团|主席团|委员会组成人员)$')
REJECT=re.compile('本条|另行|前项|前述|上述|但是|除外|不予|免于|除非|下列|以下情形|[;:!?]|不应当|不是|不再|未按|不按照|不符合|其他情形|其中|相应的除外|不得不')
MODAL=re.compile('应当|必须|不得|禁止|可以|有权|不准|严禁|不许|拒绝|不予|责令|无需|免除|不适用')
def parse(q):
    pair=re.findall(r'[^。；]+[。；]',q)
    if ''.join(pair)!=q or REJECT.search(q):return
    if len(pair)==1 and q.count('，不得')==1:
        head,rest=q.split('，不得')
        initial=CLAUSE.fullmatch(head+'。')
        if not initial or initial[2]=='不得' or not rest:return
        pair=[head+'。',initial[1]+'不得'+rest]
    if len(pair)!=2:return
    parts=[];roles=[]
    for sentence in pair:
        m=CLAUSE.fullmatch(sentence)
        if not m:return
        subj,op,act=m.groups()
        if not ACTOR.search(subj) or any(p.search(subj) for p in (BAD_ACTOR,BAD_PREFIX,ROLE_STOP,MODAL)):return
        if re.search('、等|以上的|条件的|以外|除|请求|责成|关于|通知|委托|责令|要求|假如|同意|撤销|申请办理|通过|有权|不仅|其余|其所在|违反|且|不得|而非|以及其他的|前款|本款|下属的|设立的|如果|下列|后由|对其|经批准|之前|应由|未经|凡是|规定的|及其他的|的，由|^其|^该|^在|^凡|^每|^为|^从|^由|^未|^被|^所|^并|^以及|^其他的|^根据|提供的',subj):return
        if op=='不得' and re.search('，(?!或者|或是|或有|也不得)',act):return
        if op=='不得' and re.search('^不|^无|^拒绝.*?，|，依法|，保障|，保护|，通过|，主动|，积极',act):return
        if MODAL.search(act) or re.search('^由|，由|^(?:或者|以及|并由|不再|没有|无须|，)|，其中|，同时由|，经[^，]+，|的除外|，[^，]*负责|^于[^，]*前$',act):return
        if any(t.count(a)!=t.count(b) for t in (subj,act) for a,b in [('（','）'),('《','》'),('(',')')]):return
        roles.append(subj);parts.extend((subj,op,act))
    if roles[0]==roles[1] and parts[2]==parts[5]:return
    return (LABEL[FORM[parts[1]],FORM[parts[4]]],*parts)

def select(text):
    if sum(text.count(w) for w in FORM)<2:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    sentences=re.findall(r'[^。；]+[。；]',x)
    for q in [a+b for a,b in zip(sentences,sentences[1:])]+[s for s in sentences if '，不得' in s]:
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

'''

def render_clause(tag,kind,quote):
    label,a,w,b,c,v,d=parse(quote)
    assert label==kind
    first=FORM[w];second=FORM[v]
    def effect(form):
        return ('satisfied','missing') if form=='must' else ('forbidden','satisfied')
    i,j=effect(first);k,l=effect(second)
    return f'''def check_{tag} : Rule :=
  ⟨⟨"{a}", .{first}, "{b}"⟩, ⟨"{c}", .{second}, "{d}"⟩⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = (.satisfied, .satisfied) ↔
      (e.applies true check_{tag}.first = .yes ∧ e.happened true check_{tag}.first = desired .{first}) ∧
      (e.applies false check_{tag}.second = .yes ∧ e.happened false check_{tag}.second = desired .{second}) :=
  both_iff check_{tag} e
example : tests check_{tag} =
    [.{i}, .{k}, .{j}, .{l}, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl'''

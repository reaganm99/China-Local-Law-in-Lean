"""核对向明确对象提出的请求、申请、异议和建议。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from catalogues import BAD as SENSITIVE
from authorizations import REJECT
from measures import BAD

KINDS={'权利行使对象核对','可选程序对象核对','义务接收对象核对'}
RULE=re.compile(r'([^。；：！？]{1,115}?)(可以|有权|应当|必须)(依法|直接|及时|书面|先行|先|分别|主动|立即|定期)?向([^。；：，！？]{2,68}?)(提出|提交|报送|反映|投诉|举报|申请|提起|请求|报告|移交|移送|提供|说明|通报|告知|汇报|反馈|报请|报备|备案|查询|征求|索取|登记|陈述|出具|送达|发出|转交|交付|支付|缴纳|作出|推荐|公布|披露|公开|公示|报送)([^，。；：！？]{0,70})[，；。]')
RECEIVER=re.compile('(?:人民政府|政府|部门|机关|机构|管理局|委员会|人大常委会|代表大会|办公室|理事会|常委会|专门委员会|办事处|法院|人民检察院|人民法院|人民代表大会|人民代表大会常务委员会|常务委员会|乡镇政府|主席团|主任会议|大会|同级人大|会议|全体代表|联席会议|居民会议|村民会议|村民代表会议|组织|社会公众|公众|社会|业主大会|有关方面|全体业主|权利人|利害关系人|申请人|当事人|举报人|投诉人|受理人|相对人|企业|消费者|公民|居民|劳动者|职工|个人|单位|学校|村民|成员|工会|代表|法人|所有人|使用人|管理人|建设方|用人单位|承办人|承包方|主管机关|上一级机关|代表团|审核机关|经营者|主管单位|人大代表|租赁双方|受让人|委托人|监护人|受害人|有关人员|公众|有关各方|有关各方当事人|管理委员会)$')
SKIP_HEAD=re.compile('所有$|占$|享$|持$|使用$|会$|已经|规定的其他|要求其|由其|被授权|未提交|处分|其他情形|批评教育|监督本|认定为|行政复议决定|执法检查工作|违反|不予|区分|应由|指示|督促|罚款|批准其|予以处罚|按照前|认为不|免予|追究|所在部门的|责令')
BAD_END=re.compile('^(?:的|与|、|和|或|等|以及|而|并且|又|向|应|其余|下列|以下|依法应当)|[及和为并与将向]$|同时$|以后$|期间$|规定的$|之前$|之后$|的情况下$|时$|前$|后$|之日起|以内$|内提出|以下事项|原申请|自受理|前款|本条|其他情形|另行规定|之一|并经|上述|不适用|经批准|或者向|同时向|并向|但|除外')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q) or REJECT.search(q) or SENSITIVE.search(q):return
    head,modal,mark,who,act,obj=m.groups('')
    if STOP.search(head+who+obj) or BAD_PREFIX.match(head) or head.count('，')>2:return
    if SKIP_HEAD.search(head) or not RECEIVER.search(who) or BAD_END.search(obj):return
    if re.search('^其$|并向|或者|有关权力|责令|移交|提交|要求|申报|规定的其他|分别|批准|设立|公示|经由|提请|提出|受理的|应予|主要负责|申诉|作出|相关的|依照|申请办理|指派|依法|申请人提出|负责的|转交|同意|履行',who):return
    if not obj and act not in ('投诉','举报','反映','报告','备案','登记','申请','报备','查询'):return
    if obj.endswith(('的','规定','机关','部门')) or len(obj)==1:return
    if any(t.count(i)!=t.count(j) for t in (head,who,obj) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return {'有权':'权利行使对象核对','可以':'可选程序对象核对'}.get(modal,'义务接收对象核对'),head,modal,mark,who,act,obj

def select(text):
    if '向' not in text or not any(x in text for x in ('应当','可以','有权','必须')):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(r.search(x) for r in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall('[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BLOCK.search(part.replace('有权','')) or BAD.search(part):continue
        xdata=parse(m[0])
        if xdata:return [xdata[0],m[0],list(map(len,xdata[1:]))]

INTRO = '''import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

'''

def render_clause(tag,kind,quote):
    label,lead,word,mod,who,act,obj=parse(quote)
    assert label==kind
    mode,claim={'可以':('permission','mayProceed'),'有权':('right','expresslyEntitled')}.get(word,('obligation','mustProceed'))
    marker=f'some "{mod}"' if mod else 'none'
    group=', '.join('.matched' if f==mode else '.notStated' for f in ('right','permission','obligation'))
    middle='.modifierGap, .pending' if mod else '.matched, .matched'
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{mode}, {marker}, "{who}", "{act}", "{obj}"⟩
theorem rule_{tag} (e : Evidence) (c : Claim) :
    review check_{tag} e c = .matched ↔ matchesRule check_{tag} e c :=
  matches_iff check_{tag} e c
example : tests check_{tag} .{claim} =
    [{group}, .notStated, {middle}, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl'''

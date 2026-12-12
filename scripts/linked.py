"""“并”字连接的要求。保留动作和条件，不推定实际的履行次序。"""
import re
from conditional import SKIP,FILTER,AVOID,BAD_PREFIX,STOP
from branches import EXTRA
from measures import BAD
from catalogues import BAD as SENSITIVE
from joint_tasks import VERB
from restrictions import BLOCK

KINDS={'并列行为核对','并列时效核对','并列公开核对','并列依据核对','并列方式核对'}
RULE=re.compile(r'([^。；：！？并]{0,85}?)(应当|必须)([^。；：！？并]{3,145}?)(，?)(并且|并)([^。；：，！？并]{3,95})[，。；]')
EXTRA_VERB=re.compile(r'^(?:严格|书面|予以|交由|享受|作出|依法|保存|保护|保持|保留|保管|保证|保障|做到|做好|健全|公告|公布|公开|出具|列入|制作|制定|办理|加大|加强|协助|协调|印发|参加|及时|反馈|发布|发给|发送|取得|向[^，]{2,}|听取|告知|在[^，]{2,}|填写|处理|备案|如实|妥善|委托|安排|完善|定期|实施|审议|对[^，]{2,}|将[^，]{2,}|履行|建立|建设|开展|当场|征求|执行|承担|抄送|报[^，]{2,}|报告|报经|报请|报送|持续|按照|按规定|接受|提交|提供|提出|支付|改进|明确|标明|标注|每年|派人|申请|留存|登记|督促|确保|确定|移交|移送|立即|符合|答复|签署|签订|纳入|组织|给予|统一|编制|自觉|落实|规范|解决|记入|记录|记载|设立|设置|说明|负责|载明|返还|退还|送交|送达|逐步|通报|通知|通过|遵守|遵循|配合|配备|采取|采取措施|附具|附送|颁发)')
MODS={'定期':'并列时效核对','及时':'并列时效核对','立即':'并列时效核对','当场':'并列时效核对','每年':'并列时效核对',
      '依法':'并列依据核对','书面':'并列方式核对','如实':'并列方式核对',
      '向社会公众':'并列公开核对','向社会':'并列公开核对','向公众':'并列公开核对'}
NO=re.compile('^(?:，|并|和|与|或|、|的|及|以外|由其|以其|且|有|不|未|可以|选择|依据前|准予|包括|无|须经)|之一|或者|不得|有权|但|下列|，并|，其中|，其余|以及|不再|还可|可以|无需|视情|应由|方可|除外|另有|原则上|情形|未按|有下|未履行|及其他规定|以上的|事后|，由|以及其他|依照前|适用本条|之日起|方式之一|前款所称|[：；]|报经.+批准后|[之前后时的及与为将或、向对和且由]$|之日$|情况下$|过程中$|之后$|期间$|为主$|等方式$|之前$|合$|同步$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q) or BAD.search(q):return
    lead,modal,first,comma,word,second=m.groups()
    if BAD_PREFIX.match(lead) or lead.count('，')>2 or STOP.search(lead+first+second) or NO.search(first) or NO.search(second):return
    if first.count('，')>2 or first==second or not (VERB.match(second) or EXTRA_VERB.match(second)):return
    if not comma and (first.endswith(('兼','合','并','归','附','联合','且','亦','及','与','依','对','中','或','，','申请','后','报','参','将','被')) or first.startswith(('向','通过','在','按照','依据','根据','以','自','对','结合','由','会同')) and not re.search('办理|提出|提交|报告|公告|公布|报送|完成|说明|制定|编制|确定|登记|进行|采取|申请|组织|负责|处理|提供|建设|建立|协商|通知|告知|审查|出具|发放',first)):return
    if re.search('(?:^|，)(?:根据|依照|按照|依据|通过|结合|向|对|在|自)[^，]{1,60}(?:实际|规定|情况|方式|程序|要求|职责|部门|机关|政府|条件|需要|意见|办法|原则|日期|时间|之内|范围内|发现|单位|基础上)$',first):return
    if re.search('^并(?:处|罚|联|列|行|肩|重|入|购|案|发|网|轨|提|从|依法处|报废|处以|指导其|由)',word+second) and not second.startswith(('提交','提供','提出','提请')):return
    if any(t.count(a)!=t.count(b) for t in (lead,first,second) for a,b in [('（','）'),('《','》'),('(',')')]):return
    mod=next((w for w in MODS if second.startswith(w)),'')
    act=second[len(mod):]
    if len(act)<2:return
    if mod.startswith('向') and not act.startswith(('公开','公告','公布','公示','发布')):mod='';act=second
    if mod=='书面' and not act.startswith(('答复','通知','报告','回复','告知','反馈','说明','报送','提出')):return
    if first==act or first.endswith('，'):return
    return MODS.get(mod,'并列行为核对'),lead,first,comma+word,mod,act
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '并' not in x or not ('应当' in x or '必须' in x) or len(x)>1050 or not x.endswith('。'):return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,SENSITIVE)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or BLOCK.search(part) or BAD.search(part) or x.count(m[0])!=1:continue
        data=parse(m[0])
        if data:return [data[0],m[0],list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

'''
MODES={'并列行为核对':'none','并列时效核对':'timing','并列公开核对':'audience','并列依据核对':'legalBasis','并列方式核对':'form'}


def render_clause(tag,kind,quote):
    label,lead,first,word,mod,act=parse(quote)
    mode=MODES[label]
    extra='.'+mode+(f' "{mod}"' if mod else '')
    tests=', '.join('.detailMissing' if t==mode else '.met' for t in ('timing','audience','legalBasis','form'))
    unknown='.pending' if mod else '.met'
    return f'''def check_{tag} : Rule := ⟨"{lead}", "{first}", {extra}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [.met, .firstMissing, .secondMissing, .bothMissing, {tests},
     {unknown}, .outside, .pending, .pending] := by rfl'''

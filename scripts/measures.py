"""保留义务主体和事项，核对设立、健全、制定、编制与纳入的不同要求。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK

KINDS={'建立或设立事项','健全或完善事项','建立与健全事项','制定文件','编制文件','纳入或列入事项'}
CREATE=('建立','设立')
IMPROVE=('健全','完善')
BOTH=('建立健全','建立、健全','建立和健全','建立并健全','建立并完善','建立和完善','建立、完善','建立完善')
DOCUMENT=('制定','制订','编制')
VERBS='|'.join(BOTH+CREATE+IMPROVE+DOCUMENT)
RULE=re.compile(r'([^。；：！？]{0,96}?)(应当|必须)('+VERBS+r'|将|把)([^，。；：！？]{3,92})[，；。]')
INCLUDE=re.compile(r'(.{2,60}?)(纳入|列入)(.{2,56})')
ITEM=re.compile(r'(?:制度|机制|体系|系统|规则|规程|台账|台帐|登记簿|名录|目录|名单|标准|档案|数据库|平台|信息库|资源库|资料库|信用记录|记录|清单|网络|队伍|组织|协会|机构|委员会|工作组|领导小组|办公室|理事会|基金|中心|服务站|工作站|管理站|联席会议|专项资金|工作专班|渠道|程序|办法|责任制|基准|预案|流程|方案|模式|账户|档案库|信息系统|人员库|标识|工作计划|救助金|专门机构|服务窗口|专户|工作小组|举报电话|热线电话)$')
DOC=re.compile(r'(?:制度|办法|措施|工作规范|规范|标准|计划|规划|方案|细则|规定|规则|章程|清单|名录|目录|规程|预案|指南|指引|守则|公约|报告|预算|决算|政策|行动纲要|基准|制度和标准|程序|工作要点|条例|规划纲要|守则|纲要|管理要求|技术规程)$')
TARGET=re.compile(r'(?:计划|规划|财政预算|预算|指标|范围|体系|目录|清单|名录|档案|评价|考核|管理|工作|内容|制度|课程|教育|项目|考核范围|培训|目标|事项|重点|数据库|信息库|平台|经费|政策|系统|机制|记录|台账|计划之中|规划之中|公共服务|考核内容|项目库|预算管理|计划中|规划中|工作安排)$')
BAD=re.compile(r'但|另有|下列|前款|前条|如有|视情|之一|或者|除.+外|选择|原则上|其他情形|方可|例外|不适用|另行|另定|无需|其他规定|予以免|无须|必要时|本款|不再|有关规定的|[;:!?【】]|[（(][一二三四五六七八九十0-9]+[)）]|[①②③④⑤⑥⑦⑧⑨⑩]|临床|军用|侦查|应急处置技术|安全防范|安检|反恐|危险物品|有毒物质|武装|血液制品|网络安全|消毒|放射性|防范设施|病毒|遗传资源|防疫|治安防控|治安管理|技术防范|保密工作')
BEGIN=re.compile('^(?:和|、|等|的|与|及|以外|由|为|或|健全和|完善和|之|并|将|纳入|列入|同时|后|不|就是|相关的其他|以下)')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q):
        return
    lead,word,verb,obj=m.groups()
    if BAD_PREFIX.match(lead) or STOP.search(lead+obj) or lead.count('，')>2:
        return
    target=''
    if verb in ('将','把'):
        pair=INCLUDE.fullmatch(obj)
        if not pair or not TARGET.search(pair[3]):
            return
        obj,op,target=pair.groups()
        verb+=op
        if BEGIN.match(target) or re.search('纳入|列入|办理|交由|以后|之后|报请|提请|提出|设为',target):
            return
        label='纳入或列入事项'
    elif verb in DOCUMENT:
        if not DOC.search(obj):
            return
        label='编制文件' if verb=='编制' else '制定文件'
    else:
        if not ITEM.search(obj):
            return
        label='建立或设立事项' if verb in CREATE else '健全或完善事项' if verb in IMPROVE else '建立与健全事项'
    if BEGIN.match(obj) or re.search('纳入|列入|并将|并向|并对|应予|并按照|并由|并依法|并且|^并|^其$|^本条|^上述|^前述',obj):
        return
    if any(t.count('（')!=t.count('）') or t.count('《')!=t.count('》') or t.count('(')!=t.count(')') for t in (lead,obj,target)):
        return
    return label,lead,verb,obj,target

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('应当' in x or '必须' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,BLOCK)):
        return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or x.count(m[0])!=1 or BAD.search(part):
            continue
        data=parse(m[0])
        if data:
            label,lead,verb,obj,target=data
            return [label,m[0],[len(lead),len(verb),len(obj),len(target)]]

INTRO = '''import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

'''
MODES={'建立或设立事项':'establish','健全或完善事项':'improve','建立与健全事项':'both','制定文件':'formulate','编制文件':'compile','纳入或列入事项':'includeIn'}


def render_clause(tag,kind,quote):
    label,lead,verb,obj,target=parse(quote)
    mode=MODES[label]
    route='.'+mode+(f' "{target}"' if target else '')
    mid='.met, .missing' if mode in ('establish','formulate') else '.missing, .met' if mode in ('improve','compile') else '.missing, .missing'
    return f'''def check_{tag} : Rule := ⟨{route}, "{lead}", "{obj}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missing ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [.met, .missing, {mid}, .pending, .outside, .pending] := by rfl'''

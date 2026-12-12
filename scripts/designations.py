"""从“由……办理”分句提取指定主体，区分决定、实施、组织和公布等不同角色。"""
import re
from conditional import SKIP,FILTER,AVOID,BAD_PREFIX,STOP
from branches import EXTRA
from catalogues import BAD as SENSITIVE
from measures import BAD

TYPES={
'决定审批主体':('决定','批准','审定','审批','核准','审查','审核','审议','确定','认定','核定','评定','同意','确认','审议决定','裁决'),
'组织实施主体':('组织实施','组织开展','组织编制','组织制定','组织','实施','执行','具体实施','统一组织','统筹','牵头','协调'),
'制定编制主体':('制定','另行制定','编制','制订','另行制订','规定','另行规定','拟订','拟定','编写','修订','提出'),
'公告发布主体':('公布','发布','公告','公示','向社会公布','统一公布','向社会公告','通知','告知','通报','印发'),
'办理管理主体':('办理','处理','受理','登记','备案','管理','承担','负责','具体负责','统一管理','支付','提供','发放','安排','补偿','保障','给予补偿','给予奖励','监督','指导','考核','评价','核发','颁发','收取','签发'),
'责令改正主体':('责令改正','责令限期改正','责令立即改正','责令停止违法行为','责令限期整改','责令整改')}
KINDS=set(TYPES)
VERBS={word:kind for kind,words in TYPES.items() for word in words}
ORG=r'(?:人民政府|政府|部门|委员会|机关|机构|单位|组织|企业|公司|管理局|办公室|主管部门|主管机关|工作机构|管理机构|学校|管理处|办事处|人民法院|人民检察院|人民代表大会|代表大会|常委会|主任会议|主席团|代表团|协会|理事会|工会|村民会议|村民代表会议|业主大会|业主委员会|经济合作社|合作社|基金会|管理委员会|监事会|董事会|社会团体|财政|管理中心|服务中心|会议|人民团体|议事协调机构)'
RULE=re.compile(r'([^。；：！？由]{0,100})由([^。；：，！？由]{1,56}?'+ORG+r')(依法)?('+'|'.join(sorted(VERBS,key=len,reverse=True))+r')([^。；：，！？]{0,70})[。；，]')
UNSURE=re.compile(r'另有|前款|下列|其他情况|其他情形|例外|视情|另行处理|酌情|可以|可由|或由|应由|须由|改由|交由|报由|按其|不由|先由|仍由|并由|再由|均由|有权|不得|无需|予以免|不适用|无须|必须|方可|也由|分别由|未经|免予|经由|自由|理由|同意后|批准后|审批后|决定后|审核后|核准后|择一|以外|或者|其中|依法追究|其他规定|之一|依照前|行政拘留|强制执行|公安机关|行政处罚法|涉嫌犯罪|移送|构成犯罪|根据需要|不予|管制器具|保卫|治安|警察|病害|国防|武装|攻击|狩猎|军事|反间谍|防空|保密|特种设备|人民武装|民兵|兵役|侦察|应急防护|技术防范|警务|基因|生物|毒品|实验室|医疗技术|烈性|放射性|火器|射击|防控技术')
BAD_ORG=re.compile('^(?:其|该|此|原|本人|本单位的|其余|前述|上述|于|所在的|具有|与|按|对|由|和|有条件|所|经|应|省级以上的其他|相关的其他|不|依|申请|需要|有权|以|接受)|负责|依照|委托|申报|批准|指定|确定|授权|移交|交给|选择|有关规定|承担|组织实施|管理的|会同|报请|提请|依法|规定的|按照|进行|监督的|履行|实施的|认定|调查|主管的|提出|制定的|所在的|审批的|设立|建立|所在地的其他')
BAD_TAIL=re.compile(r'^(?:后|前|的|时|、|和|及|为主|机构|部门|人员|者|人|下列|与|方可|确认后|并由|应当|是否|工作机构|单位|机关|决定的|管理的|发放的|或者|后方可|建设的|后报|完毕|权|之日|期间|同时|其他|外|之|以后|部分|费|后向)|并由|另行|由|按照前|以下情形|后实施|再报|报经|报请|依法由|的除外|之一|[的时前后和及为与或、]$|期间$|之前$|之后$|之日起$|为主$|过程中$|以下$|以上$|在内$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BAD.search(q.replace('另行制定','制定').replace('另行规定','规定').replace('另行制订','制订')) or UNSURE.search(q):
        return
    lead,org,law,verb,tail=m.groups('')
    if BAD_PREFIX.match(lead) or lead.count('，')>2 or STOP.search(lead+org+tail):return
    if BAD_ORG.search(org) or BAD_TAIL.search(tail):return
    if len(tail)==1:return
    if re.search('的(?:部门|单位|机关|机构|组织|人民政府|企业|委员会|管理局)|部门负责|机关负责|单位负责|人员负责|会同.*批准|代表大会审议|行政部门办理|委员会办理',tail):return
    if re.search('^(?:为|其|会议|经|届满|和|是|方案的|给|之后|决定是否|该|上级|部门|过程中|不|向其|该项|者|人|行政机关|单位|部门|所|事项的|并在|事项由)',tail):return
    if verb=='提出' and not re.search('建议|议案|草案|方案|意见|报告|计划|人选|提名|候选|申请|办法|名单|要求|议题|预算|安排|调整|请求|动议|书面',tail):return
    if verb in ('负责','组织','管理','统一管理') and re.search('部门|主管机关|单位|管理机构',tail) and not tail.startswith(('有关部门','相关部门','有关单位','相关单位')):return
    if lead.endswith(('委托','授权','依照','不再','应当','直接','改为','原则上','可','应','以','所','由','得','方能','统一','先行','需要','之','须','不','宜')):return
    if org.endswith('会议') and tail.startswith(('议程','审议','讨论')):return
    if any(t.count(a)!=t.count(b) for t in (org,lead,tail) for a,b in [('（','）'),('《','》'),('(',')')]):return
    if verb in TYPES['责令改正主体'] and tail:return
    return VERBS[verb],lead,org,law,verb,tail

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '由' not in x or not x.endswith('。') or len(x)>1050:return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        m=RULE.match(part)
        if not m or UNSURE.search(part) or x.count(m[0])!=1:continue
        data=parse(m[0])
        if data:
            label,lead,org,law,verb,tail=data
            return [label,m[0],list(map(len,[lead,org,law,verb,tail]))]

INTRO = '''import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

'''
MODES={'决定审批主体':'decide','组织实施主体':'organize','制定编制主体':'prepare',
       '公告发布主体':'publish','办理管理主体':'administer','责令改正主体':'orderCorrection'}


def render_clause(tag,kind,quote):
    label,lead,org,law,verb,tail=parse(quote)
    mode=MODES[label]
    separate=verb.startswith('另行')
    act=verb[2:]+tail if separate else verb+tail
    marks=', '.join('.met' if role==mode else '.missing' for role in MODES.values())
    extra='.pending' if law else '.met'
    last='.missing' if separate else '.met'
    return f'''def check_{tag} : Rule := ⟨"{lead}", "{org}", .{mode}, "{act}", {str(bool(law)).lower()}, {str(separate).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .missing ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [{marks}, .missing, .missing, {extra}, {last}, .outside, .pending, .pending] := by rfl'''

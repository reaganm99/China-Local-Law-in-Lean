"""主管机构的分工范围和地域范围分开判断。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from occasion_rules import RISK
from assigned_offices import ROLES,options

DIVISION={'在各自职责范围内':'division','在其职责范围内':'division','在职责范围内':'division','按照职责分工':'division','根据职责分工':'division','按照各自职责':'division','按照各自职责分工':'division','按照各自的职责':'division','在各自的职责范围内':'division','共同':'joint','分别':'division','具体':'specific','统一':'unified','牵头':'lead','主要':'primary','':'ordinary'}
AREAS={'本行政区域内','本行政区域','所辖区域内','辖区内','本辖区内','本市行政区域内','本省行政区域内','本区行政区域内','本地区','本辖区','本市','本省','本县','本州','本自治区','本区','全市','全省','全区','全州','全县',''}
KINDS={'属地管辖及办理职责核对','机构职责及分工核对'}
PAT=re.compile('([^。；：，]{0,56}?)'+options(ROLES)+'(，?)'+options(DIVISION)+'(，?)负责'+options(AREAS)+'([^。；：，]{3,96})[，。；]')
EXCLUDE=re.compile('委托|交由|由|所称|必须|应当|可以|本条例|本条|不得|有权|按照|不负责|指导下|应由|前款|下列|之一|除外|拟定的|违反|严禁|负责|招标人|除非|下述|其他法律|简称|办法所指|禁止|不适用|根据|如有|行政处罚|责任追究|另行|有下列|具体是|安全保卫|监测|监督执法|有关规定|确保|组织实施的|《|》')
def parse(q):
    mat=PAT.fullmatch(q)
    if not mat or STOP.search(q) or RISK.search(q):return
    prefix,office,c1,division,c2,area,task=mat.groups()
    if EXCLUDE.search(prefix+task):return
    if '是' in prefix or len(prefix)>50 or re.search('当事人|所指定|之一|要求|报请|接受|协助|以及负责|予以|相应的|根据|不属于|成立|组成|依照|代表建议|直接承担|提供|具体的|原则上|上报|指派|委派|相应|向|申请|承担|选定|确定|授权|依法履行|依托|需经|设置|通过|交给|选举产生|建立|案件中|聘请',prefix):return
    if not prefix or prefix.startswith(('（','(','但','以','为','并','有关法律','其他有关的','协助','除','是','依照','其中','或者','针对','对','设在','各自','经','在','向','需要','学校应','有条件','受','承担','鼓励','支持','作为','应','各级各类','按照','明确','建立','会同','组织','统一')):return
    if re.search('实施的|依照|及其职责|审议|通过|负责|工作由|设立|申请|计划的|提出|报送|受理|行使|授权|指定的|可以|认为|应由|处理的|管理的|下属的|讨论|审查|财政出资|应当|产生|同意|明确|选举|委派|组织实施|执行|对其|规定|落实|应|委托|分级|给予|有关机关|监督指导|工作是|被|及其职责|作为|直接|履行',prefix):return
    if task.startswith(('人','制','的','下列','以下','、','和','或者','应当','和管理','实施的','并','可以','在各自','及','其职责','以及','领导下','责任','单位','部门','机构','本级','本部门','本系统','具体职责','提供的','工作，','工作和')):return
    if task.endswith(('的','规定','等方面','中','下','之内','后','在','期间','方式','时','前','按照','有关','对于','如下','按照规定','原则','要求','等','之一','责任','期限内','级别','准备','职权范围内','程序','并','职责范围内','批准','基础上','日内')):return
    if not area and not division:return
    if area and re.match('^(?:级|域|区|县|行政|政府|范围内|境内|外|人大|人民|主管部门|、|及|和|，|所属|其他|级以上|城乡建设部门|委员会|工作部门|有关|人民代表大会)',task):return
    if not division and c1 and c2:return
    if not re.search('工作|管理|协调|监督|检查|实施|服务|组织|指导|编制|建设|维护|保护|执行|制定|运行|推进|统筹|审查|办理|受理|考核|培训|调查|落实|规划|处理|审计|登记|发布|调解|审核|评估|宣传|安排|审批|落实|保障|征收|提出|利用|分配',task):return
    if not area and re.match('^(?:本行政区域|本市|本省|辖区|所辖)',task):return
    return ('属地管辖及办理职责核对' if area else '机构职责及分工核对'),prefix,office,c1,division,c2,area,task

def select(text):
    if '负责' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PAT.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

'''

def render_clause(tag,kind,quote):
    label,prefix,office,_,division,_,area,task=parse(quote)
    assert label==kind
    region='some "'+area+'"' if area else 'none'
    role=DIVISION[division]
    limits='.mismatch, .pending' if area else '.responsible, .responsible'
    assignment='.mismatch, .pending' if division else '.responsible, .responsible'
    tests=', '.join('.responsible' if not division or k==role else '.mismatch' for k in
                   ('ordinary','division','joint','specific','unified','lead','primary'))
    return f'''def check_{tag} : Rule :=
  ⟨"{prefix+office}", .{role}, {region}, "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .responsible ↔ withinRemit check_{tag} e :=
  responsible_iff check_{tag} e
example : tests check_{tag} =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     {limits}, {assignment}, {tests}] := by rfl'''

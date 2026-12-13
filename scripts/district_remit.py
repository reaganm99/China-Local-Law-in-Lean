"""识别直接明列的职责主体和事项，区分主管、承办、协助和组织角色。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from assigned_offices import STOP,ROLES,options

WORDS={'负责':'responsible','主管':'inCharge','协助':'assist','组织':'organize','承担':'undertake'}
AREAS=['本行政区域内的','本行政区域内','本行政区域的','本辖区内的','本辖区内','本辖区的','本地区的','本地区','本区域内的','本区域内','全市的','全市','全省的','全省','全县的','全县','全州的','全州','全自治区的','全自治区','本省的','本市的','本县的','本州的','本自治区的','辖区内的','辖区内']
PATTERN=re.compile(r'([^，。；：]{0,48}?'+options(ROLES)+r')(，?)(具体|分别|统一|共同|依法|应当|牵头|主要|直接|集中|应当依法|应当协同)?'+options(WORDS)+options(AREAS)+r'?([^。；：，]{2,90})[，。；]')
KINDS={'分工和明示地域核对','分工和事项分别核对'}
IGNORE=re.compile(r'^在|^由|^经|^当|^除|^对|^以|^依|^向|^根据|^按照|^属于|^是否|^通过|^如果|^对于|^受|^申请|^组织|^为|^报|^按|^凡|^从|^遇|^支持|^因|^应|^和|^或|^鼓励|^各.*按照|负责|规定的|认为|决定|实施的|设立的|机关的|委托|是|属下|担任|召开|领导|公布|及其|应当|能够|可以|或者|人员|会议的|派出人员|法律规定|有关工作由|安排|含有|会同|成立的|同意|适用|批准|授权|实施本|出席|对其|提交|下述|调解工作|履行|协助|推荐|按照|督促|组织实施|有关的|职权|依据|实施监督|指导下|监督检查的|召开|认定的|进行|聘任|报请|要求|监督管理的|代行|组织的|选举|推选|会商|书面|管理的|以上的|承担|本条例|应由|实施方案|下设|签署|指定|或者|确认|组织成立|确定|交给|监督的|由其|邀请|及时|制定|设在|代表组成|行政区域内的|审议|分别|下列|委派|不再|委托的|不得|实行|属于|指导下的|建议|有权|工作中|因故|依法|评定|受理|受委托|从事|批准的|提出|必要时')
def parse(q):
    m=PATTERN.fullmatch(q)
    if not m or STOP.search(q):return
    who,role,comma,adv,verb,area,work=m.groups()
    area,adv=area or '',adv or ''
    if verb in ('组织','协助') and work.endswith(('组织','委员会','政府','办事处','单位','机关','部门','人员','小组','代表大会','组织者','实施的','委员','代表团','代表','会议的','其他机构')):return
    if len(who)>29 or re.search('由|设立|设置|成立|成立的|以下简称|委托|权力|代表组成|组织召开|组建|统一领导|为|建立|专设|指定|决定|派驻|办理|先行|设有|产生|自行|委派|同意|协调有关|聘请|参加|组织有关|采取|管理机构的|部门的|联系|任命|推选|分级|及其|批准|常设|从事|指定|承办|承认|制定|监督管理工作|实行|报告|协调各|承担|提出|召集|行使|法规|人民政府和|部门和|委员会和|办事处和|单位和|政府或者|机构和',who):return
    if re.search('力量$|代表$|等单位$|职能部门$|相关部门$|有关部门$|主管部门$|行政部门$|等部门$|等组织$|等工作机构$|人员$|等机构$|参加人$|其他单位$|有关专家$|有关方面$|工作小组$|意见后$|有关企业$|专家组$|专家$|工作人员$|有关人员$|的部门$|等方面$|届满$|完成后$|主管机关$|技术机构$|有关单位$|提出后$|其他人员$|的领导$|分管领导$|中的问题$|审议前$|工作时$|行政机关$|主持人$|组成人员$|有关组织$|工作机构$|代表团$|有关机构$|参会人员$|相关单位$',work) and verb in ('组织','协助'):return
    if re.search('应当|由其|同时负责|会议期间|听取和审议.*后$|主管的|依法组织的|应由|不承担',work):return
    if len(who)<3 or IGNORE.search(who) or '、' in who or '或' in who:return
    if any(t.count(x)!=t.count(y) for t in (who,work) for x,y in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if re.search(r'下列|以下|应当|可以|必须|不得|禁止|方可|主管人员|负责的|人员应|其他情形|有关规定的|另行规定|之一|的机关|由其|各类案件|根据需要|不履行|有关部门按照',work):return
    if work.startswith(('人','制由','者','的','机关','单位','部门','机构','领导','形式','方式','和','与','以及','或','、','及','人员','在下列','者应','可以','时','以后','权限','相关人员','分别由','职责','关系','体系','架构','设立的','提供的','所在的','行为','不','为','由')):return
    if verb=='主管' and work.startswith(('会计','负责人','行业的','机关','业务部门','单位','行政部门','领导','工作的','工作由','部门','机构','人员','业务的','教育工作部门','业务工作部门')):return
    if verb=='负责' and work.startswith(('人','制','同志','的','组织的','组织召开会议的','组织制定的')):return
    if verb=='组织' and work.startswith(('以及','和','或','及其','工作机构','工作部门','机构','负责人','人员','成员','的','领导','者','体系','形式')):return
    if work.endswith(('的','时','后','前','之日起','以内','内','作为','过程中','情况下','除外','和','及','或者','以及','为','有关规定','实施前','提交','由','之前','之后','情形','以上','召开前','时限','以下','如下','为主')):return
    if '负责' in work or re.search(r'\d+%|会同.{1,15}$',work):return
    if work in ('管理','实施','执行','维持','工作','领导','相关工作','此项工作','有关工作','组织','审查','办理','审批','监督','实施工作','登记','协调','指导','监督管理','制定','验收','落实','组织实施'):return
    if verb=='承担' and re.search('责任|费用|损失|赔偿|补偿|支出|成本|债务|经费',work):return
    if '政府' in who and who.endswith(('会议','工作会议')):return
    return ('分工和明示地域核对' if area else '分工和事项分别核对'),who,comma,adv,verb,area,work

def select(text):
    if not any(w in text for w in WORDS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1000 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PATTERN.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

'''

def render_clause(tag,kind,quote):
    label,who,comma,adv,verb,area,work=parse(quote)
    assert label==kind
    region='(some "'+area+'")' if area else 'none'
    loc='.outsideArea, .pending' if area else '.matched, .matched'
    probes=', '.join('.matched' if v==verb else '.otherRole' for v in ('负责','主管','协助','组织','承担'))
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{adv}", .{WORDS[verb]}, {region}, "{work}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     {loc}, .pending, {probes}] := by rfl'''

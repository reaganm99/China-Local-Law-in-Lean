"""地方条文指定的办理依据，只核对本地转引关系。"""
import re
from conditional_routes import safe,clean,EXCEPTION
LABEL={'direct':'转引依据与办理记录','reference':'参照依据与可比性记录','gap':'补充转引与本地空缺记录'}
KINDS=set(LABEL.values())
LINK=re.compile('依照|按照|参照|根据|依据|遵照')
SUFFIX=re.compile('(.+?(?:规定|标准|条例|办法|政策|规则|制度|程序|要求|法律|条|法规|规章|规范|约定|决定|章程|细则|意见|约定|办法|期限|比例|范围|条件|内容|》|规定的程序|规定的权限和程序))，?((?:予以|进行|组织|严格|依法|分别|具体|统一|确定|及时|另行|由|向|对|将|给予|办理|作出|履行|制定|处理|执行|实行|实施|管理|开展|报|提供|收|负|公布|缴|享受|适用|承担|计算|支付|参加|申请|赔偿|补偿|予|建|审|公开|落实|遵守|规划|完成|核|安排|编制|征|处|追究|取|依|纳入|行使|不予|退|减|签订|附|补|加|提|设置|保护|登记|送|使用|通过|报告|调查|作|检查|评估|转|赔付|制作|保障|担任|供应|交|认定|调整|召开|做好|报送|完善|发放|救助|分配|赔|享|选|公示|保|接受|提交|申|按|发|审查|建立|备案|撤销|解决|考核|选举|批准|设立|发布|放|协助|促|收取|审核|整改|维护|负责|补办|缴纳|协商|移交|报请|表决|提出|缴付|记录|上报|列入|编报|建设|配备|给|清退)[^。]*)。')
BAD=re.compile('另有规定|未按|不按|不得|禁止|不依|擅自|未依|没有按照|不再|可以不|另有约定|不用|无须|无需|不适用|未根据|免于|未履行|另作|不受|不参|是否|严禁|所称|但|[：；;:]|下列|指的是|以下简称|以下简称|或者依|或者按|或者参|或按|或依|或者根据|不予按照')
def parse(q):
    if not safe(q) or BAD.search(q) or EXCEPTION.search(q):return
    hits=list(LINK.finditer(q))
    if len(hits)!=1:return
    link=hits[0]
    who=q[:link.start()]
    if not 2<=len(who)<=145 or who.endswith(('不','未','无','没','并未','没有','未经','而未','或者','或','并不','依法不')):return
    m=SUFFIX.fullmatch(q[link.end():])
    if not m:return
    basis,act=m.groups()
    if len(basis)>86 or '，' in basis or len(act)<2 or len(act)>124 or len(basis)<3:return
    if any(w.count(a)!=w.count(b) for w in (basis,who,act) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if re.search('可以|应当|必须|的，|，经|，由|，在|，如果|，如|，若|制定本|制定《|的规定|的要求|的标准|的程序|的办法',act) or act.endswith(('的','等','后','前','时','时限','之日')):return
    if re.search('是指|应用|所作|未作出|不符合|未能|是否|已经|尚未|依照|可以|应当|必须|履行|处理|办理|执行|进行|或者|依次|制定本',basis):return
    if re.search('^.{1,2}的|^建议、|^对县|^执行情况|^报送的|^.*规定执行|^对[^，]{1,12}的规定|^执行的|^进行的|^确定的|^.{1,4}的[规条]',act):return
    if re.search('依法对|建议、|必须|进行|以外|未按|不按|监督管理工作|应当|依照|的职权|的职责|的范围|决定是否|的权限对|未作|不得|及其对|按照|行政机关对|分工|负责|所称|^职责|^程序|^其他|执行|监督检查|法律责任',basis):return
    missing=bool(re.search('未(作出|作)?规定|没有(作出|作)?规定|无规定',who))
    if missing and link[0]=='参照':return
    mode='gap' if missing else 'reference' if link[0]=='参照' else 'direct'
    return LABEL[mode],mode,who,link[0],basis,act
def select(text):
    if not LINK.search(text):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
CITE_LABEL={'direct':'明确转引的办理依据及事项','reference':'参照办理的可比性及事项','gap':'补充适用的前提与办理依据'}
CITE_KINDS=set(CITE_LABEL.values())
KINDS.update(CITE_KINDS)
CITE_RE=re.compile(r'(按照|依据|依照|遵照|参照|根据|按)([^，,；;。]{1,113}?(?:规定|约定|条例|规章|法律|程序|办法|制度|标准|要求|规划|协议|方案|规则|决议|政策|批复|通知|决定|原则|职责分工|分工|权限|章程|规范|部署|计划|细则|比例|范围|内容|目录|清单|意见|合同|法规|期限|法律法规|组织法|选举法|代表法|条例实施办法|自治条例|实施细则|协定|提名|提请|建议|》|第[一二三四五六七八九十百千零〇0-9]+条(?:第[一二三四五六七八九十百千零〇0-9]+款)?))(，?)(.+)[。；;]')
CITE_ACTION=re.compile('^(?:分别|组织|严格|依法|依规|及时|定期|统一|直接|认真|另行|给予|作出|予以|实施|依法|办理|处理|确定|移交|提出|报请|登记|放宽|制定|行使|执行|落实|开展|建立|设立|推行|采用|加强|审查|实施|享受|进行|处罚|批准|实行|收取|收缴|提交|支付|征收|公布|公示|报送|补偿|奖励|赔偿|发放|补助|拨付|考核|审议|安排|查处|支付|录用|审计|编制|编报|减免|追究|提请|任免|任命|选举|表决|决定|计算|核算|履行|承担|缴纳|申请|接受|完善|遵守|予以|提供|纳入|做好|适用|完成|享有|检查|核定|给予|出具|分配|交纳|推选|审核|征求|撤销|撤职|撤换|免除|免去|委托|聘任|退还|责令|警告|取得|确认|收回|划定|调整|组织实施|修订|修正|批准|审定|报批|减征|发给|备案|报备|管理|使用|办理|供应|撤回|清算|判定|签订|处置|参保|负担|征用|计算|订立|开展|解决|保障|调查|设置|保障|认定|监督|审理|资助|安排|清退|明确|落实|审批|罚款|处分|选派|授予|制定|如实|保护|处以|处理|免费|申报|转交|支付|优先|参照|参加|实行|核准|评定|决议|改变|领导|独立|选出|组织|接收|公开|指定|完善|审定|受理|派出|设定|交付|使用|处罚|加收|核发|负责|履行|采取|工作|表彰|决定|救济|处罚|适当|报送|办理)')
def cite_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('另有|免予|但|不参照|不依|不按|未按|不依据|不得|未依|未参|不再|未能|不予|不受|应否|不遵守|不遵照|是否|不执行|擅自|所称|指的是|未遵守|没有按照|未经|尚未|有权要求|所指|认定为|以免|无需|不适用|应当.*的，.*给予|禁止|例外|除.*外|除外|方可|才可|必须经|或者按|或者依|或者参照|或按照|未履行|未按照|，若|，如|拒不|责令限期.*逾期|行政强制措施|可以不',q):return
    for m in CITE_RE.finditer(q):
        prefix=q[:m.start()]
        link,basis,sep,act=m.groups()
        if not balanced(prefix) or not balanced(basis) or not balanced(act) or not 3<=len(basis)<=114:continue
        if re.search('^([及为是与可，、或不]|以及|或者|的|负责|参照|按照|依照|依据|不同|并列|违反|有权|对|所作|实施了|相关规定的)|未|不符合|制定本|批准设立|情形之一|所列条件|批准的计划.*执行|领取|承担|是否|应当|不得|必须|可以|另行|申请人|办理|履行|关于.*的规定.*实施|执行情况|审查|符合|负责|进行|组织.*监督|给予|报送|受理|要求.*标准|处罚.*的规定|确定为|应予|行使|规定办理|提名的|决定的|处理的|有权|建议的|执行.*规定|处理.*规定|实施.*处罚|工作需要|记载|提交.*要求|职权.*规定的|办理.*规定|确认.*规定|具体.*执行',basis):continue
        if '适用本' in act or '，' in act and not act.split('，')[1].startswith(('并','加强','发挥','履行','建立','组织','实施','开展','领导','推动','维护','保障','协调','完善','落实','接受','支持','保持','保护','采取','确定','及时','提供')):continue
        if re.search('^(?:确定的|实施的|执行的|负责的|指定的|办理的|给予的|采用的|制定的|享受的|核准的|组织的|进行的|批准的|参照|任命的|处理的|规定的|使用的)|适用本|接受.*的监督.*应|负责.*的部门|依法.*免予|由.*负责|视为',act):continue
        if not CITE_ACTION.match(act) or not 2<=len(act)<=155:continue
        if re.search(r'^(?:[或、，的与]|根据|提名的|提出的|决定的|申请人|规定|为准)|(?:[，、与及或的前后时按和]|之前|以后|之后|期限内|之日起|情形|范围|条件下|以上|以下|不予|情形之一|之一|之内|规定的|机关|部门|主体|人员|单位|方法|时间内|标准的|职权范围内|要求下|期间|以下|事项的|方式|期间内|有关规定)$|是否|，(?:且|由|另|应|不|本|对|可以|经|其|如|若|有|并处|未|依法追究|其他|具体|县|市|省|设区|在|后|当事人|依照|依本|前款|除|否则|需要|报|属于|按照|决定|同时|当|并由|必要时|情节)|按照|不得|未按照|禁止|应当|是否|必须|可以|有权|所需|的，|时，|后，|前，|属于|另行规定|规定执行的|执行情况|履行.*责任的|负责.*部门|结合.*制定本|制定本|由.*确定|，从|依据.*处理|参照.*执行|作为|对.*进行.*的|未履行',act):continue
        if not prefix or prefix.endswith(('不','未','或','或者','以','前','已','即','无须','依','是否','根据','拟','应予','认为','或者由','只能由','在','违反','其','的','须经','为','未能','除','另有','可以不','并未','接受','通过','适用','支持')):continue
        matter=prefix.rstrip('，')
        if not 2<=len(matter)<=173 or not balanced(matter):continue
        if re.search(r'^(?:除|如果|如|若|其他由|并|或者|可以$|根据.*申请|在.*后方可|有关规定$|违反.*未)|^应当$|^必须$|由.*认定.*的|所称|定义|是指|按照|根据|参照|依照|是否|等于|不符合|违反.*规定的.*未|批准设立的|制定.*需要|取得.*证明的',matter):continue
        gap=re.search('未(作出|作)?规定|没有(作出|作)?规定|无规定',matter)
        if gap and link=='参照':continue
        mode='gap' if gap else 'reference' if link=='参照' else 'direct'
        return CITE_LABEL[mode],mode,prefix,link,basis,act
def cite_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not re.search('按|依据|根据|参照|依照|遵照',q):continue
        z=cite_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

BASIS_DUTY={'依从':'明示依据与义务适用事项','符合':'明确适用的标准或规范','遵守':'明示的遵守事项与依据'}
BASIS_KINDS=set(BASIS_DUTY.values())
KINDS.update(BASIS_KINDS)
BASIS_INTRO='''import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

'''
BASIS_OP=re.compile(r'^(?P<head>[^：；;]{2,117}?)(?P<modal>应当|必须)(?P<require>严格|依法|同时|分别)?(?P<verb>按照|依照|遵照|遵守|执行|符合|根据)(?P<body>.+)$')
BASIS_TERM=re.compile(r'([^；，,。：;]{0,82}?(?:本办法|本条例|本规定|本规则|本章|本法|本实施办法|《[^》]{2,55}》|(?:法律、)?(?:行政)?法规|法律法规|技术规范|行业规范|国家规范|有关规范|管理规范|规章|标准|各自(?:的)?职责|职责分工|有关要求|法定程序|有关程序|程序规定|规定))(?:的(?:相关|有关)?(?:规定|程序|要求|期限|时限|标准|条件|权限|职责|范围|程序和期限|权限和程序|规定和标准))?')
def basis_safe(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    from scoped_acts import balanced
    if not balanced(q) or any(p.search(q) for p in (SKIP,FILTER,EXTRA)):return False
    return not re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|反恐|武装|排爆|反间谍|安防技术|核事故|爆炸|武器|战斗|侦察|秘密|警报|防空|武警|实战|枪|应急操作|防护装备|生化|作战|战时|生物技术|射击|病原|遗传|生物安全|微生物|动物病|病毒|防疫|传染病|检疫|毒品|病虫害|疫情|致病|临床用|繁育|剂量|菌|基因|疫病|免疫|消毒|疫苗|病毒|人体|病媒|危险化学|药物|取样|毒剂|使用方法|用药|试剂|配制|制备|种质|病害|样本|标本|检测方法|污染物处理|入侵|网络攻防|生物制剂|病死|组织培养|监控设备|侦查|技术防范|攻击|泄露|放射性|防盗|安全检查技术|核材料|隔离治疗|操作规程|采供血|献血者|采集血|血液|输血|试验室|涉密|试验操作|病理|安全防范设施|抢救措施|技防|特种设备作业|药品使用|危险品运输|控制技术|武术|雷管|警械|军事',q)
def basis_parse(q):
    m=BASIS_OP.fullmatch(q)
    if not m or not basis_safe(q):return
    who=m['head'];rule=m['modal']+(m['require'] or '')+m['verb'];body=m['body']
    if re.search('不应|无需|另有|规定应当|依法应当|应当.*应当|必须.*必须|未依法|免于|责任的|除外|除.*外|，但|无须|所称|是指|是否|不予|不再|下列|之一|属于|违反|未按|原则上|一般|规定的其他|不得|不必|或者可以|拒绝|不履行|，应当.*的，|构成犯罪|不适用|不符合|处罚|责令|情形之一|视为|关于.*的规定|尚未|前款所指|不能|没有|另行规定|以下条件|明知|应当承担的|应当具备的|明令|擅自|违法|前款规定的|申请.*不予|本应|前款.*的除外',q):return
    if re.search('^(?:为使|为了|凡是|设立.*制度的|其他|法律规定|监督|加强|具体|本条例所称|未|有下列|任何.*违反)|(?:不|有|和|或|未|与|需要|要求|按照|达到|在|建议|可|等其他|应|法律规定|内容|依据|无|属|属于|规定|其他|以及|明确|提出|受|除|非|对|所有|承担|、|向|及|否|给予|认为|包括|依法|不予|前述|确定|将|是否|使|是|其他依法|负责实施)$',who):return
    if re.search('^(?:下列|的|或|采用|本条规定的其他|有关法律.*的除外)|[、及和与或]$|未按|的情形|之一的|^规定$|^有关$|^要求$|^[，、]|[《]$|^(?:省|本省|国家|自治区)要求$|以上的|依法.*的，|不符合|如下|[：；]|应当|必须',body):return
    v=BASIS_TERM.match(body)
    if not v:return
    ref=v[0]
    if len(ref)<3 or not basis_safe(ref) or not basis_safe(who):return
    if not re.search('《|相关|国家|省|国务院|本市|本区|本条例|本办法|本规定|本实施办法|有关|法律|法规|规章|行政|技术|法定|各自|职责分工|管理|行业|本章|本规则|标准|地方|自治区|本地区|市级|法》|人民政府|本级|设区|本县',ref):return
    if re.search('^.*?(?:执行|报请|应当|有权|主管部门的职责|提供|遵守|严格按照|采取|按照|经批准|依照|遵循|根据|履行|建立|履行.*义务|提出|符合|等其他)|[、和与及或的]$|^(?:符合|应|制定|适用|可以)|的其他|未履行|以上人民政府.*工作职责',ref):return
    which='遵守' if m['verb']=='遵守' else '符合' if m['verb']=='符合' else '依从'
    return BASIS_DUTY[which],'direct',who,rule,ref,rule
def basis_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for s in re.split('[。；;]',x):
        m=BASIS_OP.fullmatch(s)
        if not m:continue
        b=BASIS_TERM.match(m['body'])
        if not b:continue
        tail=m['body'][b.end():]
        if re.match('^(?:第|配套|中规定|、|或|以及|和|与|及|另|所指|的(?:除外|其他|有关规定|要求的|规定的|有关条件)|其他|，但|，除|，否则|，尚|，或者|，有下列|，未按|，如|，经批准|，有权|，可不|，依法免)',tail) or re.search('的除外|另有规定|另行规定|例外|，但|未遵守|违反规定|[^，]的，.*处罚|之一的|的情形|申请的材料|条件之一|规定的其他|下列情形|应当.*的行为|规定的其他|的其他要求',s):continue
        q=m[0][:m.start('body')]+b[0]
        if x.count(q)!=1:continue
        z=basis_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

SOURCE_LABELS={'combined':'地方条文所列复数依据的逐项核对','explicit':'明示义务与依据的逐项核对'}
SOURCE_KINDS=set(SOURCE_LABELS.values())
KINDS.update(SOURCE_KINDS)
SOURCE_INTRO='''import Std

/- 只翻译本条的依据核对环节。对每个列明层级或类别，先依原文核实适用版本、同一事项、行为与前提。
   true 表示该项记录已核对并且符合，false 表示核对后发现不符，none 表示待查。
   只有各项都有肯定记录才完成本分支。记录不足、单项不符或其他分支均不能据此得出法律责任。
   部分节选止于依据，所涉具体行为、适用条件和例外须依归档原文另核。 -/
namespace LocalLaw.Supplement

'''
SOURCE_FORM=re.compile(r'(应当严格|应当依法|应当|必须|均应|应|须|严格|)(按照|依照|符合|遵守|执行|根据|依据|按)((?:国家|法律|本省|本市|国务院|省|自治区|市)(?:(?:、|和|及|与)(?:行政法规|地方性法规|法规|规章|省|本省|本市|市|自治区|本自治区))*)(的?(?:有关|相关)?(?:规定|要求|标准|程序))')
def source_parse(q):
    r=SOURCE_FORM.fullmatch(q)
    if not r or not basis_safe(q):return
    levels=re.split('[、和及与]',r[3])
    if len(levels)>3 or len(set(levels))!=len(levels):return
    explicit=r[1] in ('应当严格','应当依法','应当','必须','均应','应','须')
    if len(levels)==1 and not explicit:return
    if r[2] in ('根据','依据') and not explicit:return
    if r[2]=='按' and not explicit:return
    return SOURCE_LABELS['explicit' if explicit else 'combined'],levels,r[1]+r[2],r[4]
def source_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',x):
        for m in SOURCE_FORM.finditer(seg):
            q=m[0]
            if x.count(q)!=1:continue
            front,tail=seg[:m.start()],seg[m.end():]
            if re.search('不得|禁止|是否|免于|违反|不按照|未按照|未依照|不符合|拒不|不再|没有|无需|除非|免予|不予|可以不|不应|未能|无须|尚未|取消|严禁|无法|禁止|未依|不按|不依|(?:不|未|须经|无|非|或|除|有无|须报|以外|能否|不再|或者|委托|及其|及|已|，但|规定应|不是|是指|尚|均未|难以|未经|不必|可不|不能|没有|责令|应否|应具备的|鼓励|建议|因|但|不需|其他)$',front):continue
            if re.match('^(?:第|的(?:条件|资格|其他|情形|要求|范围|行为|有关|例外|内容|相关|规定|事项|，)|除外|之一|，但|，不得|，不再|，除|，否则|，未|，还应|，或者|，并不|或者|、|和|与|以外|另有|中|及|有权|的除外|的以外|的其他)',tail):continue
            if re.search('另有规定|除外|，但|不符合|未按照|不得|视为|是否|之一|下列|^的.*[，、].*的|未依法|有.*情形的，|违反.*规定|未依照',tail):continue
            z=source_parse(q)
            if z:return [z[0],q,[len(z[1]),len(z[2]),len(z[3])]]
def source_render(tag,kind,quote):
    label,groups,op,ref=source_parse(quote)
    assert kind==label
    xs='['+', '.join('"'+g+'"' for g in groups)+']'
    return f'''def bases_{tag} : List String := {xs}
def ready_{tag} (sameMatter applicable exceptionFound : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  sameMatter && applicable && !exceptionFound &&
    (bases_{tag}.all fun level => evidence level "{ref}" "{op}" == some true)
theorem rule_{tag} (s a e : Bool) (r : String → String → String → Option Bool) :
    ready_{tag} s a e r = true ↔ s = true ∧ a = true ∧ e = false ∧
      ∀ level ∈ bases_{tag}, r level "{ref}" "{op}" = some true := by
  simp [ready_{tag}, List.all_eq_true, and_assoc]
example : ready_{tag} true true false (fun _ _ _ => some true) = true := by decide
example : ready_{tag} true true false (fun l _ _ => if l == "{groups[-1]}" then none else some true) = false := by decide
example : ready_{tag} true true false (fun l _ _ => some (l != "{groups[0]}")) = false := by decide
example : ready_{tag} true true true (fun _ _ _ => some true) = false := by decide
example : ready_{tag} false true false (fun _ _ _ => some true) = false := by decide'''

EXTERNAL_FORMS={
 '法律、行政法规、地方性法规':['法律','行政法规','地方性法规'],
 '法律、行政法规和地方性法规':['法律','行政法规','地方性法规'],
 '法律、行政法规、规章':['法律','行政法规','规章'],
 '法律、行政法规和规章':['法律','行政法规','规章'],
 '法律、法规、规章':['法律','法规','规章'],'法律、法规和规章':['法律','法规','规章'],
 '法律法规规章':['法律','法规','规章'],'法律法规和规章':['法律','法规','规章'],
 '法律、行政法规':['法律','行政法规'],'法律和行政法规':['法律','行政法规'],
 '法律和法规':['法律','法规'],'法律、法规':['法律','法规'],'法律法规':['法律','法规'],
 '法规、规章':['法规','规章']}
EXTERNAL_HEAD='('+'|'.join(sorted(EXTERNAL_FORMS,key=len,reverse=True))+')'
EXTERNAL_ITEM=re.compile(EXTERNAL_HEAD+r'(规定|禁止)的其他([一-龥]{1,18})')
EXTERNAL_CONDITION=re.compile(EXTERNAL_HEAD+r'(?:对[一-龥]{1,20})?另有规定')
EXTERNAL_ACTION=re.compile(r'(依照|按照|遵守|符合|适用|执行|依据|依照有关|按照有关|依照相关|按照相关|根据有关|按照国家有关|按有关|依照国家有关|按相关|依照国家|按照国家|根据相关|遵守有关|符合有关|执行有关)'+EXTERNAL_HEAD+r'(的?(?:有关|相关)?规定)?(执行|处理|办理|处罚|予以处罚|追究|实施|进行处理|给予处罚|予以处理|追究法律责任|承担|办理手续|予以惩处|处理的)?')
EXTERNAL_KINDS={'兜底项列明的依据及事项类型','另有规定分支的适用入口','地方分句所引依据的类别与衔接方式'}
KINDS.update(EXTERNAL_KINDS)
EXTERNAL_INTRO='''import Std

/- 只核对地方条款引用外部规范的一个环节。每次输入一项候选依据，类别按原文口径识别，同一事项及适用版本须事先核对。
   兜底项另核其余列举范围，另有规定须有同一事项的特别规定。依据记录符合只表示可以进入本条的相应核对环节。
   不推断一项依据足以代替全部适用依据，不判断优先顺序、后续行为、实际处罚或引用规范本身的效力。 -/
namespace LocalLaw.Supplement

'''
def external_parts(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA)):return
    m=EXTERNAL_ITEM.fullmatch(q)
    if m:
        if re.search('军事|武装|生物|危险|安全防|监控|技术|袭击|恐怖|检验|保护区|具体|另有|禁止的|事项的|及其|以及|可以|应当|不得|违法的|或者|以外|^的|的规定|废物|毒|化学|危险|以|涉及|规定的|按照',m[3]):return
        return ('兜底项列明的依据及事项类型',m[1],m[2]+'的其他'+m[3])
    m=EXTERNAL_CONDITION.fullmatch(q)
    if m and q==m[1]+'另有规定':return ('另有规定分支的适用入口',m[1],'同一事项另有规定')
    m=EXTERNAL_ACTION.fullmatch(q)
    if m and m[4]!='处理的':return ('地方分句所引依据的类别与衔接方式',m[2],m[1]+(m[3] or '')+(m[4] or ''))
def external_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',body):
        for rx in (EXTERNAL_ITEM,EXTERNAL_CONDITION,EXTERNAL_ACTION):
            for m in rx.finditer(seg):
                q=m[0]
                lead,tail=seg[:m.start()],seg[m.end():]
                if body.count(q)!=1:continue
                if re.search('是否|不得|违反|不再|不应|不予|无须|违反|不符合|未按|未依|不得|不能|可不|不受|免于|无需|不按照|未执行|未遵守|不遵守|不适用|未履行|不依照|不执行|不应当|相关法律|不予以|没有|[未非无不]$',lead):continue
                if rx is EXTERNAL_ITEM and (tail and not tail.startswith(('，',',',']','。'))):continue
                if rx is EXTERNAL_ACTION and tail and not tail.startswith(('，',',',']','。')):continue
                if rx is EXTERNAL_CONDITION and not tail.startswith(('的','外','，','除外')):continue
                if re.search('(?:或者|及|和|、|依据|适用|违反|有关的|相关的|法律|其他|另有|没有)$',lead) and rx is not EXTERNAL_ACTION:continue
                info=external_parts(q)
                if info:
                    kind,src,role=info
                    return [kind,q,[len(EXTERNAL_FORMS[src]),len(src),len(role)]]
def external_render(tag,kind,quote):
    label,src,role=external_parts(quote)
    assert label==kind
    levels=EXTERNAL_FORMS[src]
    xs='['+', '.join('"'+t+'"' for t in levels)+']'
    check={'兜底项列明的依据及事项类型':'outsideEnumeration','另有规定分支的适用入口':'specialRuleFound','地方分句所引依据的类别与衔接方式':'referenceApplies'}[label]
    return f'''def sourceTypes_{tag} : List String := {xs}
def sourceMatch_{tag} (sameMatter versionChecked {check} : Bool)
    (category relation : String) : Bool :=
  decide (sameMatter = true ∧ versionChecked = true ∧ {check} = true ∧
    category ∈ sourceTypes_{tag} ∧ relation = "{role}")
theorem rule_{tag} (m v p : Bool) (c r : String) :
    sourceMatch_{tag} m v p c r = true ↔
    m = true ∧ v = true ∧ p = true ∧ c ∈ sourceTypes_{tag} ∧ r = "{role}" := by
  simp [sourceMatch_{tag}]
example : sourceMatch_{tag} true true true "{levels[0]}" "{role}" = true := by decide
example : sourceMatch_{tag} true true true "{levels[-1]}" "{role}" = true := by decide
example : sourceMatch_{tag} true true true "内部工作报告" "{role}" = false := by decide
example : sourceMatch_{tag} true true false "{levels[0]}" "{role}" = false := by decide
example : sourceMatch_{tag} true false true "{levels[-1]}" "{role}" = false := by decide
example : sourceMatch_{tag} true true true "{levels[0]}" "其他衔接事项" = false := by decide'''

LEVEL_TESTS={
    '国家':'国家','国家有关':'国家','国家相关':'国家','国家的':'国家','国家的有关':'国家',
    '国务院':'国务院','国务院有关':'国务院','国务院的有关':'国务院','国务院的':'国务院',
    '本市':'本市','本市有关':'本市','本省':'本省','本省有关':'本省','本自治区':'本自治区','自治区有关':'自治区',
    '省':'省','省有关':'省','市':'市','市有关':'市','省人民政府':'省人民政府','市人民政府':'市人民政府',
    '自治区人民政府':'自治区人民政府','本级人民政府':'本级人民政府','行业':'行业','地方':'地方'}
BASIS_PHRASE=r'(?:(?:行政|技术|质量|安全|服务|建设|技术质量|法定|管理|强制性|相关技术|有关技术|有关安全|有关质量|有关管理)?(?:规定|标准|规范|规程|程序|要求))'
LEVEL_MARK=re.compile(r'(不符合|未符合|符合|执行|遵守|依照|按照|参照|根据|依据|不按照|未按照|违反|按)('+ '|'.join(map(re.escape, sorted(LEVEL_TESTS,key=len,reverse=True)))+r')('+BASIS_PHRASE+r')')
LEVEL_AFTER=re.compile(r'(?:、|和|及|或者|或)(行业|地方|国家|行业有关|本省|省|本市|市|自治区)('+BASIS_PHRASE+r')')
LEVEL_CHECK_KINDS={'本地事项的依据条件与匹配结果','明示不符合或违反情形的依据核验','两类标准或规定的适用分支'}
KINDS.update(LEVEL_CHECK_KINDS)
LEVEL_CHECK_INTRO='''import Std

/- 核对地方条文所引的依据层级和校验关系。一个条号仅摘其中一个分句，具体主体、对象、限定条件及适用版本均按原文核实。
   regulation 以层级、依据类别和核对动作查询。some true 表示已核实符合，some false 表示已核实不符，none 表示待核。
   原文明列两项时区分并用和备选。明示违反或未按规定的情形必须已有不符结论，不能仅以记录缺失推断。
   本分支既不推定所援引文件内容，也不判断罚则、例外或其他法律效果。 -/
namespace LocalLaw.Supplement

'''
def level_check_parts(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    if any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):return
    x=LEVEL_MARK.match(q)
    if not x:return
    op,area,what=x.groups()
    if area in ('市','省','本市','本省','本自治区') and what=='规定' and op=='按':return
    if area in ('行业','地方') and not what.endswith(('规范','标准')):return
    neg=op in ('违反','未按照','不按照','不符合','未符合')
    use={'违反':'遵守','未按照':'按照','不按照':'按照','未符合':'符合','不符合':'符合','按':'按照'}.get(op,op)
    items=[(LEVEL_TESTS[area],what)]
    mode='single'
    if x.end()!=len(q):
        extra=q[x.end():]
        y=LEVEL_AFTER.fullmatch(extra)
        if not y or neg or y[1] not in LEVEL_TESTS or LEVEL_TESTS[y[1]]==items[0][0]:return
        mode='any' if extra.startswith('或') else 'all'
        items.append((LEVEL_TESTS[y[1]],y[2]))
    return ('两类标准或规定的适用分支' if len(items)==2 else '明示不符合或违反情形的依据核验' if neg else '本地事项的依据条件与匹配结果'),items,use,neg,mode
def level_check_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',src):
        for m in LEVEL_MARK.finditer(seg):
            q=m[0]
            left,right=seg[:m.start()],seg[m.end():]
            if re.search('是否|无法|不能|不应|不得不|不再|免于|无须|无需|不必|不予|除非|拒绝|没有|拒不|没有按照|应当而未|未能|以及未|并未|未曾|不得违反|不违反|禁止|不按照|不符合|未按照|依法禁止|不执行|(?:未|不|并非|有无|可以不|难以|不能|可不|无|未必|除|非|并不|将不|是否|并无|尚未|不予|不得|不得以|禁止|不应当|可否|未按|没有|名为|以外)$',left):continue
            if re.search('另有规定|除外|不适用|不受限制|不符合.*?情形',right):continue
            a=LEVEL_AFTER.match(right)
            if a:
                q+=a[0]; right=right[a.end():]
            if re.match('^(?:和|、|或|及|与|外|以外|必须|中|以及|的其他|的其余|的不同|有|另|等|除|[一二三四五六七八九十]+条|之一|的除外|分为|不一致|规定|以.*为|的有关规定|对.*的规定|第|确定的|，但|的条件之一|作出规定)',right):continue
            if src.count(q)!=1:continue
            if m[1] in ('按','根据','依据') and not right:continue
            data=level_check_parts(q)
            if not data:continue
            k,it,v,n,mode=data
            return [k,q,[len(it),len(v),int(n),int(mode=='any')]]
def level_check_render(tag,kind,quote):
    label,items,op,neg,mode=level_check_parts(quote)
    assert label==kind
    expected='false' if neg else 'true'
    other='true' if neg else 'false'
    checks=[f'r "{s}" "{t}" "{op}" = some {expected}' for s,t in items]
    prop=(' ∨ ' if mode=='any' else ' ∧ ').join(checks)
    extra=''
    if len(items)>1:
        expected_one='true' if mode=='any' else 'false'
        extra=f'''\nexample : linked_{tag} true true (fun s _ _ => if s == "{items[0][0]}" then some true else none) = {expected_one} := by decide'''
    return f'''def linked_{tag} (applies sameVersion : Bool)
    (r : String → String → String → Option Bool) : Bool :=
  decide (applies = true ∧ sameVersion = true ∧ ({prop}))
theorem rule_{tag} (a v : Bool) (r : String → String → String → Option Bool) :
    linked_{tag} a v r = true ↔ a = true ∧ v = true ∧ ({prop}) := by
  simp [linked_{tag}]
example : linked_{tag} true true (fun _ _ _ => some {expected}) = true := by decide
example : linked_{tag} true true (fun _ _ _ => some {other}) = false := by decide
example : linked_{tag} true true (fun _ _ _ => none) = false := by decide
example : linked_{tag} false true (fun _ _ _ => some {expected}) = false := by decide{extra}'''

REFERENCE_MORE=['地方性法规','行政法规','自治条例','单行条例','地方政府规章','政府规章','部门规章','规章','法规','国家有关规定','国家规定','国务院规定','国务院有关规定','国家和省有关规定','国家和本省有关规定','国家和本市有关规定','本市有关规定','本省有关规定','本条例','本办法']
REFERENCE_MARK=re.compile(r'法律(?:、|以及|和|或者|或|及)?(?:行政法规|地方性法规|法规)(?:(?:、|以及|和|或者|或|及)(?:'+'|'.join(sorted(REFERENCE_MORE,key=len,reverse=True))+r')){0,5}')
REFERENCE_RELATIONS=['另有规定','另有明确规定','另有特别规定','没有规定','未作规定','未规定','没有明确规定','没有明确禁止','有规定','明确规定','另有要求','授权','明确禁止','禁止','规定','确定','允许','要求','所规定','另有约定','另有规定的除外','有特别规定']
REFERENCE_CONTEXT=['不得违反','不违反','违反','依照','依据','按照','参照','根据','依照有关','依据有关','按照有关','根据有关','遵守','遵守有关','适用','执行','执行有关','符合','符合有关','由','依照相关','按照相关']
REFERENCE_KINDS={'所引规范类别与依据范围','不同规范层级中的特别规定','针对授权或禁止的依据核验','未作规定时的核实范围'}
KINDS.update(REFERENCE_KINDS)
REFERENCE_INTRO='''import Std

/- 地方条文对规范依据的引用。候选依据由规范类别和具体事项的核实结果组成。仅判断一份依据能否落入引文列出的某一类。
   引文要求无规定或无明文禁止时，所有列举类别均须有已核实的否定记录。缺失不是否定。
   肯定分支只核对单项依据或单个违反事实，并不推断已遵守全部依据。是否有效、具体法源位阶、冲突、外部条件以及法律后果另核。
   类别沿用引文的层级用语，传入时须先确认归入的原文类别。此处不收录被引文件的实体条款。 -/
namespace LocalLaw.Supplement

'''
def reference_details(q):
    m=REFERENCE_MARK.search(q)
    if not m:return
    classes=['法律']+[z for z in re.split('、|以及|和(?!本市有关规定|省有关规定|本省有关规定)|或者|或|及',m[0][2:]) if z]
    if any(z not in REFERENCE_MORE for z in classes[1:]) or len(classes)!=len(set(classes)):return
    rel=q[:m.start()] or q[m.end():] or '列举范围'
    neg=rel in ('没有规定','未作规定','未规定','没有明确规定','没有明确禁止')
    test={'没有规定':'规定','未作规定':'规定','未规定':'规定','没有明确规定':'明确规定','没有明确禁止':'明确禁止'}.get(rel,rel)
    kind='未作规定时的核实范围' if neg else '不同规范层级中的特别规定' if '另有' in rel or '特别规定' in rel else '针对授权或禁止的依据核验' if rel in ('授权','明确禁止','禁止') else '所引规范类别与依据范围'
    return kind,classes,test,neg
def reference_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in REFERENCE_MARK.finditer(src):
        l,r=src[:m.start()],src[m.end():]
        if l.rfind('《')>l.rfind('》') or re.match('(?:性|文件|解释|体系|汇编|制度|化|草案|实施情况|宣传|知识|教育|政策|学习|培训|课程|意识|建设|清理|实施效果|工作)',r):continue
        if re.search('学习|培训|宣传|普及|教育|讲解|掌握|熟悉|研究|审核|出版|汇编|清理|实施情况|制定[一-龥]{0,3}$',re.split('[，；。：]',l)[-1]):continue
        rel=next((z for z in sorted(REFERENCE_RELATIONS,key=len,reverse=True) if r.startswith(z) and z!='另有规定的除外'),'')
        op=next((z for z in sorted(REFERENCE_CONTEXT,key=len,reverse=True) if l.endswith(z)),'')
        if op in ('不违反','不得违反','违反') and rel not in ('','规定','所规定'):continue
        if rel in ('规定','所规定') and op:rel=''
        if rel and (rel.startswith(('未','没有')) or '另有' in rel) and re.match('(?:、|和|或者|以及|及|或)',r[len(rel):]):continue
        if op and not rel and re.search('(?:不|未|没有|无须|不能|不得|无需|应当而未|不再|除|可以不|未能|不得不|禁止|拒不|难以|是否|可否)$',l[:-len(op)]):continue
        if op in ('不得违反','不违反'):op=''
        q=(m[0]+rel) if rel else (op+m[0])
        if src.count(q)!=1 or any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        res=reference_details(q)
        if not res:continue
        kind,classes,test,neg=res
        return [kind,q,[len(classes),len(test),int(neg)]]
def reference_render(tag,kind,quote):
    k,classes,test,neg=reference_details(quote)
    assert k==kind
    names='['+', '.join(f'"{c}"' for c in classes)+']'
    if neg:
        cond=' ∧ '.join(f'result "{c}" "{test}" = some false' for c in classes)
        return f'''def noReference_{tag} (result : String → String → Option Bool) : Bool :=
  decide ({cond})
theorem rule_{tag} (result : String → String → Option Bool) :
    noReference_{tag} result = true ↔ {cond} := by simp [noReference_{tag}]
example : noReference_{tag} (fun _ _ => some false) = true := by decide
example : noReference_{tag} (fun c _ => some (c == "{classes[-1]}")) = false := by decide
example : noReference_{tag} (fun _ _ => none) = false := by decide'''
    cond=f'category ∈ {names} ∧ result category "{test}" = some true'
    return f'''def eligibleReference_{tag} (category : String) (result : String → String → Option Bool) : Bool :=
  decide ({cond})
theorem rule_{tag} (category : String) (result : String → String → Option Bool) :
    eligibleReference_{tag} category result = true ↔ {cond} := by simp [eligibleReference_{tag}]
example : eligibleReference_{tag} "{classes[0]}" (fun _ _ => some true) = true := by decide
example : eligibleReference_{tag} "{classes[-1]}" (fun _ _ => some true) = true := by decide
example : eligibleReference_{tag} "其他未列类别" (fun _ _ => some true) = false := by decide
example : eligibleReference_{tag} "{classes[0]}" (fun _ _ => none) = false := by decide'''

INTRO='''import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

'''
def render_clause(tag,kind,quote):
    if kind in REFERENCE_KINDS:return reference_render(tag,kind,quote)
    if kind in LEVEL_CHECK_KINDS:return level_check_render(tag,kind,quote)
    if kind in EXTERNAL_KINDS:return external_render(tag,kind,quote)
    if kind in SOURCE_KINDS:return source_render(tag,kind,quote)
    typ,mode,who,link,basis,act=basis_parse(quote) if kind in BASIS_KINDS else cite_parse(quote) if kind in CITE_KINDS else parse(quote)
    assert typ==kind
    if kind in BASIS_KINDS:assert quote==who+link+basis
    else:assert quote[:-1] in (who+link+basis+act,who+link+basis+'，'+act)
    g=str(mode!='gap').lower()
    a=str(mode!='reference').lower()
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{basis}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    documented check_{tag} e = true ↔ e.sameVersion = true ∧ e.inScope check_{tag}.matter = .yes ∧
      e.identified check_{tag}.basis = .yes ∧ e.fits check_{tag}.matter check_{tag}.basis = .yes ∧
      condition check_{tag}.mode e = true ∧ e.performed check_{tag}.basis check_{tag}.action = .yes :=
  documented_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, false, {g}, {g}, {a}, {a}] := by rfl'''

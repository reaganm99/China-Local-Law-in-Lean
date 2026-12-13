"""按明示机关、组织或单位核对管辖范围和行为记录。"""
import re
from conditional_routes import safe,clean,DROP,EXCEPTION
OPS={'负责':'responsible','主管':'responsible','应当':'duty','必须':'duty','可以':'permission','不得':'prohibition','有权':'entitlement'}
LABEL={k:'机构身份与'+v+'记录' for k,v in zip(['responsible','duty','permission','prohibition','entitlement'],['职责','应办事项','可选事项','禁止事项','权利行使'])}
KINDS=set(LABEL.values())
ANS={'responsible':('carriedOut','absent'),'duty':('carriedOut','absent'),'permission':('used','unused'),'entitlement':('used','unused'),'prohibition':('detected','notSeen')}
HEAD=re.compile('([^，。；：]{1,66}?(?:政府|部门|机关|机构|委员会|办事处|大会|主席团|代表团|组织|单位|企业|法院|检察院|管理局|社会团体|人民团体|办公室|理事会|管理处|联合会|协会|工会|学校|服务中心|办事机构|街道办|合作社|公司|村委会|居委会|人大常委会|常委会|人民政协|管理人|经营者|经营单位|服务机构|管理单位|事业单位|用人单位|建设单位|基层组织|代表小组|会议|议事机构|服务组织|公用事业单位|负责人|单位负责人|经营主体|服务企业|大会主席团|执法人员|行政人员))('+ '|'.join(OPS)+')(.{2,225})。')
def parse(q):
    m=HEAD.fullmatch(q)
    if not m or not safe(q) or DROP.search(q) or EXCEPTION.search(q):return
    who,op,what=m.groups()
    if re.search('^(?:接受|由|向|将|经|对|从|报|为|因|按照|涉及|在|自|根据|如果|与|有关规定|除|未经|或者|如|并|禁止|属于|经由|关于|此外)|应当|可以|不得|必须|有权|未按|未依法|对其|所称|是否|认为|要求|责令|督促|提请|领导|委托其|指定其|建议|不履行|并由',who):return
    if re.search('对|向|负责制|工作实行|由|负责(?!人)|对于|不得|组织并|实行|提出|还需|适用|履行|不履行|实行|接受|报请|执行|行使|按照|承担|依法|按照|有权|申请|控制|进行|，|批评|采用|参加|办理|使用|未经|选举产生|出席',who):return
    if any(who.count(a)!=who.count(b) for a,b in [('（','）'),('《','》'),('“','”')]):return
    if what.startswith(('制','的','人','机关','单位','部门','机构','，','、','不','同志','范围','责任','或者','有权')) or what.endswith(('的','等','或','和','及','除外','期间','后','时')):return
    if re.search('应当|可以|不得|必须|有权(?!人|证)|严禁|禁止|，由|，经|，如|，若|，对[^，]{1,15}的，|另有规定|另有约定|无需|免于|不必|不再|未按|的，',what):return
    mode=OPS[op]
    return LABEL[mode],mode,who,op,what
def select(text):
    if not any(w in text for w in OPS):return
    x=clean(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

# 独立表述的机关工作。将完整事项与适用条件合读，不把倡导性规定升格为强制义务。
PUBLIC_LABEL='明示公共机构与工作事项核对'
PUBLIC_KINDS={PUBLIC_LABEL}
KINDS.update(PUBLIC_KINDS)
PUBLIC_ACTOR=re.compile(
    r'(.{1,62}?(?:人民政府|政府|人民法院|人民检察院|机关|部门|管理机构|工作机构|办事机构|办事处|代表大会|委员会|'
    r'代表团|主席团|常委会|街道办|管理局|办公室|服务中心|村委会|居委会|基层群众性自治组织|人民团体|行政机构))'
    r'((?:负责(?!人|的|制|机构|部门|单位)|主管(?!部门|单位|机关|机构|人员)|统筹|协调|组织(?:实施|开展|制定|编制|领导|召开)|'
    r'加强|监督|指导|建立|健全|采取|实行|公布|编制|开展|制定|实施|推进|推动|执行|履行|决定|审议|办理|落实|'
    r'完善|制定|审查|促进|保障|支持|鼓励|依法|按(?:照|各自)|在各自|依照|根据|依据|分别|共同|会同|承担|行使|对|向).{2,200})。')
PUBLIC_DROP=re.compile(
    r'^[在为向由因依对从于以受按凡如经当将除把自随就]|^根据|^依据|^涉及|^其他|^(?:各级|县级以上)?有关规定|^取得|'
    r'^[（(]|应当|必须|不得|可以|有权|严禁|禁止|组织.*对|属于|依据|按照|依照|报请|确定|通知|负责|支持|指导|要求|'
    r'批准|提交|提出|办理|通过|受理|认为|授权|委托|经由|设立|履行|行使|执行|条例|办法|规定|负责|同意|除外|'
    r'其他.*的|不履行|未.*的|申请|违反|造成人员|给予|许可|督促|指定|决定|鼓励|建设|制定|组织开展|开展|安排|组织实施|'
    r'报送|推动|协助|实施|向|对|自.*起|由|建议|的，|、由|以及由|委派|建立|觉得|[，,。；：<>《》]+')
PUBLIC_TASK=re.compile(
    r'办理|审议|答复|制定|公布|落实|审批|负责|依法|协调|指导|编制|工作|管理|规划|监督|制定|决定|实施|宣传|组织|促进|进行|保护|'
    r'治理|支持|鼓励|健全|建立|推动|推进|执行|服务|保障|加强|维护|改进|完善|建设|教育|培训|审查|公布|预算|协商|调查|制度|措施|开展|'
    r'登记|评价|检查|评估|公开|审计|引导|听取|审议|表决|报告|规章|方案|协调|制定|审核|备案|纠正|处理|补偿|补贴|安排|咨询|承担|行使|履行')
def public_parse(q):
    from scoped_acts import ADMIN_BLOCK, balanced
    if re.search(r'技防|征兵|防范|军|部队|枪|值守|消防器材|急救技术|施救|救治|应急救援|安全检查|信息安全|安保|监视|执勤|巡逻|手术|用血|采血|危险货物|干扰|边防|技术防范|现场处置|疏散|查验|紧急救援|解救|操作规范|设备操作|监测设备|特种设备|医学|医疗技术|预警信号|强制隔离|战备|装备|血站|急救操作|处置方法|紧急处置|配方|诊断|疾病|疫情',q):return
    if len(q)>270 or ADMIN_BLOCK.search(q) or re.search(r'[\[\]{}|#*_<>\x00-\x1f]|\.mark|PAGE|http|/-|-/|�|[；：]',q):return
    m=PUBLIC_ACTOR.fullmatch(q)
    if not m:return
    who,work=m.groups()
    if re.search('报告|审议|会议|意见|统一组织|听取|工作.*的|人员.*的|参加|统筹|提供|担任|履行|建议|具体|确定|提出|依法|定期|授权|受委托|任命|会议|联系|受理|领导.*的|为.*部门|落实|督促|遵循|报送|违反|人民政府对|按职责|涉及|征求|各自|出席|需要|法规|行政执法人员|报批|决定|作出|每年|其他.*的|管理局要求|部门组织|负责人|每次',who):return
    if PUBLIC_DROP.search(who) or not balanced(who) or not balanced(work) or not PUBLIC_TASK.search(work):return
    if re.search('本条例|^党委领导|领导、|国家有关规定|主管的|责任的|在本|作为|以上各|^原|^本级有关.*的|^统一|^参加|^组织|担任|实行|开展|管理.*工作由',who):return
    if re.search(r'应当|不得|必须|应予|严禁|禁止|有权|可以|不能|不予|适用|不受|应予|无需|不再|免于|不履行|未履行|未按照|不按照|未在|另行|应在|除.*外|之一的|不限于|须经|经批准|的，|，由|，其他|，其|，未|，另|，应|，可|，则|，具体|，若|，如|，不|，报请|，经|，以及|，市|，县|，省|，乡|，各|，并由|，负责|，属于|，涉及|，对其|，按照规定给予|，分别由|，依法追究|有关规定为|^(?:对|向).{1,35}(?:提出的|报送的|制定的|作出的|发布的|审议的|通过的)|在.*前，|擅自|犯罪|处罚|处理决定|责令|强制|追究|不符合|拒绝|删除|拒不|作出处分|无权|视为|撤销|以外|另有',work):return
    if re.search('，[^，。]{1,40}(?:政府|部门|法院|检察院|机关|委员会|单位|组织|负责机构)(?:对|应|负责|可以|依|按照|根据|决定|组织|向|报|履行|监督|加强)|^对.{1,80}，.{1,45}对|，分别|具体办法|工作由|事项由|，报.*批准后|经批准后',work):return
    if work.endswith(('的','的行为','者','情形','之前','期间','时候','时','后','除外','方可','前','之一','除外的')):return
    if work.startswith(('负责的','决定的','负责本条','决定是否','对其','向其','组织实施的','实行的','负责制','建立的','对外公布的','制定的','根据其','按照其')):return
    return PUBLIC_LABEL,'responsible',who,'',work

def public_select(parts):
    for part in parts:
        q=part.split('　',1)[1]
        r=public_parse(q)
        if r:return [r[0],q,[len(r[2]),len(r[4])]]

# 依照明确的主语和承办事项核对，不推定非明示机构职权。
OFFICE_LABEL='分句明示机构与承办事项'
OFFICE_KINDS={OFFICE_LABEL}
KINDS.update(OFFICE_KINDS)
DESIGNATED=re.compile(
    r'([^，；。:：]{1,89}?(?:人民政府|政府|部门|机关|机构|人民法院|人民检察院|委员会|大会|主席团|办事处|管理局|管理处|单位|'
    r'企事业单位|组织|办公室|代表团|人民团体|联合会|社会团体|群众性自治组织|领导小组|理事会|代表小组|工作委员会|工会|村委会|居委会|'
    r'法院|检察院|管理委员会|中心|协会|学校|常委会|主任会议|常务会议|人民代表大会|街道办|协调机构|工作机构|服务站|地方志机构))'
    r'((?:负责(?!人|制|的|机构|部门|机关|单位)|主管(?!部门|机关|机构|单位)|在各自职责|在职责范围|依照|按照|根据|依据|'
    r'会同|统筹|承担|协调|审议|审查|批准|组织(?:编制|召开|制定|实施|开展|协调|领导|有关|专家|起草|专题|调查|有关部门)|'
    r'制定|公布|划定|核定|监督|指导|办理|受理|执行|履行|行使|决定|落实|开展|编制|报告|审定|依法|向社会|分别|共同|公布|确定|提出|'
    r'对本|对辖区|对同级|对各|统一(?:规划|领导|安排|组织|管理)|领导|协助|配合|保障|设立|建立|给予|应邀|委托|督促).{2,240})[。；]')
WHO_REJECT=re.compile(
    r'^(?:按|对|由|依|自|以|从|报|向|经|至|除|如|因|为|将|有权|有关规定|凡|在|当|为|由其|依法|受|其他|根据|依据|涉及|使用|提出|'
    r'本条例|应|接受|各类规定|聘请|授权|委托|取得|经由|相关规定|管辖|经过|违反|推荐|批准|下属|利用|监督|报请|是|指|未经|接到|协助|通知|认定|'
    r'确定|凡是|未|选举|组织建立|转交|属于|办理|申请|按照|提交|取得|设立|要求|给予|接受|建议|按照)|向|负责|由|报送|接受|承担|委托|认定|对|'
    r'听取|通知|指定|提请|会同|根据|提出|请求|代表大会批准|送交|以上.*批准|通过|行使|依法|组织实施|适用|条例|办法|决议|设立|授权|确定|审批|领导|'
    r'开展|按照|召开|宣布|享有|上报|归属|依据|规定的|依法|经费|依照|申请|进行|执行|作出|督促|履行|办理|提交|确认|采用|拒绝|转让|工作报告|协商')
TASK_REJECT=re.compile(
    r'应当|不得|可以|必须|有权(?!人)|不予|禁止|严禁|拒不|如有|前款|前条|本条第|本款|免予|既不|另有|法律责任|处以|行政处罚|罚款|责令|尚不|'
    r'解除|刑事|犯罪|但是|不适用|除外|是指|所称|属于|任命的|管理办法由|不服|予以撤销|未履行|违反|处分|失职|'
    r'的，|后，|前，|时，|内，|由.*另行|，经|，如|，若|，由|，另|，各|，该|，本|，应|，其|，可|，不|，还|，对其|，未|，其他|'
    r'，有关|，乡|，镇|，省|，县|，区|，市|，派出|，或者|，上级|，并由|，相关|，同时由|，需|，向其|若干|依照前|规定时间内的|符合.*条件的|经.*批准后|'
    r'人员调配|办案|巡查机制|值守|疏散|防护|应急装备|执勤|巡逻|预警|防暴|实战|军|安全技术|设备安装|核设施|武装|技术系统|'
    r'采血|药物|疫|诊疗|野生动物繁|血站|病媒|病害|检验方法|接种|品种|繁殖|疾病监测|化验|安保|防治技术|检验规程|突发事件处置|危化|消防通道')
def designated_parse(q):
    from scoped_acts import plain_clause,balanced
    if not plain_clause(q) or TASK_REJECT.search(q):return
    m=DESIGNATED.fullmatch(q)
    if not m:return
    actor,action=m.groups()
    if re.search('^[在由向应未根据按凡指经要求报供属负从自]|是|规定|给|应按|要求|下达|组织建设|属于|必须|有权|申请|设立|任命|表决|提议|投票|将|报告|享有|批准|以外|或者由|受到|派员|通知|同意|包含|包括|会议期间|参加|选举|主张|发生|需要|提请|批准|下达|安排|决定|保密|领取|交付|会同|委托|职工有|经过|审核|回应|转送|应由|选派|代表提出|机关有|召开|各级.*权限|具备',actor):return
    if re.search('适用本|另行规定|以及其他相关立法|适用该|参照本|有关问题的|公布之日起|施行|经审议|本法|本规定.*适用|本条例适用|生效|自发布|纳入.*的事项|办法规定的|本章|领导下的|由其|具体为|属于|[，、]适用|参照执行|委托的|权限内的|确认的|经.*通过|活动适用|按照本.*执行|其工作机构|对.*不服|列入.*审议的|在.*领导下|监督管理.*是|职能部门|保密|负责.*的人员|统一管理.*是|主管.*的机关|的组织，|有权|技术操作|监视|装备|岗位.*检验|考核合格后|，应|审批后|同级.*决定的|主管.*的职能|申报.*后',action):return
    if WHO_REJECT.search(actor) or not balanced(actor) or not balanced(action):return
    if action.startswith(('决定的','制定的','批准的','公布的','负责的','督促的','核定的','办理的','行使的','委托的','设立的','确定的','编制的','依法设立的','组织制定的','审查的','统一管理的','提出的','领导的','作出的')):return
    if re.search('^(?:制定|编制|决定|受理|办理|审议|审查|确定|批准|设立|组织实施|行使|报告|核定|执行|依法设立|提出|依法批准|组织开展|指导|负责|委托|组织制定|统一管理)(?:了)?的|'
                 '经.{1,22}批准|是.*(?:机构|主管|主体)|负责本.*的单位|^(?:领导|决定|执行|负责|管理)机构|的(?:负责人|工作人员|执法人员)|按规定.*后|自.*日起施行|提请.*审议的|对.*有异议的|'
                 '按.*要求提交的|(?:的|前|时|后|期间|以来|内|除外|之一|之日起|以外|等|为准|之前|之后|之内|的人员|的事项|的机构|的职责范围|的规定除外)$',action):return
    if action.startswith('会同') and not re.search('采取|编制|建立|组织|制定|加强|负责|公布|开展|确定|报请|办理|做好|研究|提出|监督|协调|共同|指导|实施|推进|划定',action):return
    if re.match(r'^(?:批准|设立|决定|提出|接受|审议|办理|组织实施|编制|制定|委托|设立|依法设立|依法批准|确定|行使|组织制定|履行|审查).{0,42}的(?!工作|职责|监督|事项|任务|职权|权力|意见|议案|建议|方案|报告|办理)',action):return
    return OFFICE_LABEL,'responsible',actor,'',action

def designated_select(text):
    from scoped_acts import lead_pieces
    for q in lead_pieces(text):
        r=designated_parse(q)
        if r:return [r[0],q,[len(r[2]),len(r[4])]]


OFFICIAL_LABEL={m:'同一办理主体的'+s for m,s in LABEL.items()}
OFFICIAL_KINDS=set(OFFICIAL_LABEL.values())
KINDS.update(OFFICIAL_KINDS)
INSTITUTION=re.compile(
    r'(.{1,119}?(?:政府|部门|机关|委员会|单位|机构|代表大会|组织|管理局|行政局|办公室|办事处|协会|人民团体|企业|公司|执法局|主管局|代表团|主席团|常委会|工作组|监督局|管理处|联合会|街道办|村委会|居委会|学校|工会|法庭|法院|检察院|理事会|合作社|图书馆|博物馆|档案馆|医院|中心|基金会|专门委员会|人民代表大会|工作委员会|业主大会|全体会议|主任会议|委员会会议|议案审查委员会|领导小组|部门和单位|社区|行业协会|管理办公室|乡镇|街道|服务站|居民小组|村民小组))'
    r'((?:应当|应|按照|根据|依照|在|按|依法)?(?:各自)?(?:的)?(?:职责分工|职责范围内|职权范围内|管理权限|职责权限|职责|职能|各自分工|职责范围)?(?:，)?(?:具体|分别|统一|共同|依法|直接|牵头|主要)?)(负责|应当|可以|不得|有权|主管|必须)(.{3,229})[。；]')
def official_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    if not review_segment(q) or q[-1] not in '。；':return
    m=INSTITUTION.fullmatch(q)
    if not m:return
    who,qual,op,what=m.groups()
    if not balanced(who) or not balanced(what):return
    if re.search('毒情|,方可|方可|兵役|巡查|军|危害.*设施|布置|部署|防范措施|紧急处置|监测设施|警务|警报|检疫|预警|防控技术|技术操作|防火设施|安全保卫|巡逻|采集|试剂|种苗|技术防范|保安|隐蔽|治疗方法|处方|实验|性状|野生动物捕|技术规程|制备|疫（菌）|繁育|防御设施|动物防|监测装置|安全防范|应急演练|技术设备|保护装置|布控|处置流程|网络系统|危险源|抢险救援|技术标准|操作方法|设备安装|防控预案|抢救|急救技术|动物检|措施设备|申诉权|除外|免除|例外|下列|前款|前条|本条第|前项|但|不适用|不予|之一|否则|另有|除.*外|本款|所称|名称为|是否|属于|，不得|，应当|，必须|，禁止|，也可|，可以|，还需|追究|责令|处罚|罚款|罚金|给.*处分',q):return
    if re.search(r'，|,|是|为|组成|组织.*和.*部门|由|报请|服从|作出|^(?:除|自|于|由|在|报|对|向|经|从|当事|申请|属于|所在|以及|以|为|提出|鼓励|按照|政府或其|涉及|接受|通过|交|因|按|根据|依照|其中|未经|承办.*的|具有|与|将|或|委托|未|被|承担|主管的|要求|当事人)|监督检查|承担|设立|行使|执行|受理|指定|报送|申请|授权|协助|会同|委托|转交|审核|提出|制作|审查|批准|确定|告知|通知|组织实施|移交|负有|负责|负责人|指派|应当|必须|可以|依法|依照|要求|召开|责成|参加|提供|设在|主管部门的|开展|领导|签订|作出|组织的|管理的|规定的|负责的|提交|担任|认为|督促|帮助|联系|委派|作为|报请|提请|根据|按照|依照|实行|建立|办理|报经|评估|接受|受托|选举|决定|具有|原因|凭借|配合|前述|履行|提名|拒绝|授权|查处|特定的|委任|公布|经办|指定的|支持|指导|负责|负责的|所称|下达|应由|同意|建议|所需|提案人',who):return
    if op=='主管' and what.startswith(('部门','单位','机关','机构','人员','领导','负责人')):return
    if op=='负责' and what.startswith(('人','同志','领导','制','单位','机构','部门','机关','的','费用由','范围','组织的')):return
    if qual not in ('','，','依法','具体','统一','具体','共同','直接','分别','牵头','主要') and not re.search('职责|职权|分工|职能|管理权限',qual):return
    if op!='负责' and ('应' in qual or '，' in qual and qual!='，'):return
    if re.search('^(?:部门|的|[，、或]|人|管理的|其他|所属|有关负责人|组织的|单位|委员会|机构|法定|而|权利|利|证|属|不予|不得|无权)|(?:^|，)(?:据此|依法由|其他|由|各级|县级|市和|申请人|经|仍|应|有关部门|有关单位|确需|需|本|可以|不得|另|属于|政府|当事人|如|若|具体|其|并由|对其|同时由|以及由)|不得|必须|可以|应当|严禁|禁止|所列|有权|有下列|委托的|负责|依法应|，而|的，|时，|后，|前，|或由|[的前后时及或和与、，]$',what):return
    if op=='有权' and what.startswith(('利','和义务','管辖的')):return
    mode=OPS[op]
    return OFFICIAL_LABEL[mode],mode,who,qual+op,what

def official_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[。；]',x):
        if x.count(q)!=1 or not any(op in q for op in OPS):continue
        r=official_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]


MANDATE_KINDS={'指定办理主体与事项','职责主体与前置条件','指定事项与负责主体'}
KINDS.update(MANDATE_KINDS)
MANDATE_INTRO='''import LocalLaw.OfficeRemits
/- 只核实原文分配的这一项职责、指定主体和相关办理记录。前提、权限地域、人员身份、例外及其他程序外部核实。
主体是并列主体时，须核实原文要求的分工。未检出记录不表示失职。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
MANDATE_BODY=r'[^，由。；;]{1,88}?(?:政府|部门|机关|机构|委员会|办事处|大会|主席团|代表团|组织|单位|企业|法院|检察院|管理局|团体|办公室|理事会|协会|工会|学校|服务中心|联合会|工作组|合作社|公司|村委会|居委会|常委会|会议|主管局|管理处|管理人|经营者|所有人|当事人|所有权人|申请人|持有人|使用人|权利人|经营人|经营户|责任人|管理者|行政主管|行政管理局|公安厅|教育厅|代表|代表小组|社区|村民小组|人民检察院|乡镇|街道|财政厅|司法厅|基金会|服务站|工作部门|办事机构|领导小组|财政局|理事长|主任|负责人)'
def mandate_parse(q):
    from duty_evidence import review_segment
    from conditional_routes import PROCEDURAL_AVOID,STEP_BLOCK
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or STEP_BLOCK.search(q):return
    if re.search(r'射击|发射|生物|防疫|接种|传染|病原|毒|化学|细菌|感染|监测系统|处置技术|作战|战备|军用|武器|枪|弹药|事故现场|安全检查|所称|有下列|是指|另有|除外|不再|但是|原则上|不得|不负责|不由|未由|不予|有权|谁负责|未按|应当由|可以由|依申请|改由|或由|或者由|分(?:别|级)由|并由|另由|委托.*负责|共同由|交由|，但|可以不|自行决定是否',q):return
    main=q[:-1].split('，')
    for i,part in enumerate(main):
        m=re.fullmatch('([^由]*)由('+MANDATE_BODY+')(.*)',part)
        if m:
            topic,who,act=m.groups()
            if topic.endswith(('自','理','原','事','经','因','缘','并','的','可','应','须','或','就','及','也','不','来','系','需','前','除','仍','同','均','一律','得','改','者','以','且','是','权','其')):continue
            prefix='，'.join(main[:i]+([topic] if topic else []))
            if not prefix or re.search('职权行使|未经|是否|要求|责令|所作|必须|建议|申请由|属于|应当|可以|无需|不能|禁止|承诺|所有权|所指|提请|委托|指定|决定由',prefix):continue
            if act in ('负责','具体负责','统一负责','共同负责','承担','负责办理','负责实施'):
                kind='指定事项与负责主体'
                work=prefix
            else:
                kind='指定办理主体与事项'
                work=act
                if not re.match(r'^(?:按照|依法|依照|根据|会同|统一|共同|分别|指定|确定|另行|组织|授权|委托|承担|负担|支付|缴纳|决定|解释|负责|办理|管理|批准|审查|审核|备案|核准|公布|实施|执行|收取|报请|补偿|发放|印制|制定|审定|作出|调查|核定|认定|规定|设置|设立|主持|召集|发给|登记|编制|任免|聘任|审议|安排|征收|协商|提供|补助|处理|提出|出具|监督|考核|审计|受理|颁发|组织实施|推选|选举|保障|保管|协调|筹集|编印|进行|公告|审批|确认|建设|落实|审理|选派|列入|纳入|报送|调解|签发|批准|裁决|评定|评审|检查|报告|解答|商定|聘请|聘用|领导|筹措|确定|签署|撤销|评估|采购|核发|予以)',act):continue
        else:
            m=re.fullmatch('('+MANDATE_BODY+')(?:依法|分别|共同|具体|统一|按照各自职责)?负责(.+)',part)
            if not m:continue
            who,work=m.groups()
            prefix='，'.join(main[:i])
            kind='职责主体与前置条件'
        if not 2<=len(work)<=190 or not all(balanced(t) for t in [prefix,who,work]):continue
        if re.search('^(?:[与和向对经为按从报将受及由并各]级以外|[向报经将由从为受对按]|按照|根据|依照|经由|未经|要求|通过|指定|授权|有关规定|负责|提请|或者|委托|依照|听取|申请)|其职责|要求|担任|指导|负责(?!人)|应当|可以|认为|监督.*对|由|督促|建议|责令|委托其|申请|报送|确定为|规定的职责|确认|按照|配合|领导下|涉及|规定为|依照|根据|属于|审查|提出|须经',who):continue
        if re.search('^(?:[、及的或和与在把向]|以及|人员|人|制度|制$|范围|事项|按照.*的$|的事项|机构|领导下|所作|作出.*的$)|(?:[及与或和的、前后时在按向将由对把]|共同|范围内|会同|负责|按照|依照|根据|有关规定|规定的|期间|程序|此项|条件下|依法|情况下|工作中|之日起|工作时|除外|或者|进行|通过|实施前|应当|属于|适用|产生的|所需|分工|之一|规定执行的|属于其职责|认定为|部门|制定的|机关|政府|单位|期间内|工作范围内|基础上|需要|标准和程序|权限和程序|活动中|申请后|承担的|批准的|期限内|职权范围内|批准后|所作的|委托的|事项的|领导下|情形|有关)$|[，](?:应当|可以|责令|另|由|根据前款)|[，、]分别|可以|应当|所需经费|直接负责|分别负责|监督检查的|法律责任|依照.*的规定$|所列|由.*负责|未依法|是否',work) and kind!='指定事项与负责主体':continue
        if i<len(main)-1 and re.match('(?:方可|才能|的|时|经|不得|否则|但|情节|不能|未|涉及|除|拒不|构成|逾期)',main[i+1]):continue
        return kind,prefix,who,work

def mandate_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not ('由' in q or '负责' in q) or x.count(q)!=1:continue
        z=mandate_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

def mandate_render(tag,kind,quote):
    label,context,who,act=portfolio_parse(quote) if kind in PORTFOLIO_KINDS else mandate_parse(quote)
    assert label==kind and who in quote and (act in quote or act.replace("，","") in quote.replace("，",""))
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{act}", .responsible⟩
def applies_{tag} (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "{context or '本条的权限和适用前提'}" && review check_{tag} e == .carriedOut
theorem rule_{tag} (s : String → Bool) (e : Evidence) :
    applies_{tag} s e = true ↔ s "{context or '本条的权限和适用前提'}" = true ∧
    e.sameCase = true ∧ e.identity "{who}" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "{act}" = .yes ∧ e.conditions = .yes ∧ e.action "{who}" "{act}" = .yes := by
  unfold applies_{tag}
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_{tag} e
example : tests check_{tag} =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_{tag} (fun _ => false) e = false := rfl'''

PORTFOLIO_KINDS={'职责分配中的具体承办事项','指定承办关系与权限','协同办理与事项范围','监督、指导与职权范围'}
PORTFOLIO_INTRO='''import LocalLaw.OfficeRemits

/- 核对明示分工下的办理记录。条文列出多个主体或多项职责时按原文另核共同条件、职责界限和地域权限。
协助、指导、监督等仅以相应行为为准，不能据此认定承担全部事务或得出有无过错的结论。
只处理一个明确的分句。自动节选待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
KINDS.update(PORTFOLIO_KINDS)
PORTFOLIO_NAME=re.compile(r'(?:政府|部门|机关|机构|单位|办公室|办事处|人民委员会|民委员会|委会|专门委员会|委员会|常委会|主席团|人民代表大会|代表小组|代表团|代表大会|管理处|管委会|会议|议事会|理事会|人大|工会|科协|商会|学会|协会|红十字会|基金会|联合会|机关|组织|团体|企业|院校|学校|银行|信用社|集团|合作社|公司|村委会|负责人|管理人|使用人|所有人|权利人|申请人|经营者|管理者|当事人|经营户|所有权人|村民|居民|业主|公民|职工|监护人|受托人|产权人|社会组织|服务中心|工作组|领导小组|监督员|执法人员|中心|总工会|秘书长|厅|局|院|法庭|法官|检察官|办|管理站|工委|办事机构|主任|村民小组|委员会成员|村（居）民|居（村）民|人民代表|合作组织|各区县|基层组织|监察机构|管理机构|企业事业单位|公司|各街道|服务人|行业主管部门|工作部门|各乡镇)(?:（以下(?:简称|统称|称)[^（）]{2,42}）)?$')
PORTFOLIO_OP=re.compile('负责(?!人|制|的)|协助|配合|指导|协调|领导|监督管理|监督检查|组织实施|管理和监督|统一管理|承担|履行|行使|受理|主管(?!部门|机关|单位|机构|人员|领导|局|厅|处|责任|的|工作|业务|范围|行业)')
def portfolio_parse(q):
    from scoped_acts import claim_safe,balanced
    if not claim_safe(q) or re.search('或者由|或由|和由|不由|并由|但职工|不得|禁止|除.*外|不负责|不承担|不作为|处分|不再|应负|原则上|是否|价格主管部门依法给予|依法追究|认为|另有|拒绝|未履行|不履行|仍不|欠缴|处以|可以|没有|所称|例外|，但|如果|，若|属于|管理制度|由.*负责的|实行.*负责制|违反|由其决定|民事责任|行政处罚|依法给予|有权|问责|赔偿|法律责任|未按|责令|免于|免责|方可|未能|除外|权利和义务|不受|承担责任|受到|情形之一',q):return
    for idx,unit in enumerate(q[:-1].split('，')):
        if len(unit)<5:continue
        context='，'.join(q[:-1].split('，')[:idx])
        if not balanced(context) or not balanced(unit) or re.search('其中|虽|，但|对未|不符合|未经|之前|报告.*的|提请|所称|之一|设立.*的，|[、和及与或]$',context):continue
        # X由Y负责（或承担），只分配X这一事项，保留其他共同条件。
        f=re.fullmatch(r'([^由]{0,118})由([^由]{2,106}?)(?:分别|统一|共同|具体|分级|逐级|依法|按照职责分工)?(?:负责|承担|管理|实施|主管|办理|执行|组织|组织实施|负责办理|负责实施|负责管理|负责组织|负责协调|分别负责|负责解释|行使)',unit)
        if f and not unit.endswith('负责解释'):
            topic,who=f.groups()
            act=topic or context
            if not topic:context=''
            if act and not act.startswith(('但','属于','其中')) and not act.endswith(('是','可','由','具体','分别','不','或','或者','而','需','通常','主要')) and len(act)>=3 and balanced(who) and balanced(act) and PORTFOLIO_NAME.search(who) and not re.search('^(?:依照|根据|按照|协助|指导|指定|行政区域内|在|[与和或、])|(?:[与由或并的应向后前及和须时]|承担|统一|依法|有权|可以|一并|负责|期间|期限内|另行|负责组织|分别|范围内|应当|等|活动中|需要|根据|按照|共同)$|，由|应当|负责(?!人)|决定.*由|按照上述',act) and not re.search('按照|根据|牵头|会同|领导下|批准|指导|委托|依照|负责(?!人)|指定.*的|在.*内|行使',who):
                return '指定承办关系与权限',context,who,act
        for m in PORTFOLIO_OP.finditer(unit):
            prefix,op,t=unit[:m.start()],m[0],unit[m.end():]
            if not 2<=len(prefix)<=144 or not 2<=len(t)<=180:continue
            task_context=context
            if '由' in prefix:
                if prefix.count('由')!=1:continue
                item,prefix=prefix.split('由')
                if not (item or context) or not balanced(item) or item.endswith(('理','自','原','应','或','可以','的','是','需','也','须','来源','仍','事','按照','并','应当','要求','经','得','批准')):continue
                task_context=('，'.join(s for s in [context,item] if s))
            who=re.sub('(?:按照各自职责|按照职责分工|依照各自职责|按照规定|依照规定|应当|应|依法|分别|具体|共同|依职责|统一|分工|分级|直接|主要|及时|可以|按规定|协同|集中|日常|独立|主动|全面|积极|一并|按照职责|按照分工|各自|必须|分别依法)+$','',prefix)
            if '教育职工' in who or '是' in who or '在' in who.replace('所在地','') or re.search('^(?:配合|确保|接受|保证|协助|对应|积极|支持|推动|同|从事|参与|受委托|组织.*参加|鼓励|选举|因|以及|当|设立|加强|所需|组织和|负责|根据|保障|赋予|明确|由|具有|应|取得|提出|有权|推选|召集|核定|管理.*工作|实行|任免|出席|列席|提名|拟订|联系|通过|督促|有关主管部门应)|依托|执行情况|联系代表|代表.*行使|立法活动|保证|核电厂|为其|搜救中心|作出|履行|承包.*的',who):continue
            if t.startswith(('下的','下开展','下工作','下负责','下协助','下实施','下进行','下履行','下对','下按照','下办理','下制定','其管理职能中','职权的','法定职责的','管理职能中')) or t.endswith(('领导下','管理权力的机构','工作机构','日常工作中','职责范围内','工作时','监督下','管理活动中','职能中','下工作','代表大会','管理权利的机构')):continue
            if not PORTFOLIO_NAME.search(who) or not balanced(who) or not balanced(t):continue
            if re.search('^(?:由|向|为|对|经|按照|依照|根据|支持|受|被|报|委托|指定|且|协助|在|组织开展|鼓励|接受|授权|配合|服从|交|请|要求|承担|责成|督促|指导|属于|将|禁止|听取|以及|除|申请|通过|同意|应当|协同|会同|协商|，)|[：，]|对|向|指导|协助|申请|提交|通知|报送|决定|会同|承担|负责(?!人)|监督指导|督促|任命|交由|属于|提请|按照.*规定|要求.*|属于|履行|派出.*参加|所需|保护.*的|应当|制定|负责.*工作|选举|支持|不得|接受|享有|有权',who):continue
            if re.search('^(?:[、，和应及的或与者]|人员|人选|负责人|制度|机制|机关|主体|法定职责的|工作中|行为的|者|事项的|办法|范围|部门|机关|工作机构|体制|职责是|责任制|下列|制度|员|条例)|(?:[和与、及或的时后前向在为]|办法|程序|部门|机关|政府|人员|当事人|期间|情形|之一|区域内|范围内|情况下|授权|负责|指导下|组织下|领导下|之后|之前|期限内|时间内|批准|工作中|申请后|履行|为主|领导|分别|根据|依照|依法|按照|执行的|内设机构|所属单位|应当|承担|公布的|建设单位|工作机构|委托|统一|依法对|进行|要求|范围|牵头|为限|管理机构|决定|条件下|行为的)$|应当|必须|可以|另行规定|认定为|由.*负责|是指|所需|依法给予|主管部门负责|由.*承担|依法负有|不履行|监督管理部门(?!的工作)|未按',t):continue
            if op=='负责' and (t.startswith(('人','制','的')) or '负责' in t):continue
            if op in ('指导','协调','领导','承担','行使','履行','监督检查','受理','监督管理','配合') and re.match('^(?:小组|机关|机构|部门|单位|人员|工作|员|权|委员会|班子|干部|职责|制|责任|义务|公职|机构|机关|或|办公室|程序|和|制度|人|者|站|条例)',t):continue
            if op in ('履行','行使','承担') and not re.search('工作|职责|权|义务|任务|职能|经费|费用|职务|责任',t):continue
            act=prefix[len(who):]+op+t
            kind='职责分配中的具体承办事项' if op in ('负责','主管','组织实施','履行','行使','受理','承担') else '协同办理与事项范围' if op in ('协助','配合','协调') else '监督、指导与职权范围'
            return kind,task_context,who,act
def portfolio_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not (PORTFOLIO_OP.search(q) or '由' in q):continue
        z=portfolio_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

ALLOCATION_KINDS={'明示公职主体的承办范围','列明单位的具体履职事项','指定单位办理及其前提'}
KINDS.update(ALLOCATION_KINDS)
OFFICE_END=r'(?:委员会|常委会|大会|人民政府|政府|部门|机关|机构|理事会|监事会|街道办事处|管委会|法院|检察院|办事处|办公室|管理局|管理处|公安局|司法局|税务局|行政执法局|监督局|监管局|分局|代表团|主席团|会议|工会|妇联|救援队|村委会|居委会|协会|联合会|合作社|学校|单位|企业|机构|公司|业主大会|联合社|村民小组|委员会主任|负责人|服务中心|行业组织|社会组织|自治组织|集体经济组织|社会团体|群众团体|红十字会)'
OFFICE_STEP=r'(?:依法|共同|分别|按照各自职责|在各自职责范围内|统一|相互|具体|分工|集中|分级|配合|协调|直接|组织|承担|牵头|会同|主管(?!部门|机关|单位|机构)|负责(?!人)|协助|指导|督促|监督(?!管理部门|部门|机关|机构)|受理|审查|审议|审核|行使|履行|建立|实行|制定|确定|作出|提出|公布|撤销|建设|进行|检查|实施|出具|编制|审批|决定|批准|领导|执行|支持|选举|任免|处理|研究|加强|备案|管理(?!部门|机构|办法|单位|委员会)|保障|核定|授权|委托|办理|召集|主持|安排|认定|通知|登记|设置|设立|协商|推进|报告|划定|查处|处罚|指定|责令|收回|给予|核发|审定|审议|签发|报请|划分|完善|报送)'
OFFICE_PAIR=re.compile('^([^，。；：]{0,90}?'+OFFICE_END+')('+OFFICE_STEP+'.*)$')
def allocation_parse(q):
    from scoped_acts import public_safe,balanced
    if not public_safe(q) or re.search('不予|不得|禁止|有权|应当|必须|可以|应由|可由|应予|应在|应依法|除.*外|但|下列|其中|有下|之一|是指|所称|一般|从其|直接责任|前款|上款|本条规定|适用于|另有|另行确定|另行制定|或者由|有关规定执行|提出.*要求的，|不再|是否|可向|要求.*的，|依法追究|不服|未经|擅自|以外|以免|：|“|”|或由|原由|任意|其他.*规定的|争议的|没有|不属于|无权|免予|不履行|符合.*的情形|不履行|应负|未按|未在|责令改正的|有下列情形',q):return
    raw=q[:-1]
    if '由' in raw:
        if raw.count('由')!=1:return
        scope,body=raw.split('由')
        if scope.endswith(('不','或','可','可分别','责任','是','经','认为','要','必','对','除','并非','同意','在','其','自','但','若','需要','拟','的','需','向','理由','交','提出','改','应交','允许','建议','报请','依法可')):return
        kind='指定单位办理及其前提'
    else:
        scope,_,body=raw.partition('，')
        if OFFICE_PAIR.match(scope) or not body:scope,body='',raw
        elif not scope.endswith(('时','后','前','的','内','情况下','日起','需要','期间','为限','要求','规定','事项','职责','工作','管理')):return
        kind='明示公职主体的承办范围'
    m=OFFICE_PAIR.fullmatch(body)
    if not m:return
    who,act=m.groups()
    if not all(balanced(s) for s in (scope,who,act)) or len(act)<2:return
    if re.search('^(?:（[一二三四五六七八九十]+）)?(?:对|向|报|经|在|从|不|按照|协助|帮助|受|未|根据|由|如|依照|委托|配合|因|依|以|参加|组织|服从|通知|当|接受|支持|指导|设立|指定|申请|责令|鼓励|督促|建立|要求|除|属于|违反|凡|与|和|其他.*规定的|有权|、|实行|报请|转交|任何|禁止|没有|提请|设置|请|获得|附有|依法|是|协调|保证|为)|的职责|依照|规定的.*规定的|管理.*管理.*机构|批准后|下设|认为|分别负责|加强|会同.*的|责令|是否|未履行|不负责|负责.*工作$|造成|不受|违反|作为|兼任|依法对|负责.*的.*部门',who):return
    if re.search('的$|的情形|者$|的单位$|的行为$|的有关规定$|另行规定$|或者.*(负责|主管)|应由|根据.*要求的，|办理.*后，|机关的职责$|部门的职责$|的除外|的职责是|^按照.*规定的，|^提出.*申请的|^负责的|^负责.*人员|^依法享有|^负责.*职务|^负责制|^监督管理局|^（|^(?:承担|负责|主管|协助|指导|依法|检查|加强|组织|配合|确定|配合|协调|同意)$|^负责.*的，|^负责[，、]|^管理权|^管理制度|^(?:组织|监督|行政|管理|检查|审查|负责|执行)人员|的规定，|^管理的|^(?:组织|审批|审查|实施|管理|编制|履行|设立|监督|制定|执行|决定|批准|建设|指定|负责|提出|发布|收费|批准|授权|选举|召集|行使|登记|查处|制订|认定|划定)[^，]*的[^，]*(?:是|由|为|，|不得)|符合.*条件的|依法承担.*责任|依法享有|无权|不承担|后方可|，方可|方可|方能|^主管人员|^依法受理的|内，.*的，',act):return
    if re.search('是|加强|及时|向|报|对|经(?!济|营)|主管的|由|在|协助|配合|接受|发给|移交|属于|作为|审查|提请|实行|按照|承担|会同|联系|通知|聘请|代为|委托|依照|受|设立|组织.*工作|申请|监督检查|负责.*(?:人以外|部门|机构|单位|公司)|决定|同意|参加|负责[^人]|利用|依托|协调|以(?!上|下)|要求|为|给|遵守|依法|规定|有关的|应|办理|或者其他.*的|告知|无|按照|实施|经费|所属的|有权|责成|审议|制定|分送|每年|各自|书面|主管机关的|指定|引导|召开|对接|研究|报告|通过|确定|遇到|其他.*规定|参与|履行|批准|补充|涉及|批准|负责.*单位|引导|随同|根据|尊重|选择|的负责人.*的|上级.*领导|管理.*管理机构|集团.*向',who):return
    if re.search('^(?:依法|共同|分别|具体|统一|主管|负责|处理|管理|核发|设立|选举|指导|承担|组织|牵头|制定|决定|检查|审议|批准|审核|作出|执行|授权|设置|撤销|实施|提出|确定|出具|行使|受理|建设|规划|审批|登记|办理|任免|召集|领导|审查|任命|委托|认定|委托|协助|指定|监督|批准|设立|参与|通知|报告|公布)(?:的|人员|机关|制度|后|事项|机构|办法|范围|部门|中|情况|单位|要求|工作中|下|和.*人员)|^.{0,8}的(?:其他|有关|事项|具体|规定|行政|责任|机关|单位|管理|文件|人员)|^.*（以下简称|^.*人员[，的]|^.*的职责|^.*的决定|^.*工作由|^.*属于|^.*的依据|^.*报.*后实施|^.*等每年|^.*的条件|^现有|^.*权的|^.*人员应|^.*工作[，、].*由|^.*应.*规定|^.*以.*为准|^.*是|^.*应当|^.*作出.*前，|^.*职权的|^.*不予|^.*等职责|^.*授予|^.*的行为|^.*转让.*（|^.*经.*同意|^.*为.*的|^.*待遇|^.*范围内[，的]',act):return
    if re.search('支持|鼓励|依据|征兵|国家安全机关|发展.*建设|依法.*的，[其该]|爱国卫生工作|有权|监督物业|财政部门统一印制|征收|以此|持技术|使用.*部门|组织、属地|禁止|技术转让|审批时，|领导机构的|管理使用的|自治区.*人大.*撤销|政府指导价|经营.*的收入|集中收入|选举时|办理.*的.*案件|集中力量|主管部门直接管理|人大及其常委会选举|定期与|申报|批准备案|依法确定的|审议通过后|依法作出的|依法委托的|同意后|管理的|批准公布之|建立健全|执法.*经|部门.*规定的|任免的|协助.{0,12}实施|^(?:由)?(?:省|市)?政府授权个人|监督.*履行|机关授权|主管部门批准后',q):return
    if re.search('支持|指导|发展|是|授权|建设.*企业|任命|定期|需要|促进|规定|持有|^持|帮助|健全|依据|坚持|使用|凭|建议|报告|除|办理|协调|涉及|界定|补偿|动员|遵循|本规定|征求|为|受理|.*[给向]',who):return
    if re.search('^(?:依法|统一|直接)?(?:委托|指定|作出|确定|组织|安排|提出|审议|制定|批准|认定|印制|管理|通过|建设|划定|组织|决定|发放|收回|签发|查处|授权|登记|办理|核发|受理|选举|推荐|撤销|任免|选举|公布|监督|设置|批准公布).{0,3}的|^建设，|^.*享有|^依法取得|^依法进行经|^经|^召集，|^主管部门|^.{2,3}时，|^审批后|^批准执行|^.*履行.*的义务|^.{0,10}，可以|^监督管理部门|^集中收入|^责令.*经.*批准|^依法享受|^统一印制|^指导价|^审批的|^.*后生效|^.*行为的|^.*期限内|^授权个人|^支持，|^.*职责包括|^设置监察',act):return
    if kind=='明示公职主体的承办范围' and not re.search('政府|委员会|主管部门|机关|常委会|检察院|部门|办事处|法院|管理局',who):kind='列明单位的具体履职事项'
    return kind,scope.rstrip('，'),who,act
def allocation_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not re.search(OFFICE_END,q):continue
        z=allocation_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]
def allocation_render(tag,kind,quote):
    label,context,who,act=allocation_parse(quote)
    assert label==kind and who in quote and (act in quote or act.replace("，","") in quote.replace("，",""))
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{act}", .responsible⟩
def applies_{tag} (confirm : String → Bool) (e : Evidence) : Bool :=
  confirm "{context or '本条的权限和适用前提'}" && review check_{tag} e == .carriedOut
theorem rule_{tag} (s : String → Bool) (e : Evidence) :
    applies_{tag} s e = true ↔ s "{context or '本条的权限和适用前提'}" = true ∧
    e.sameCase = true ∧ e.identity "{who}" = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit "{act}" = .yes ∧ e.conditions = .yes ∧ e.action "{who}" "{act}" = .yes := by
  unfold applies_{tag}
  rw [Bool.and_eq_true, beq_iff_eq]
  exact and_congr_right fun _ => seen_iff check_{tag} e
example : tests check_{tag} =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl
example (e : Evidence) : applies_{tag} (fun _ => false) e = false := rfl'''

LEVEL_TITLES={'duty':'按属地及机关层级核对义务主体','discretion':'按属地及机关层级核对可选权限主体','remit':'按属地及机关层级核对办理主体','ban':'按属地及机关层级核对限制对象'}
LEVEL_KINDS=set(LEVEL_TITLES.values())
KINDS.update(LEVEL_KINDS)
LEVEL_INTRO='''import Std

/- 只判断被核对机关能否落入本条所摘的主体分支。地域、事项、身份和共同前提先依原条核实。
areaLevel 使用条文列明的地方建制类别。“县级以上”在本地事项中按县级、地级、省级编码，旗县级按县级编码。
同名市的层级、自治地方对应关系及本条限定的机关类型须先确认。office 使用节选中机关或部门的完整称谓。
列明联合主体时，单方命中只表示其在主体范围内。未命中不排除其他款项。未翻译的后续条件、履职方式和实际结果另核。
-/
namespace LocalLaw.Supplement

'''
LEVELS={'县级以上':('县级','地级','省级'),'县级以上地方':('县级','地级','省级'),'旗县级以上':('县级','地级','省级'),
'县级及以上':('县级','地级','省级'),'设区的市级以上':('设区的市级','省级'),'乡（镇）':('乡','镇'),'乡镇':('乡','镇'),
'市、县（市、区）':('市','县','县级市','区'),'市、县（区）':('市','县','区'),'省、市、县':('省','市','县'),
'市、县（市）':('市','县','县级市'),'市、县（市）区':('市','县','县级市','区'),
'省、市、县（市、区）':('省','市','县','县级市','区'),'市、县（区、市）':('市','县','区','县级市'),
'市、区县（自治县）':('市','区','县','自治县'),'市、区县':('市','区','县'),'市、县级':('市级','县级'),
'市、县、区':('市','县','区'),'市、旗县级':('市级','旗县级'),'市、区':('市','区'),'市、县':('市','县'),
'市和区':('市','区'),'市、区（县）':('市','区','县'),'设区的市、县（市、区）':('设区的市','县','县级市','区'),
'县（市、区）':('县','县级市','区'),'县（市）':('县','县级市'),'县（区）':('县','区'),
'市、县级市（区）':('市','县级市','区'),'设区的市、县级':('设区的市级','县级'),
'市（州）、县（市、区）':('市','州','县','县级市','区'),'市（州）':('市','州'),
'自治州、县（市）':('自治州','县','县级市'),'州、县（市）':('州','县','县级市'),
'省、设区的市':('省','设区的市'),'自治州、县':('自治州','县'),'设区的市、自治州、县（市、区）':('设区的市','自治州','县','县级市','区')}
LEVELS.update({s:(s,) for s in '省 市 区 县 州 盟 旗 自治区 自治州 自治县 县级 市级 乡级 乡 镇 省级 设区的市 副省级市 本级 同级'.split()})
LEVEL_PATTERN='(?:'+'|'.join(map(re.escape,sorted(LEVELS,key=len,reverse=True)))+')'
LEVEL_AGENCY=r'(?:有关部门|公安机关(?:交通管理部门)?|司法行政部门|民政部门|财政部门|发展改革部门|发展和改革部门|教育部门|消防救援机构|市场监督管理部门|卫生健康部门|农业农村部门|林业部门|水行政主管部门|主管部门|[一-龥、]{1,26}(?:行政主管部门|主管部门|行政管理部门|监督管理部门|工作部门|行政部门|管理机构|工作机构|主管机关|管理部门|行政机关|行政执法部门|监督机构|行政管理机关|管理机关|委员会))'
LEVEL_VERB=r'应当|必须|不得|可以|负责(?!人|制)|主管(?!机关|机构|部门)|组织实施'
LEVEL_MATCH=re.compile('^('+LEVEL_PATTERN+r')((?:人民政府)?'+LEVEL_AGENCY+r'|人民政府)(，?)('+LEVEL_VERB+')')
def level_prefix(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    m=LEVEL_MATCH.match(q)
    if not m or any(x.search(q) for x in (SKIP,FILTER,EXTRA)):return
    area,org,sep,v=m.groups()
    tail=org.removeprefix('人民政府')
    if re.search('或者|负责|达到|决定|设立|需要|以及|应当|有权|同级|乡镇|下级|依法|会同|及其|协助|委托|有关的|同意|处于|下设|所属|设在|以上|规定|对|为|其他|[其与]|制定|管理的|派出|^在|^和|^及|按照|批准|设立的|部门的|机构的|人民政府|从事|可以|明确|指导|由|及有关|主管部门、|机关、|管理部门、|设区|下列|军事|武装|部队|军队|反恐|疾病控制|安防|保密|民兵|军工|战备|公安机关和|部门和|专业技术|统一|涉及|定期|分工|指定|^[、和]|、$',tail):return
    if area=='市' and org.startswith('场'):return
    if tail in ('主管部门','行政主管部门','管理部门','机构') and not org.startswith('人民政府'):return
    if tail and re.search('^(?:机关|部门|组织|会同|授权|人民|应|县|市|乡|镇|有关单位)',tail):return
    role='duty' if v in ('应当','必须') else 'discretion' if v=='可以' else 'ban' if v=='不得' else 'remit'
    return LEVEL_TITLES[role],area,org,v
# 优先保留完整行政分句。遇到操作性内容只保留主体、层级和权限词。
def role_excerpt(segment,start):
    from scoped_acts import balanced
    from consequence_checks import SKIP,EXTRA,FILTER
    for q in (segment,segment.split('，',1)[0]):
        if not q.startswith(start) or not 2<=len(q)-len(start)<=160 or not balanced(q):continue
        if any(p.search(q) for p in (SKIP,EXTRA,FILTER)):continue
        if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|实验|菌|基因|动植物|种质|引种|育种|物种|繁育|繁殖|培育|养殖|病原|疫情|疫病|疫源|畜禽|野生动物|疫苗|病害|防疫|遗传|样本|感染|防治|病毒|检疫|化验|标本|检验方法|医疗技术|临床|用药|治疗|剂量|毒品|采血|献血|血液|消毒|病虫|疾病|生物|制备|有毒|爆|枪|毒剂|警戒|武器|军|放射|涉密|实战|危险物品|应急处置|防空|安检|安防|技术防范|监控|侦查|安全防范|武装|部队|战备|入侵|防护装置|网络安全|技术措施|化学|演练|袭击|暴力|核事故|毒物|反恐|操作|管控措施|抢救|警报|预警系统|炮|现场处置|防盗|设备配置|应急救援|入侵|漏洞|防卫|生化|隔离|下列|：|(?:的|与|和|为|或|以及|、|之一|应当|负责|可以|的规定|支持和)$',q):continue
        return q
    return start
def level_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for segment in re.split('[。；;]',body):
        m=LEVEL_MATCH.match(segment)
        if not m or body.count(m[0])!=1:continue
        rest=segment[m.end():]
        if len(rest)<2 or re.search('^(?:的|人|，|、|或|和|及|之一|性|制，|所|履行的|应当|可以|不得不|部门|负责的)|^(?:负责|承担|提出|组织|批准|主管|指定|办理|出具|提交|提供|行使|实施|审查|管理)的|^人[，、]|^制[，。]|^人$|^制$|^的其他|^予以.*的，|(?:的|情形|行为的|之一|情况)$',rest):continue
        if m[4]=='负责' and re.search('^(?:的|人|制|管理的|组织的|指导的|实施的|.*?的(?:机构|部门|单位|组织|职责)[，、])',rest):continue
        z=level_prefix(m[0])
        if z:
            q=role_excerpt(segment,m[0])
            return [z[0],q,[len(z[1]),len(z[2]),len(LEVELS[z[1]]),len(z[3]),len(q)-len(m[0])]]
def level_render(tag,kind,quote):
    label,area,office,verb=level_prefix(quote)
    assert label==kind
    xs=LEVELS[area]
    levels='['+', '.join('"'+x+'"' for x in xs)+']'
    cases={'duty':('有履职记录','未见履职记录'),'discretion':('已行使选择权','未行使选择权'),'remit':('有办理记录','无办理记录'),'ban':('命中限制行为','未命中限制行为')}
    yes,no=next(cases[k] for k,v in LEVEL_TITLES.items() if v==kind)
    return f'''-- 只检查这项“{verb}”规定的地方机关条件，其他机关及联合办理另核。
def check_{tag} (areaLevel office : String) (inJurisdiction applicable exempt : Bool) : Bool :=
  inJurisdiction && applicable && !exempt &&
    {levels}.contains areaLevel && (office == "{office}")

-- observed 依本条具体事项核实，不以节选代替全条。超出范围、有例外时均不作判断。
def result_{tag} (level org : String) (j a ex observed : Bool) : Option String :=
  if check_{tag} level org j a ex then
    some (if observed then "{yes}" else "{no}")
  else none

theorem rule_{tag} (level office : String) (j a ex : Bool) :
    check_{tag} level office j a ex = true ↔
    j = true ∧ a = true ∧ ex = false ∧ level ∈ {levels} ∧ office = "{office}" := by
  simp [check_{tag}, Bool.and_eq_true, and_assoc]

example : result_{tag} "{xs[0]}" "{office}" true true false true = some "{yes}" := rfl
example : result_{tag} "{xs[0]}" "{office}" true true false false = some "{no}" := rfl
example : result_{tag} "{xs[0]}" "{office}" true false false true = none := rfl
example : check_{tag} "{xs[-1]}" "{office}" true true false = true := rfl
example : check_{tag} "非列明层级" "{office}" true true false = false := rfl
example : check_{tag} "{xs[0]}" "其他机关" true true false = false := rfl
example : check_{tag} "{xs[0]}" "{office}" false true false = false := rfl
example : check_{tag} "{xs[0]}" "{office}" true true true = false := rfl'''

CONTACTS={'向':'接收方','报请':'报请对象','提请':'提请对象','报送':'报送对象','报':'呈报对象','征求':'征求意见对象','会同':'共同办理方','由':'办理方','移送':'移送对象','委托':'受托方','告知':'告知对象','通知':'通知对象','提交':'提交对象','听取':'听取意见对象','转交':'转交对象','交由':'办理方'}
CONTACT_KINDS={'明示程序对象和机关层级范围'}
KINDS.update(CONTACT_KINDS)
CONTACT_REF={
    '县级以上':('县级','地级','省级'),'县级以上地方':('县级','地级','省级'),'旗县级以上':('县级','地级','省级'),
    '乡（镇）':('乡','镇'),'乡镇':('乡','镇'),'县（市、区）':('县','县级市','区'),
    '市、县（区）':('市','县','区'),'市、县':('市','县'),'市、区':('市','区'),'省、市、县':('省','市','县'),
    '省、自治区、直辖市':('省','自治区','直辖市'),'县（市）':('县','县级市'),'县（区）':('县','区'),
    '市、区县':('市','区','县'),'市、县（市、区）':('市','县','县级市','区')}
CONTACT_REF.update({s:(s,) for s in '省级 市级 县级 省 自治区 自治州 自治县 市 州 县 乡 镇 区 设区的市 本级 同级 上一级 上级 本市 本省 本自治区 当地 所在地 有关'.split()})
CONTACT_BODY=r'(?:人民政府(?:有关部门|公安机关|教育行政部门|民政部门|财政部门|司法行政部门|卫生健康主管部门|自然资源主管部门|水行政主管部门|生态环境主管部门)?|人民代表大会常务委员会|人民代表大会常委会|人大常委会|人民代表大会|监察委员会|人民法院|人民检察院|公安机关(?:交通管理部门)?|民政部门|司法行政部门|街道办事处|居民委员会|村民委员会|常务委员会|主任会议|主席团|教育行政部门|财政部门|有关部门|仲裁机构|仲裁委员会|基层人民法院|劳动争议仲裁委员会|自然资源主管部门|水行政主管部门|生态环境主管部门|市场监督管理部门|卫生健康主管部门|行政机关|人民调解委员会)'
CONTACT_RE=re.compile('('+'|'.join(sorted(CONTACTS,key=len,reverse=True))+')('+'|'.join(map(re.escape,sorted(CONTACT_REF,key=len,reverse=True)))+'|)('+CONTACT_BODY+')')
CONTACT_INTRO='''import Std

/- 按原文逐项匹配本程序中的办理方、受理或协作对象。仅判断所摘关系中的一个机关位置。
   适用情形、例外、地域、上下级关系以及资格须先依原条核实。未限定层级表示本节选不作限制。
   县级以上按地方层级列出。单个对象匹配不表示已完成联合办理，也不判断程序结果或责任。 -/
namespace LocalLaw.Supplement

'''
def contact_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for segment in re.split('[。；;：]',src):
        for m in CONTACT_RE.finditer(segment):
            mark,area,who=m.groups()
            left,right=segment[:m.start()],segment[m.end():]
            if src.count(m[0])!=1:continue
            if mark in ('由','交由') and (left.endswith('原') or re.search('组成|构成|担任|的负责人|选出|任命人员|负责.{0,24}的(?:部门|机构)|的代表',right)):continue
            if right.startswith('负责') and re.search('机构|工作部门|工作机关|的组织|的单位|工作委员会',right[:24]):continue
            if right.startswith(('和其','及其','或者其')):continue
            if re.search(r'并非|不必|不予|未曾|无须|不得|不向|禁止|无需|未能|可不|未按|有无|是否|不再|不应|没有|未依法|不宜|未在|不经|拒不|不由|未经|不报|未向|不按照|不依照|不履行|[未不无转通申公汇呈提流意方导逆指反通上举瞒漏迟虚谎受面取出交发下重书呈情预简报宣传告新抵走动交移退责分编通受]$',left):continue
            if mark=='报' and re.search('^(?:告|道|表|名|送|请|备|酬|刊|销)',right):continue
            if mark in ('听取','征求') and not re.match('(?:的)?(?:意见|建议)',right):continue
            if re.match(r'的(?:有关|工作|专门|派出|组成|法制|常务|办事|负责人|主任|法定|所属|职能|部门|指定|授权|委托|行政|代表|委员|下属|机构|主管|主要|内设|人事|有关部门|成员|会议|议案|决定|规定|要求|意见|批准)',right) and mark not in ('听取','征求'):continue
            if right and not re.match(r'^(?:[，、和或及与]$|[，、]|或者|和|与|以及|及|提出|办理|报送|报告|申请|提供|提交|反映|备案|起诉|提起|请求|移交|告知|通报|投诉|举报|说明|登记|领取|缴纳|批准|审议|审查|决定|审定|讨论|处理|确定|公布|执行|给予|予以|责令|组织|按照|根据|依法|负责|指定|会同|制定|作出|监督|统一|受理|审理|认定|核准|处理|调解|进行|协调|依照|签发|查处|授予|裁决|审判|追究|选举|表决|通过|任免|任命|推选|制定|批准|审查|对|在|将|就|为|[^，]{0,1}意见|建议)',right):continue
            if right.startswith('或者') and mark=='由' and not area:continue
            if area=='' and who in ('人民政府','有关部门','常务委员会','行政机关','主席团','主任会议') and len(right)<2:continue
            if mark=='向' and not re.match('提出|办理|报送|报告|申请|提供|提交|反映|备案|起诉|提起|请求|移交|告知|通报|投诉|举报|说明|登记|领取|缴纳|寻求|咨询|申诉|推荐',right):continue
            if mark in ('提交','委托','告知','通知','报送','移送','转交') and not left and not right:continue
            length=next((len(v) for v in ['提出申请','提起诉讼','提起行政诉讼','提起公诉','申请复议','申请仲裁','申请行政复议','的意见','的建议','提出','申请','提交','办理','备案','审议','审查','确定','负责','处理','批准','报告','组织','选举','决定','执行','依法','制定','起诉','予以','责令','监督','反映','通报','投诉','举报','意见','建议'] if right.startswith(v)),0)
            q=m[0]+right[:length]
            return ['明示程序对象和机关层级范围',q,[len(mark),len(area),len(who),length]]
def contact_render(tag,kind,quote):
    m=CONTACT_RE.match(quote)
    mark,area,org=m.groups()
    role=CONTACTS[mark]
    scope=CONTACT_REF.get(area,())
    cond='tier ∈ ['+', '.join('"'+v+'"' for v in scope)+']' if area else 'True'
    opposite='接收方' if role!='接收方' else '办理方'
    pos=scope[0] if scope else '本级'
    return f'''def participant_{tag} (applies sameMatter : Bool) (role tier body : String) : Bool :=
  decide (applies = true ∧ sameMatter = true ∧ role = "{role}" ∧ body = "{org}" ∧ {cond})
theorem rule_{tag} (a s : Bool) (r tier b : String) :
    participant_{tag} a s r tier b = true ↔
    a = true ∧ s = true ∧ r = "{role}" ∧ b = "{org}" ∧ {cond} := by
  simp [participant_{tag}]
example : participant_{tag} true true "{role}" "{pos}" "{org}" = true := by decide
example : participant_{tag} true true "{opposite}" "{pos}" "{org}" = false := by decide
example : participant_{tag} true true "{role}" "{pos}" "其他主体" = false := by decide
example : participant_{tag} false true "{role}" "{pos}" "{org}" = false := by decide'''

UNDERTAKING = {
    '应当':('明示应办分句的履行与缺失', '已履行本分句', '未履行本分句'),
    '必须':('明示必办分句的履行与缺失', '已履行本分句', '未履行本分句'),
    '不得':('明示禁止分句的触发与排除', '命中禁止事项', '未发生所禁行为'),
    '严禁':('明示严禁分句的触发与排除', '命中禁止事项', '未发生所禁行为'),
    '禁止':('禁止性分句的行为核对', '命中禁止事项', '未发生所禁行为'),
    '可以':('明示选择分句的行使与保留', '已选择此路径', '未选择此路径'),
    '有权':('明示权利分句的行使与保留', '已行使该权利', '未行使该权利'),
    '鼓励':('明示鼓励分句的参与记录', '落实鼓励事项', '未落实鼓励事项')}
UNDERTAKING_KINDS={v[0] for v in UNDERTAKING.values()}
KINDS.update(UNDERTAKING_KINDS)
UNDERTAKING_INTRO='''import Std

/- 仅核对所引分句中的一项行为。主体、事项、地域、期限、前置条件和其他限定先按完整条文核实。
   对同一对象和时段，some true 表示已查实该项事实，some false 表示已确认未发生，none 表示材料不足。
   适用前提欠缺或例外成立时不作判断。各项组合按所引文字整体判断，不拆成独立义务。
   选择权或鼓励事项的未行使不等于违反义务。结果不推定最终违法、免责或法律责任。 -/
namespace LocalLaw.Supplement

'''
UNDERTAKING_OP=re.compile('|'.join(UNDERTAKING))
UNDERTAKING_STOP=re.compile(r'应当|不得|禁止|有权|必须|严禁|可以|鼓励|但是|条件下|下列|除外|另有规定|情形之一|本条规定|规定的其他|之一的|经批准的|不适用|应予|责令|要求的|是指|且不|如有|否则|或者其他|以及其他|以下情形|包括|行为的|而未|不符合|未按照|未经|不按照|应由|依照前|是否|可以不|不得不|可能|易燃|急救|火灾|扑救|飞行|事故现场|演练|预案|警报|警卫|毒|血|危险|易爆|军|武|侦|反恐|安保|安防|监控|恐怖|防空|卫星|保密|安检|防范|防护|枪|刀具|警械|炸|防盗|治安|安全防|战备|救援|反间|网络|信息安全|攻击|入侵|系统安全|漏洞|设施安全|弹药|破坏|动物|遗传|卫生检|传染|感染|药|制剂|菌|种质|引种|生物|疫|病原|标本|样品|检验|消毒|隔离|繁育|种苗|医疗|临床|治疗|输血|采集|救治|急诊|手术|育种|基因|种植|养殖|实验|污染物处置|病害|有害生|防治|病虫|实验室|卫生技术|尸|化学|病媒|检测|杀灭|协议约定的|负责的|下列|按照有关规定的|\d{5}|[/:：*<>^#\[\]{}"\\|=\ue000-\uf8ff]')
def undertaking_parse(q):
    m=UNDERTAKING_OP.search(q)
    if not m:return
    who,op,act=q[:m.start()],m[0],q[m.end():]
    if not 3<=len(act)<=100 or len(who)>45:return
    from consequence_checks import SKIP,FILTER,EXTRA
    if any(x.search(q) for x in (SKIP,FILTER,EXTRA)) or UNDERTAKING_STOP.search(who+act):return
    if re.search(r'烟花|爆竹|消杀|血液|有害生物|除害|疫情|无害化|畜禽|饲养|医师|兽医|屠宰|标识牌|种业|育种|农作物种子|卫生防护|种子|防艾|疾病|放射|武器|战备|火工|防控|携带|有害物|公共安全|拍摄|反间|警务|禁运|证件检查|检查站|技防|身份查验|客户身份|查验身份|安全检查|设施配置|操作|应急|防止破坏|火工|助燃|辐射|网络|保卫|通信|用户身份|人员身份|涉案人员|公安机关.*(?:犯罪|调查|取证|侦查)|反洗钱|交易信息|防火|保安|消防|密码|信息基础设施|操作|战时|公安.*辨认|种畜|病畜|筛查|预防接种|人体器官|诊疗|器材|报警|应当责任方',q):return
    if re.search(r'法律|法规|[.0-9]|^第[一二三四五六七八九十百]+|^（[一二三四五六七八九十]+）|侵害|提出|致使|议案|依照|按照|^(?:从事|有|在|就|经|对|由|组织|指导|依据|发出|承担|协调|向|作为|未经|通过|加强|各类|凡|当|申请|允许|执行|建立|坚持|列入|设置|负责|不得|是|以|实施|可|建设|支持|认定|采取|履行|设立|报送|制止|协助|开展|推动|加快|行使|禁止|具有|办理)',who):return
    if re.search('征兵|系谱|防腐蚀|征召|狩猎|猎捕|食用农产品|开采作业|投抛|投掷|无人机|围猎|火攻|防渗|防挥发|查验|屏蔽|断开连|名录|逃逸|驯养|野生|生殖|菌|检验|害虫|病症|疫情|感染|防御|防护|食源|作物|培育|禁止性|防御|保密|涉密|烟火|突发事件',q):return
    if re.fullmatch('(?:(?:依法|立即|及时|严格|迅速|有效|积极|主动|分别|立即依法|先行|予以|应急|同时))*采取(?:有效|必要|相应|合理|适当|有关|相关|紧急|其他)?措施|严格保护|依法甄别|依法处理|按照规定|继续办理|加强管理|另行规定|明确管理|依法依规|进行登记|按时完成|履行职责|依法办理|予以处理|依法执行|限期完成|作出处理|立即处理|有关规定|依法落实|相应处理|予以确认',act):return
    if act.startswith(('、','被申请','责任方','其他','以及','根据','依照','依据','按照','结合','会同','经','的','和','本条例','采取下列','禁止','由','予以支持','尊重并','所在','由其','按照','有权','在规定','并','属于','向有关部门','是','负责','提出有关','及','作为','享有以下','因','基于','取得有关','严格按照','严格依照','随意在','自','利用下列','严格根据','先行取得','已经','事先征得','依法按照','依法经','考虑','以其','被','从其','凭','按照有关','采取措施','接受以下')):return
    if re.search(r'负责的|[一二三四五六七八九十百千万〇零0-9]+(?:个工作|个|工作)?(?:日|小时|年|月|天)内|(?:情形下|范围|以内|日起|之前|之中|之时|届满|情形|申请人|配偶|近亲属|关系人|在内|为限|为准|为主|条件下|的地点|期间|基础|环境下|流程|方法|处所|的单位|地点|所在地区|的原则|其他单位|的规定进行|的要求进行|的要求|的情况下|的原则|之一|当中|的范围|方面|以及|配套|^逐步|等部门|的基础上|、|……)$',act):return
    if act.startswith(('在','向','以','对','通过','为','把','将','就','待','按','由','于','凡','当','从','同','用','除','针对','依法向','严格执行','有关','关于','为本','依据')) and re.search(r'地点|下$|起$|处$|事项$|条件$|上午$|月底$|年底$|内$|达到$|时限$|时间$|方式$|日$|期限$|单位$|行为$|申请人$|承载$|导向$|范围$|区域$|地点$|部门$|以下$|标准$|原则$|依据$|任务$|情况$|需要$|制度$|许可$|规定$|方案$|渠道$|批准$|目标$|工作$|对象$|措施$|要求$|不同$|政府$|人员$|场所$|内容$|程序$|精神$|培训$|名义$|单位$|规定的|停止时|为基础|为目的|为条件|为前提|为重点|为依托|为目标|为核心',act):return
    if re.search('^(?:禁止|严禁)',op) and (who and not who.endswith(('地区','区域','本市','本省','本自治区','全市','区域内','本县','内','范围内','本州','一律','也')) or re.search('^(?:在|向|为|类|采用)|^.*(?:目录|清单|标[志识]|规定)$',act)):return
    if re.search(r'义务|认为|可能|取消|不再|除非|除.*之外|未履行|告知|不受|不予|无须|公布|不要求|有下|保障|不承担|督促|要求|属于|依法履行|情形|资格|监督|确实|未按|作出|明确|确保|确定|依法享有|规定|违反|如果|^由|^对|^依|^根据|(?:不|未|上|的|所|如|非|是|但|或|与|有|、|和|应|须|以|也|受|并非|其他|除|加强|已|划定|划为|设为|从事|设立|设置|为|制定|严格|任何|取消|擅自|限于|文件|关于|公布|其中|实行|落实|予以|采取|有关|明确|实施|执行|列入|确定|依法|协助|违反|使用|建设|实行|能够|造成|合理|提高|推进|设置|完善|国家|发表|需|责任|未经|必须|声明|享受|行使|引导|支持|包含|处理|发现|认为|开展|建立|一律|下列|加大|设定|规定|范围内的|依照|保护|措施|依据|允许|是否|示范|授权|没有|按照|发挥|采取|参与|积极)$',who):return
    if re.search(r'^(?:之|不再|不予|不按|的|在下列|有下列|以(?:下|及)|和|及|地|为主|并且|或|与|有|为|由$|将$|是|做出|区域|范围|准予|按规定$|按照规定$|按照国家|符合下列|在本条例|限于|情形|行为|设置的|经营的|要求的|事项|[（(][一二三四])|(?:的|的除外|条件|之一|等|为|以|与|和|及|，|或|也|期限内|时间内|程序|过程中|范围内|基础上|之日起|情况下|以后|之后|之时|必要时|期间|同时|之内|后|前|情形|时|区域内|、|起|按照|通过|根据|依照|但|未经批准|行为人|之|方式|原因|场所内|规定执行的|或者)$',act):return
    if op=='禁止' and re.search(r'^(?:性|区|标志|行为|令|目录|事项|类|名录|清单|限[制行])|^.*的(?:行为|规定|区域|活动|项目|事项|范围|场所|措施|物品|目录|标志|要求|制度)$',act):return
    if op in ('可以','有权') and re.search('^(?:导致|产生|直接影响|认定为|作为|证明|反映|预见|表明|显示|用于|分为|享受的)|可供|可能性',act):return
    if op=='鼓励' and who not in ('','本省','本市','本自治区','本州','本区','本县','国家','社会','省','政府','各级人民政府','县级以上人民政府'):return
    from scoped_acts import balanced
    if not balanced(who) or not balanced(act):return
    return who,op,act
def undertaking_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',src):
        if re.search('另有规定|不适用|除外|不受.*限制|是指|所称|情形之一|是否|下列|免于|以下|若未|未履行|不符合|违反|有下列|不得不|不应当|可以不|无需|未按照|应当而|或者不|未按|规定的除外',seg):continue
        for i,q in enumerate(re.split('[，,]',seg)):
            if not q or src.count(q)!=1 or not UNDERTAKING_OP.search(q):continue
            if i and not re.match(r'(?:应当|必须|不得|严禁|可以|有权|鼓励|禁止)',q):continue
            if i and re.search('列入|属于|认定为|有权要求|需要|未履行|未按|要求|明确|依据.*的规定|任何|判决|下列|按照.*的要求|履行.*的义务|督促|监督|认为|依法确定|委托|是否|禁止性|取消|适用|作为|在.*中规定|公告|发布|不再|含有|有.*之一|尚未|可以不|解释',seg.split(q)[0]):continue
            tail=seg.split(q,1)[1]
            if re.match('[，,](?:或者|或|方可|才能|以及|视为|否则|但|[并且还]?未|是指|情形|也可|除|另一|无需|不必|造成|影响|以致|导致|构成|属于|认定为|违反|视情|的|免予|可以不|给予|处以?|责令|由.*处罚)',tail):continue
            data=undertaking_parse(q)
            if not data:continue
            who,op,act=data
            return [UNDERTAKING[op][0],q,[len(who),len(op),len(act)]]
def undertaking_render(tag,kind,quote):
    who,op,act=undertaking_parse(quote)
    typ,yes,no=UNDERTAKING[op]
    assert kind==typ
    return f'''def assess_{tag} (inScope sameCase exceptionApplies : Bool)
    (facts : String → Option Bool) : Option String :=
  if inScope && sameCase && !exceptionApplies then
    (facts "{act}").map fun occurred => if occurred then "{yes}" else "{no}"
  else none
theorem rule_{tag} (s c e : Bool) (f : String → Option Bool) :
    assess_{tag} s c e f = some "{yes}" ↔
    s = true ∧ c = true ∧ e = false ∧ f "{act}" = some true := by
  cases h : f "{act}" with
  | none => simp [assess_{tag}, h]
  | some v => cases v <;> simp [assess_{tag}, h, and_assoc]
example : assess_{tag} true true false (fun _ => some true) = some "{yes}" := by decide
example : assess_{tag} true true false (fun _ => some false) = some "{no}" := by decide
example : assess_{tag} true true false (fun _ => none) = none := by decide
example : assess_{tag} true true true (fun _ => some true) = none := by decide
example : assess_{tag} true false false (fun _ => some true) = none := by decide'''

CLASS_SETS={
    '单位 个人':['单位和个人','单位或者个人','单位、个人','单位或个人','单位及个人'],
    '个人 单位':['个人和单位','个人或者单位','个人、单位','个人或单位'],
    '组织 个人':['组织和个人','组织或者个人','组织、个人','组织或个人','组织及个人'],
    '公民 法人 其他组织':['公民、法人和其他组织','公民、法人或者其他组织','公民、法人及其他组织','公民、法人、其他组织'],
    '公民 法人 非法人组织':['公民、法人和非法人组织','公民、法人或者非法人组织','公民、法人、非法人组织'],
    '法人 其他组织':['法人和其他组织','法人或者其他组织','法人、其他组织'],
    '法人 非法人组织':['法人和非法人组织','法人或者非法人组织','法人、非法人组织'],
    '企业 事业单位':['企业、事业单位','企业和事业单位','企业事业单位','企业、事业单位等单位'],
    '机关 团体 企业 事业单位':['机关、团体、企业事业单位','机关、团体、企业、事业单位','机关、团体、企业和事业单位','机关、团体、企业事业单位等单位'],
    '国家机关 企业 事业单位 社会团体':['国家机关、企业事业单位、社会团体','国家机关、企业、事业单位和社会团体','国家机关、企业事业单位和社会团体'],
    '村民委员会 居民委员会':['村民委员会、居民委员会','居民委员会、村民委员会','村民委员会和居民委员会','居民委员会和村民委员会','村民委员会或者居民委员会','居民委员会或者村民委员会','村委会、居委会','居委会、村委会'],
    '乡人民政府 镇人民政府 街道办事处':['乡镇人民政府、街道办事处','乡镇人民政府和街道办事处','乡（镇）人民政府、街道办事处','乡、镇人民政府和街道办事处','乡、镇人民政府、街道办事处','乡镇人民政府或者街道办事处','乡（镇）人民政府和街道办事处'],
    '乡人民政府 镇人民政府':['乡、镇人民政府','乡（镇）人民政府','乡镇人民政府','乡和镇人民政府'],
    '人民法院 人民检察院':['人民法院、人民检察院','人民法院和人民检察院','人民法院或者人民检察院','人民法院、人民检察院等机关'],
    '监察委员会 人民法院 人民检察院':['监察委员会、人民法院、人民检察院','监察委员会、人民法院和人民检察院'],
    '人民政府 人民法院 人民检察院':['人民政府、人民法院、人民检察院','人民政府、人民法院和人民检察院'],
    '人民政府 监察委员会 人民法院 人民检察院':['人民政府、监察委员会、人民法院、人民检察院','人民政府、监察委员会、人民法院和人民检察院'],
    '工会 共产主义青年团 妇女联合会':['工会、共产主义青年团、妇女联合会','工会、共青团、妇联','工会、共青团、妇女联合会','工会、共产主义青年团和妇女联合会'],
    '市人民政府 县人民政府':['市、县人民政府','市和县人民政府'],
    '市人民政府 县人民政府 区人民政府':['市、县（区）人民政府','市、县、区人民政府'],
    '市人民政府 县人民政府 县级市人民政府 区人民政府':['市、县（市、区）人民政府'],
    '县人民政府 县级市人民政府 区人民政府':['县（市、区）人民政府'],
    '市人民政府 区人民政府':['市、区人民政府','市和区人民政府'],
    '省人民政府 市人民政府 县人民政府':['省、市、县人民政府'],
    '常务委员会主任 常务委员会副主任 常务委员会秘书长 常务委员会委员':['常务委员会主任、副主任、秘书长、委员','常务委员会主任、副主任、秘书长和委员']}
CLASS_TABLE={s:labels.split() for labels,choices in CLASS_SETS.items() for s in choices}
CLASS_PATTERN=re.compile('|'.join(map(re.escape,sorted(CLASS_TABLE,key=len,reverse=True))))
CLASS_VERB={'应当':'应办事项','有权':'权利事项','可以':'可选事项','必须':'必办事项','不得':'禁止事项','禁止':'禁止事项','严禁':'禁止事项','鼓励':'鼓励事项','负责':'职责范围','享有':'享有事项','履行':'履行事项','承担':'承担事项','给予表彰':'表彰对象','给予奖励':'奖励对象','予以表彰':'表彰对象','予以奖励':'奖励对象'}
CLASS_KINDS={'地方分句所列主体与事项类别','按并列称谓核对人员和机关范围'}
KINDS.update(CLASS_KINDS)
CLASS_INTRO='''import Std

/- 仅判断一个人、单位或机关能否列入本条所摘的对象分支。按原文确定前后修饰语、资格、地域、层级和例外，
   将简称对应到下列规范称谓。所列类别可各自命中，未列出的对象另核。若为共同职责，匹配一方不代表各方已履职。
   摘录中的义务、许可、禁止、奖励仅用于区分该事项，具体行为、条件和后果须回到本条其余文字核实。 -/
namespace LocalLaw.Supplement

'''
def class_extract(seg):
    for m in CLASS_PATTERN.finditer(seg):
        s=m[0]
        names=CLASS_TABLE[s]
        before,after=seg[:m.start()],seg[m.end():]
        if re.search('(?:[副非下从本同上]级以上的?|企业的|个体工商户和|建筑施工|施工|承包|承办|生产经营|用人|用工|经营|有关行政|各该|责任|个人和|经营者和|相关的|行政执法|开发建设|负责|生产|管理|租赁|建设|实施|作业|服务|承运|所有|承租|行政|企事业|事业|医疗|监测|部门和|专门|该|公安|基层|市场|专业|从业|执法|审计|受聘|经营性|污染|运输|培训|派出|责任主体|部队|接收|社会|人民|群众|经济|单位和|集体|农村|企业|行业|基层群众性自治|非营利|人民团体和|以上的|违法|境外|主管|受托|乡镇|街道|劳动|环保|村民|所指的|不含|不包括|属于|以外|违反|禁止设立|排除|未经|禁止成立)$',before) and names[0] in ('单位','组织','个人'):continue
        if names[0] in ('单位','组织','个人') and not (not before or re.search('(?:[，、：:）]|的|任何|一切|有关|各|其他|所有|相关|对|给|向|允许|禁止|严禁|鼓励|支持|动员|组织|各类|相关|涉及|委托|要求|有权要求|帮助|引导|会同|以及|及|和)$',before)):continue
        if re.search('不包括|不适用|排除|除外|系指|不属于|不得由|以外|不含|所称|以下统称|另有规定',seg):continue
        if re.match('^(?:的?负责人|的?工作(?:部门|人员|机构)|的?组成|的?代表|办公室|的?主要|的?专门|的?所属|有关部门|有关负责人|主管|部门|代表|的?选举|的?办事机构|的?委员|的?职工|的?人员|所属|任免|的?成员|组成人员|以外|除外|之外|及其工作人员|负责的|负责[人制]|领导|的?派出|或者个人的|的?聘用|的?法定|专职|的?负责人员|的?应当|法定|的?雇员|的?管理人员|的?职权|的?职责|的?代理人|的?管辖|的?书记|主任|副主任|的?职务|的?职责|其他成员|的?组建|的?主管|的?实际|和个人的|机关|设立的|以上|的?职能)',after):continue
        if re.search('社会团体和其他|其他法人或|有关单位或|个人以外|公民[及和]$|社会团体、社会$|[^，、和及或（）]非法$|村民小组和$|县级$|非$|每一个$|股份合作$|股份制$|市场经营$|党政$|的组织和$|只有$|行政执法机关的$|事业$|申请设立$|任命$|乡镇$|特定的$|检察机关以外$|有关组织$|不得以$|同意$|仅限$|特定$|草案$|各部门$|住房城乡建设$|公民个人和$|禁止任何人以$',before):continue
        pre=re.search(r'(禁止|严禁|鼓励)(任何|所有|一切|各类|有关)?$',before)
        post=re.match(r'(，?)(?:都|也|均|还|依法|分别|，依法|，均)?(应当|有权|必须|不得|可以|享有|承担|履行|负责(?!人|制|的)|给予表彰|予以表彰|给予奖励|予以奖励)',after)
        if post and not pre:
            q=s+post[0]
            return q,s,CLASS_VERB[post[2]]
        if pre and not post:
            return pre[0]+s,s,CLASS_VERB[pre[1]]
        if re.search('的|以|[一-龥]单位和个人',after[:1]):continue
        if not re.match('^(?:[，、。；;：:]|和|或|以及|等|及其|依法|$|共同|联合|在|对|有义务|应|要|按照|根据|开展|建立|参与|发现|协助|组织|提供|落实|主管|分别|实施|加强|履行|支持|指导|实行|保证|处理|执行|主管|依照|享受|办理|提出|受理|检查|审理|进行|维护|做好|配合|决定|负责|制定|调查|制止|报告|需要|因|查处|依|管理|批准|和其他|与|有权|违反|自|作出|参加|缴纳|经|从事|无权|依|通过|处理|实行|报告|有|将|未)',after):continue
        return s,s,'原文并列范围'
def class_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',src):
        z=class_extract(seg)
        if not z:continue
        q,s,role=z
        if src.count(q)!=1:continue
        return ['地方分句所列主体与事项类别' if role!='原文并列范围' else '按并列称谓核对人员和机关范围',q,[len(CLASS_TABLE[s]),len(s),len(q)]]
def class_render(tag,kind,quote):
    q,s,role=class_extract(quote)
    assert q==quote and (kind=='地方分句所列主体与事项类别')==(role!='原文并列范围')
    names=CLASS_TABLE[s]
    xs='['+', '.join('"'+n+'"' for n in names)+']'
    return f'''def participants_{tag} : List String := {xs}
def inClass_{tag} (sameProvision qualifiersMet excluded : Bool) (category : String) : Bool :=
  sameProvision && qualifiersMet && !excluded && decide (category ∈ participants_{tag})
def roleFor_{tag} (p q e : Bool) (cat : String) : Option String :=
  if inClass_{tag} p q e cat then some "{role}" else none
theorem rule_{tag} (p q e : Bool) (cat : String) :
    roleFor_{tag} p q e cat = some "{role}" ↔
    p = true ∧ q = true ∧ e = false ∧ cat ∈ participants_{tag} := by
  simp [roleFor_{tag}, inClass_{tag}, and_assoc]
example : roleFor_{tag} true true false "{names[0]}" = some "{role}" := by decide
example : roleFor_{tag} true true false "{names[-1]}" = some "{role}" := by decide
example : roleFor_{tag} true true false "未列入的其他类别" = none := by decide
example : roleFor_{tag} true false false "{names[0]}" = none := by decide
example : roleFor_{tag} true true true "{names[0]}" = none := by decide'''

LOCAL_TIERS={'县级以上':'县级以上地方机关的种类和层级','同级':'同级机关与参照层级的匹配','上一级':'上一级机关与直接上级的匹配','本级':'本级机关与本地层级的匹配'}
LOCAL_TIER_KINDS=set(LOCAL_TIERS.values())
KINDS.update(LOCAL_TIER_KINDS)
LOCAL_TIER_INTRO='''import Std

/- 按原文核对机关种类及其在地方层级中的位置，核对一个必要条件。主体在分句中的角色、权限事项、辖区和限定范围另核。
   只在已查清的地方建制内，县级含旗县，地级含自治州，省级含自治区和直辖市。具体市和区的行政级别须另核。
   本级、同级以原条所指参照机关为准。上一级取已核实的直属关系，省直管等情形不按固定级差计算。
   不据此推断某机关独立享有完整权限，未匹配也不排除其他条款。 -/
namespace LocalLaw.Supplement

'''
LOCAL_TIER_HEAD=re.compile(r'((?:旗)?县级以上(?:地方)?(?:各级)?|本级|同级|上一级)((?:地方)?人民代表大会常务委员会|人民代表大会常委会|人民代表大会|人大常委会|人民检察院|监察委员会|人民法院|(?:人民政府)?(?:有关主管部门|有关部门|公安机关(?:交通管理部门)?|财政部门|司法行政部门|民政部门|市场监督管理部门|审计机关|教育督导委员会|[一-龥]{1,12}?(?:行政主管部门|行政管理部门|监督管理部门|主管部门|行政部门|管理机构|主管机构|管理部门|主管机关|执法部门|监督机构|工作委员会|工作机构))|人民政府)')
def local_tier_parts(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    if any(z.search(q) for z in (SKIP,FILTER,EXTRA)):return
    m=LOCAL_TIER_HEAD.fullmatch(q)
    if not m:return
    level,office=m.groups()
    if '县级' in level:level='县级以上'
    dept=office.removeprefix('人民政府')
    if re.search('参加|报告|经由|应当|其他|本级|同级|有关单位|会同|应急|政府|委托|或者|上级|依法|批准|机关的|行政机关的|设立|按照|涉及|确定|负责|授权|组织|由|下级|领导|和其他|制定|提出|必要|指定|在|设置|所属|以上|作出|下设|指导|检验|检疫|防疫|应|兵役|主管部门的|有关的|武装|检验|相关的|监测|血液|传染|疾病|防空|军事|卫生防疫|枪|军|监察机构的|及其|生物|认定|有关工作|按照|安排|推动|明确|批准|中负责|协同|同|部门的|和有关|的|分别|规划和建设|该|所辖|级别|及有关|牵头|交由|登记|转交|报送|提出|对|依法|要求|后|处理|派出|向|将|通知|规定|根据|从事',dept):return
    if dept.startswith(('或','与','和','其','委托','由','主管部门','行政管理部门','行政主管部门','管理部门')) and not office.startswith('人民政府'):return
    return level,office
def local_tier_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',body):
        if re.search('《[^》]*(?:县级以上|本级|同级|上一级)|不包括|除外|不适用',seg):continue
        for m in LOCAL_TIER_HEAD.finditer(seg):
            q=m[0]
            if body.count(q)!=1:continue
            tail=seg[m.end():]
            if not re.match(r'^(?:$|[，、]|参加|和|或者|以及|及其|等|依法|组织|负责|会同|按照|规定|承担|制定|指定|设立|成立|向|委托|交办|报送|批准|审议|审查|处理|执行|进行|根据|作出|主管|具有|实施|监督|有权|保障|加强|主办|建立|统筹|统一|任免|任命|决定|召集|选举|提出|应当|必须|可以|不得|受理|予以|依照|对|在|将|认定|安排|及时|给予|定期|采取|下达|管理|要|研究|审定|开展|通过|依照|负责|编制|备案|协调|责令|履行|直接|公布|报告|提交|责成|派出|指导|分别|审计|调查|检查|所属|分管|办理|确定|批准|或者|为|查处|确认|的)',tail):continue
            if tail.startswith(('负责人','负责的','所属的','选举委员会','组成人员','的有关部门','的业务主管','的负责人','的派出','的工作机构','的职能','的主管','的其他','的有关主管','的专门','及其工作人员','及其主要','主管部门','组织部门','管理部门','的组成人员','会议','负责此','负责该')):continue
            v=local_tier_parts(q)
            if v:return [LOCAL_TIERS[v[0]],q,[len(m[1]),len(m[2])]]
def local_tier_render(tag,kind,quote):
    level,office=local_tier_parts(quote)
    assert LOCAL_TIERS[level]==kind
    if level=='县级以上':
        pred='tier ∈ ["县级", "地级", "省级"]'
        good,bad='县级','乡级'
    elif level=='上一级':
        pred='directSuperior = some tier'
        good,bad='地级','县级'
    else:
        pred='tier = reference'
        good,bad='县级','地级'
    ref='reference' if level in ('同级','本级') else '_reference'
    parent='directSuperior' if level=='上一级' else '_directSuperior'
    return f'''def tierCheck_{tag} (localMatter jurisdiction : Bool)
    (body tier {ref} : String) ({parent} : Option String) : Bool :=
  decide (localMatter = true ∧ jurisdiction = true ∧ body = "{office}" ∧ {pred})
theorem rule_{tag} (m j : Bool) (o tier reference : String) (directSuperior : Option String) :
    tierCheck_{tag} m j o tier reference directSuperior = true ↔
    m = true ∧ j = true ∧ o = "{office}" ∧ {pred} := by
  simp [tierCheck_{tag}]
example : tierCheck_{tag} true true "{office}" "{good}" "县级" (some "地级") = true := by decide
example : tierCheck_{tag} true true "{office}" "{bad}" "县级" (some "地级") = false := by decide
example : tierCheck_{tag} true true "其他机关" "{good}" "县级" (some "地级") = false := by decide
example : tierCheck_{tag} true false "{office}" "{good}" "县级" (some "地级") = false := by decide'''

TRACE_QUALIFIERS={
    '依法':['法律依据'],'依法及时':['法律依据','及时'],'及时依法':['法律依据','及时'],
    '及时':['及时'],'立即':['立即'],'定期':['定期'],'及时向社会':['及时','面向社会'],
    '依法向社会':['法律依据','面向社会'],'向社会':['面向社会'],
    '如实':['真实'],'及时如实':['及时','真实'],'主动':['主动'],
    '书面':['书面形式'],'以书面形式':['书面形式'],'依法公开':['法律依据','公开'],
    '公开':['公开'],'事先':['在相应事项之前'],'提前':['在相应事项之前'],
    '按期':['在指定期限内'],'按时':['在指定时间内'],'按照规定':['符合指定规定'],
    '按规定':['符合指定规定'],'按照法定程序':['遵循法定程序'],'严格按照规定':['符合指定规定'],
    '按照有关规定':['符合指定规定'],'按照国家有关规定':['符合国家有关规定'],
    '按照国家规定':['符合国家规定'],'依照有关规定':['符合指定规定'],
    '依照法定程序':['遵循法定程序'],'按照各自职责':['属于本方职责'],
    '按照职责分工':['属于本方职责'],'在各自职责范围内':['属于本方职责'],
    '分别':['分别办理'],'统一':['统一办理'],'免费':['不收费'],'无偿':['无偿']}
TRACE_ACTIONS='公开 公示 披露 发布 公布 通知 告知 报告 报送 通报 说明 反馈 提供 报批 备案 公告 提出 抄送 提交 听取 受理 审理 审批 申报 申请 审查 办理 核准 确认 批准 签订 签署 制定 颁发 编制 制发 组织开展 检查 监督检查 监督管理 督促 指导 协调 协助 管理 处理 处置 调查 处罚 查处 追究 给予 赔偿 补偿 支付 发放 拨付 缴纳 支持 保障 保护 承担 维护 接受 参加 记录 登记 记载 保存 建档 建立 完善 实行 更新 汇总 统计 报备 组织 实施 清理 研究 作出 决定 核实 核查 评估 评价 评审 征求 说明 解答 投诉 举报 推荐 收集 提醒 送达 履行 选举 表决 行使 取得 享有 公布 参与 开展 协商 订立 督办 改正 移送 限制 拒绝 传达 选任 答复 确定 确保 组织实施 提交审议 执行 报送备案 审核'.split()
TRACE_KINDS={'地方程序中的时间与方式要求','地方分句中的行为和依据核对'}
KINDS.update(TRACE_KINDS)
TRACE_RE=re.compile('('+'|'.join(map(re.escape,sorted(TRACE_QUALIFIERS,key=len,reverse=True)))+')('+'|'.join(sorted(set(TRACE_ACTIONS),key=len,reverse=True))+')')
TRACE_INTRO='''import Std

/- 核对所引动作是否有同一事项的事实记录以及相应时间、形式、费用或依据记录。仅翻译动作的限定部分。
   主体、完整对象、义务或许可性质、适用条件和例外须按原文确认。各角色的事实记录不得混用。
   及时、立即和定期须按情境分别核定，不假定天数。依法办理的依据须另核。
   记录取 some true（经核实）、some false（核实不符）或 none（待查）。结果不裁断违法或责任。 -/
namespace LocalLaw.Supplement

'''
def trace_parse(q):
    m=TRACE_RE.fullmatch(q)
    if not m:return
    qual,op=m.groups()
    if qual in ('统一','公开','分别','定期','免费','无偿','书面') and op in ('管理','保护','监督管理','监督检查','处理','组织','实施','指导','保存','参与','公开','承担','协商','确认','受理','申请','审议','评价','审查','调查','整理','组织实施','组织开展'):return
    if op=='拒绝' or (qual in ('依法','按照规定','按规定','按照国家有关规定') and op in ('给予','指导','作出','承担','支持','保护','保障','组织','参与','履行','享有','取得','办理','管理','参加','开展','确定','实施','接受','提出','行使','提供','建立','协调','组织开展','组织实施','处理','维护','追究')):return
    if qual in ('统一','公开','分别') and op not in ('发布','公布','审批','审理','报送','登记','办理','报告','受理','组织实施','表决','选举','签订','审查','审核','答复','反馈','送达','公示','评审','核准','编制','制定','处理','征求','订立'):return
    if op in ('给予','作出','取得','履行','享有','组织','承担','指导','建立','组织开展','提出','参加','维护','开展','实施','接受','协调','保障','确定','参与','支持','保护','确保','行使','研究','制定','提供') and qual not in ('及时','立即','定期','无偿','免费','主动','及时向社会','依法向社会','向社会','如实','书面','以书面形式','事先','提前','依法公开','及时如实'):return
    return qual,op
def trace_select(text):
    from consequence_checks import SKIP,EXTRA,FILTER
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',src):
        for m in TRACE_RE.finditer(seg):
            q=m[0]
            if src.count(q)!=1 or any(p.search(q) for p in (SKIP,EXTRA,FILTER)):continue
            z=trace_parse(q)
            if not z:continue
            before,after=seg[:m.start()],seg[m.end():]
            if re.search('不属于|不再|未及时|未立即|未定期|不及时|未依法|拒不|未按照|不按照|是否|无须|无需|违法|违反|违反规定|不应当|不必|不能|无法|未能|没有|不履行|不得|严禁|禁止|不得不|应当而|不予|不符合|不按规定|未按规定|未履行|擅自|不需要|未在|不具备|不依照|免予|未经|前款规定以外|未依照|可不|没有按照|无权|应否|不严格|未实行|(?:不|未|无|免|非|没|未予|尚未|未经|不能|即未|没有|未予以|未曾|未作|尚不|且未|未按|作出|不得以|没有按|督促其|有权要求|禁止|未能|无法|决定不|未及时|未立即|按|规定的|指|实行|建立|健全|从事|开展|完善|推行|实行对|推进|是否|作为|要求|保障|及时性|不能够|未能在|按照|之一的|被|因|对)$',before):continue
            if re.match('^(?:与|的|制度|机构|机关|单位|工作|体系|部门|范围|活动|条件|责任|人员|情况|信息系统|机制|办法|程序|方式|要求|规则|实施办法|平台|费用|内容|名册|材料清单|权|能力|人[（、，的]|员|对象|期限|标准|工作机制|程序|场所|区域|中心|场地|处理结果的|组织的|行为的|意见的|事项的|证书的|机关的|登记证|规定的|后|时|前|之日|记录的|完毕的|义务|文书|所需|以外|除外|制[度订]|制$|是指|；|有下列|者|登记机关|情况|设施|方案|程序|簿|证|书[，。]|单[，。]|档案制度|通知书|管理部门|决定书|计划|资格|义务人|事项清单|诉讼|、[^，]{0,8}的情况)',after):continue
            if re.search('不得|除外|不符合|违反|之一的|依法应当|不履行|未按照|属于|不予|未经|拒不|未依法|情形的|处理的|应当依法.*的，',after[:38]):continue
            if re.search('(?:的|之一|情形|情况|理由|依据|除外|规定的|行为|情形之一|事项的|活动的|而未|构成犯罪的)$',seg):continue
            if q.startswith(('公开','定期','统一','分别','书面','无偿','免费')) and not re.search('应当|应|须|，$|可以|必须|负责|依法|及时|组织|向.*社会|^$|并$|实行|要求',before):continue
            if not before and not after:continue
            if z[1] in ('提出','给予','制定','组织','建立','提供','研究','作出','保护','实施','开展','参加','取得','维护','保障','确定','接受','协调','组织开展') and not after:continue
            kind='地方分句中的行为和依据核对' if re.search('规定|法|职责',z[0]) else '地方程序中的时间与方式要求'
            return [kind,q,[len(z[0]),len(z[1]),len(TRACE_QUALIFIERS[z[0]])]]
def trace_render(tag,kind,quote):
    qualifier,act=trace_parse(quote)
    labels=TRACE_QUALIFIERS[qualifier]
    candidates='['+', '.join('"'+x+'"' for x in labels)+']'
    return f'''def criteria_{tag} : List String := {candidates}
def meets_{tag} (applicable sameCase : Bool)
    (events : String → Option Bool) (reviews : String → String → Option Bool) : Bool :=
  applicable && sameCase && events "{act}" == some true &&
    (criteria_{tag}.all fun key => reviews "{act}" key == some true)
theorem rule_{tag} (a s : Bool) (e : String → Option Bool) (r : String → String → Option Bool) :
    meets_{tag} a s e r = true ↔ a = true ∧ s = true ∧ e "{act}" = some true ∧
    ∀ k ∈ criteria_{tag}, r "{act}" k = some true := by
  simp [meets_{tag}, List.all_eq_true, and_assoc]
example : meets_{tag} true true (fun _ => some true) (fun _ _ => some true) = true := by decide
example : meets_{tag} true true (fun _ => none) (fun _ _ => some true) = false := by decide
example : meets_{tag} true true (fun _ => some true) (fun _ k => some (k != "{labels[0]}")) = false := by decide
example : meets_{tag} true true (fun _ => some true) (fun _ k => if k == "{labels[-1]}" then none else some true) = false := by decide
example : meets_{tag} true false (fun _ => some true) (fun _ _ => some true) = false := by decide'''

SEAT_ROLES={
 '人民代表大会':['常务委员会代表工作机构','常委会代表工作机构','常务委员会办公厅','常委会办公厅','常务委员会代表资格审查委员会','常委会代表资格审查委员会','常务委员会组成人员','常务委员会主任会议','常务委员会主任','常务委员会副主任','常务委员会秘书长','常务委员会委员','常务委员会各工作机构','常务委员会工作机构','常务委员会','常委会组成人员','常委会主任会议','常委会','各专门委员会组成人员','专门委员会组成人员','各专门委员会','专门委员会','主席团成员','主席团','主席','副主席','代表候选人','代表'],
 '人民政府':['主要负责人','负责人','行政首长','组成人员','工作人员','有关部门','有关主管部门','各部门','办公厅','办公室','教育行政部门','卫生行政部门','卫生健康主管部门','自然资源主管部门','药品监督管理部门','农业农村主管部门','科学技术行政部门','人力资源和社会保障部门','退役军人事务部门','财政部门','公安机关','司法行政部门','林业主管部门','民政部门','审计机关','生态环境主管部门','交通运输主管部门','应急管理部门','市场监督管理部门','建设行政主管部门'],
 '人民法院':['院长','副院长','审判委员会委员','负责人','工作人员'],
 '人民检察院':['检察长','副检察长','检察委员会委员','负责人','工作人员'],
 '监察委员会':['主任','副主任','委员','负责人','工作人员']}
SEAT_NAMES={'人大':'人民代表大会','政府':'人民政府'}
SEAT_SCOPE=['所在地县级','县级以上地方各级','县级以上地方','县级以上各级','县级以上','县级','县','市','区','本区','本县','本市','本省','省','自治区','本自治区','自治州','自治县','州','乡镇','乡（镇）','乡、镇','乡','镇','民族乡','各级','地方各级','同级','本级','上一级','当地','所在地','旗县级','旗县','设区的市','设区的市级']
SEAT_PATTERN=re.compile('('+'|'.join(map(re.escape,sorted(SEAT_SCOPE,key=len,reverse=True)))+')('+'|'.join(list(SEAT_ROLES)+list(SEAT_NAMES))+')')
SEAT_KINDS={'地方机关的辖区与机构类别','本地机关的归属和特定职务','县级以上机关的属地与职能'}
KINDS.update(SEAT_KINDS)
SEAT_INTRO='''import Std

/- 只判定候选是否属于引文中这一类机关或人员。以已经核定的本地建制、所指地域及上下文为前提。
   依次核对组织、职务或内部机构、建制。无职务时对象是机关自身。各级逐级核对，市、区不预设行政级别。
   local 表示辖区及任职或隶属关系已核实。同级、本级等相对关系按原条指定参照系核定。
   县级以上在本地建制内含县、地、省三级，按实有级别传入。只判定地方条文中这一分支，不确认完整权限、适用或义务。 -/
namespace LocalLaw.Supplement

'''
def seat_parts(q):
    m=SEAT_PATTERN.match(q)
    if not m:return
    scope,org=m.groups()
    org=SEAT_NAMES.get(org,org)
    tail=q[m.end():].removeprefix('的')
    if tail not in SEAT_ROLES[org] and tail:return
    if not tail and q.endswith('的'):return
    if scope.startswith('县级以上'):
        scopes=['县级','地级','省级']
    elif scope in ('乡（镇）','乡、镇','乡镇'):
        scopes=['乡','镇']
    elif scope in ('各级','地方各级'):
        scopes=['乡级','县级','地级','省级']
    else:scopes=[{'本省':'省','本县':'县','本区':'区','本市':'市','本自治区':'自治区','所在地县级':'县级','设区的市级':'设区的市'}.get(scope,scope)]
    label='县级以上机关的属地与职能' if scope.startswith('县级以上') else '本地机关的归属和特定职务' if tail else '地方机关的辖区与机构类别'
    return label,org,tail or '机关本身',scopes
def seat_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for x in SEAT_PATTERN.finditer(src):
        l=src[:x.start()];r=src[x.end():]
        if l.rfind('《')>l.rfind('》') or re.search(r'(县级以上的|自治|民族|特别行政|设区的|县级以上|省级|县级|县级以上地方|县级以上地方各级|县级以下|本|直辖|设区|地级|街道|直管|地|城区|、|和|或者|或|与|以及|乡|同|上|省|市|区|州|县|旗|乡（镇）|各|镇|以上|下|不设区的|级|上一级|一级|一个|每一|每个|所在|副|地区|辖|国的|直辖市的|新区|特区|开发|人民代表大会及|第.{1,4}届)$',l):continue
        if x[2]=='人大' and not r.startswith(('常委会','代表','主席团','专门委员会','主席','副主席')):continue
        agency=SEAT_NAMES.get(x[2],x[2])
        dept=next((t for t in sorted(SEAT_ROLES[agency],key=len,reverse=True) if r.removeprefix('的').startswith(t)),'')
        q=x[0]+('的' if dept and r.startswith('的') else '')+dept
        right=src[x.start()+len(q):]
        if not dept and not re.match(r'^(?:应当|统筹|加强|负责|可以|应|依法|有权|决定|组织|制定|建立|设立|实施|领导|派出|采取|批准|核准|同意|确定|规定|指定|公布|备案|监督|任免|任命|审议|选举|通过|召开|举行|开会|召集|及其|每届|听取|闭会|开幕|根据|按照|由|设|是|实行|对|向|将|为|依照|在|办理|审查|提供|授予|就|中|管理|编制|保障|推进|坚持|接到|批准|作出|委托|指导|及有关|和有关|和其他|会同|统一|分别|，|。|；|、|：|$)',right):continue
        if dept and re.match('^(?:代表工作|代表资格|候选人|资格审查委员会|会议|团|会|主任|委员|组成人员|人选|办公室|组|工作机构|局|职务|小组|职权|选举法|法》|制|名额)',right):continue
        if src.count(q)!=1 or any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        k,org,role,scopes=seat_parts(q)
        return [k,q,[len(org),len(role),len(scopes)]]
def seat_render(tag,kind,quote):
    k,org,role,scopes=seat_parts(quote)
    assert k==kind
    levels='['+', '.join(f'"{t}"' for t in scopes)+']'
    cond=f'withinArea = true ∧ body = "{org}" ∧ seat = "{role}" ∧ level ∈ {levels}'
    return f'''def jurisdiction_{tag} (withinArea : Bool) (body seat level : String) : Bool :=
  decide ({cond})
theorem rule_{tag} (withinArea : Bool) (body seat level : String) :
    jurisdiction_{tag} withinArea body seat level = true ↔ {cond} := by
  simp [jurisdiction_{tag}]
example : jurisdiction_{tag} true "{org}" "{role}" "{scopes[0]}" = true := by decide
example : jurisdiction_{tag} true "{org}" "{role}" "其他层级" = false := by decide
example : jurisdiction_{tag} true "{org}" "其他职务" "{scopes[0]}" = false := by decide
example : jurisdiction_{tag} false "{org}" "{role}" "{scopes[0]}" = false := by decide'''

PAIR_SET='鼓励和支持 鼓励、支持 支持和鼓励 鼓励和引导 支持和引导 组织、支持和参与 支持和保障 保障和维护 建立和完善 建立和健全 建立和落实 制定和实施 指导和监督 指导、监督 监督和指导 监督和检查 组织和协调 审查和批准 审议和通过 表彰和奖励 表彰、奖励 奖励和保护 教育和保护 保护和管理 建设和管理 研究和利用 管理和使用 保护和利用 宣传和教育 宣传、教育 调查和处理 维护和管理 监督和管理 服务和管理 公开、公平、公正 公开、公正、公平 公开、公正 公平、公正 公开、透明 公开透明 真实、准确、完整 真实、完整 及时、准确 真实、准确 真实、合法 合法有效 依法、自愿 平等、自愿 公平、合理 真实有效 伪造或者冒用 伪造或者变造 转让或者出租 转让或者出借 出租或者出借 伪造或变造 出租或出借 征收或者征用'.split()
PAIR_MARK=re.compile('|'.join(sorted(PAIR_SET,key=len,reverse=True)))
PAIR_CHECK_KINDS={'同一事项的多项并列要求','明示备选行为的分支判定'}
KINDS.update(PAIR_CHECK_KINDS)
PAIR_CHECK_INTRO='''import Std

/- 并列用语的局部翻译。只检验同一对象、同一事项下，摘录的方面是否均有记录，或是否出现明列的任一备选行为。
   并列检验不要求同一人完成所有工作。倡导和支持仍然是倡导和支持，仅核对内容，不推定强制效力。
   事实与适用条件、义务主体、否定或禁止的效果均须另查。记录缺失不等于事实不成立。 -/
namespace LocalLaw.Supplement

'''
def pair_check_terms(q):
    items=re.split('或者|或|和|、',q)
    if len(items)==1:items=[q[:2],q[2:]]
    return items,'或' in q
def pair_check_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in PAIR_MARK.finditer(src):
        q=m[0];l=src[:m.start()];r=src[m.end():]
        if src.count(q)!=1 or l.rfind('《')>l.rfind('》'):continue
        if re.search('监测|防范|安防|爆炸|武器|枪支|病原|武装|攻防|生物|制毒|毒品|军用|战斗|军事|疫苗|技术操作|实验|检疫|血液|疫情|传染|病毒|防疫|育种',l[-14:]+r[:14]):continue
        if re.search('(?:未|不|非|无需|没有|禁止|免于|无需再|是否|不得|不能|不应|不再|未能|未予|未予以|没有给予|拒绝|不得予以|拒不|不予)$',l) and '或' not in q:continue
        if re.match('(?:员|站|所|局|处|机关|机构|部门|委员会|办公室|者|人|区|单位|团体|公司|法|体制|制度|体系|办法|条例|规定|规范|权限|职责|责任|形式|名义|程序|或|和|、|以及|等|性|费|用|日|证书|机制|能力|中心|等级|支持|主管|工作部门|行政|组织|规则)',r):continue
        if re.search('(?:或|或者|、|以及|和|不动产|产业|信息公|组织机构|群众性|农村集体经济|社会|群团|经济|人事|党|交易|涉及|涉外)$',l):continue
        if any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        items,alt=pair_check_terms(q)
        return ['明示备选行为的分支判定' if alt else '同一事项的多项并列要求',q,[len(items),int(alt)]]
def pair_check_render(tag,kind,quote):
    items,alt=pair_check_terms(quote)
    expr=(' ∨ ' if alt else ' ∧ ').join(f'seen "{x}" = some true' for x in items)
    only='true' if alt else 'false'
    return f'''def combined_{tag} (sameMatter : Bool) (seen : String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ ({expr}))
theorem rule_{tag} (a : Bool) (seen : String → Option Bool) :
    combined_{tag} a seen = true ↔ a = true ∧ ({expr}) := by simp [combined_{tag}]
example : combined_{tag} true (fun _ => some true) = true := by decide
example : combined_{tag} true (fun _ => some false) = false := by decide
example : combined_{tag} true (fun s => if s == "{items[0]}" then some true else none) = {only} := by decide
example : combined_{tag} false (fun _ => some true) = false := by decide'''

ACTOR_CODES={
 '履行义务':'应当 必须 均应当 都应当 均须',
 '禁止行为':'不得 不应当',
 '选择权限':'可以 有权 有权依法 可依法',
 '法定职责':'负责 负有 承担'}
ACTOR_OP={s:k for k,v in ACTOR_CODES.items() for s in v.split()}
ACTOR_NOUN='有关部门 相关部门 行业主管部门 行业主管机关 主管部门 主管机关 有关主管部门 有关行政主管部门 其他有关部门 有关行政部门 行政机关 行政执法机关 行政执法人员 国家机关 国家工作人员 国家机关工作人员 公安机关 司法机关 执法部门 公安部门 人民法院 人民检察院 所在单位 工作单位 用人单位 本单位 责任单位 相关单位 有关单位 企事业单位 事业单位 企业事业单位 企业 经营者 生产者 经营单位 建设单位 管理单位 施工单位 运营单位 使用单位 设计单位 产权单位 运输单位 运输企业 经营企业 生产企业 学校 高等学校 普通高等学校 中小学校 职业学校 中等学校 各级各类学校 各类学校 教育机构 医疗机构 医疗卫生机构 卫生机构 卫生行政部门 疾病预防控制机构 社会组织 基层组织 基层群众性自治组织 村民委员会 居民委员会 业主委员会 工会 妇女联合会 红十字会 社会团体 新闻媒体 大众传播媒介 新闻单位 经营管理单位 物业服务企业 物业服务人 管理机构 监督机构 服务机构 领导机构 组织机构 工作机构 有关机构 专门机构 主管机构 其所在单位 申请人 当事人 法定代表人 主要负责人 工作人员 医务人员 从业人员 专业技术人员 劳动者 职工 业主 个人 公民 每个公民 任何公民 组织 机关 部门 人员 代表 人民代表大会代表 常务委员会 常务委员会组成人员 人民代表大会常务委员会 人民代表大会 专门委员会 主任会议 主席团 政府 人民政府 各级人民政府 县级人民政府 县级以上人民政府 县级以上地方人民政府 乡镇人民政府 乡（镇）人民政府 省人民政府 市人民政府 区人民政府 自治区人民政府 街道办事处 监管部门 有关组织 人民团体 单位 机构 其他组织'.split()
ACTOR_EVENT='按照规定 按照有关规定 依照法律 按照 依照 依据 根据 依法 结合 及时 立即 定期 事先 如实 主动 积极 严格 共同 分别 直接 统一 免费 无偿 优先 采取 进行 组织实施 组织开展 组织 负责 制定 参加 参与 开展 实行 遵守 符合 履行 完成 执行 加强 建立健全 建立 健全 设置 设立 保障 保护 提供 接受 配合 协助 支持 给予 予以 具备 取得 办理 申请 制止 查处 拒绝 擅自 公开 公布 记录 登记 保存 报告 编制 调查 指导 监督管理 监督检查 监督 督促 协调 协商 推进 承担 维护 做好 纳入 通知 禁止 收取 使用 落实 开办 加大 提出 作出 听取 制作 印制 采购 购买 提供 决定 选举 开会 举行 处理 认定 推荐 享受 享有 评估 配备 安排 选派 支付 出具 加入 参加 委托 授权 转让 批准 制止 审查 审核 帮助 管理 领取 考核 宣传 检查 组织实施 采取措施 实施 给予 赔偿 从事'.split()
ACTOR_MARK=re.compile('('+'|'.join(sorted(set(ACTOR_NOUN),key=len,reverse=True))+')('+'|'.join(sorted(ACTOR_OP,key=len,reverse=True))+')('+'|'.join(sorted(set(ACTOR_EVENT),key=len,reverse=True))+')?')
ACTOR_LOCAL_KINDS={'条文主体的义务与禁止类型','条文主体的权限与职责类型'}
KINDS.update(ACTOR_LOCAL_KINDS)
ACTOR_LOCAL_INTRO='''import Std

/- 部分翻译，仅区分所摘谓语对特定主体的规范性质。scope 要求满足原文全部前置条件，含地区、具体主体、行为对象、修饰语和例外。
   role 由外部判定是否为引文所列动作或方式的对应主体，不能以局部称谓放宽资格。缺少本分支前提返回 none。
   选择权限不产生必须实施的结论，职责分工也不直接决定个案行为合法性。没有判定实际履行、处罚或禁止事项的具体操作。 -/
namespace LocalLaw.Supplement

'''
def actor_local_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    cand=[]
    for m in ACTOR_MARK.finditer(src):
        q=m[0];name,op,event=m.groups()
        l=src[:m.start()];r=src[m.end():]
        if src.count(q)!=1 or l.rfind('《')>l.rfind('》') or any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        if name in ('人员','部门','单位','机构','机关','组织','代表','个人','政府') and not event:continue
        if name in ('组织','代表','个人','政府') and l and not l.endswith(('，','。','；','条','：','或者','、','和','及','的','）')):continue
        if not r or re.match('(?:人|制|的|方|书|性|单位|金额|机构|人员|机关|部门|额|费|权|所|者|不|未|以外|除外|而未|而不|或不|可以不|或者不|以下|。|；|，|：|、|和|及|或者)',r):continue
        if event and event in ('根据','依法','按照','依照','依据','及时','定期','即时','统一','优先','分别','直接','无偿','严格','结合','事先','积极','共同','主动','如实','立即','按照规定','按照有关规定') and len(re.split('[。，；：]',r)[0])<2:continue
        if op in ('承担','负有') and not event:continue
        if op=='负责' and not event and not re.match('(?:本|对|组织|相关|下列|所|其|辖区|协同|督促)',r):continue
        if op=='负责' and event and r.startswith(('制','人','的')):continue
        if re.search('拒不|不履行|未履行|未按|违反|除外|不属于|不受|免除|没有|禁止|责令|未能|无权|是否|未经|根据|依据|按照|针对|追究|未采取|应当由|应由|不得要求|不再|不得强制|要求|不由|明确|监督|检查|审查|督促|确认|证明|认为|意见|认定|责成',re.split('[，。；：]',l)[-1]):continue
        if re.search('的除外|另有规定|不受限制|不适用|情形除外|之一的除外|而不|而未|除外|的情形之一',re.split('[；。]',r)[0]):continue
        if name.endswith(('企业','单位','人员','部门','机构','组织')) and len(name)==2 and len(l)>0 and not re.search('[，。；：条、和及或）]$',l):continue
        if name in ('公民','学校','机关','人民政府','国家机关','行政机关','人民代表大会','单位','企业') and re.search('由$|非$|未$|无$|不$|是否$|与$|按照$|及其$|其他$|前述$|规定$|支持$|依据$|有关$|职工$|当地$|本级$|根据$',l):continue
        if event=='进行' and r.startswith('的'):continue
        if event is None:continue
        if '应当' in q and '是否' in l[-5:]:continue
        assoc=ACTOR_OP[op]
        cand.append(['条文主体的义务与禁止类型' if assoc in ('履行义务','禁止行为') else '条文主体的权限与职责类型',q,[len(name),len(op),len(event or '')]])
    return max(cand,key=lambda row:(bool(row[2][-1]),row[2][0]),default=None)
def actor_local_render(tag,kind,quote):
    who,modal,event=ACTOR_MARK.fullmatch(quote).groups()
    mode=ACTOR_OP[modal]
    other={'履行义务':'选择权限','禁止行为':'选择权限','选择权限':'履行义务','法定职责':'禁止行为'}[mode]
    codes={'履行义务':'obligation','选择权限':'permission','禁止行为':'prohibition','法定职责':'assignedDuty'}
    mode,other=codes[mode],codes[other]
    return f'''inductive LocalMode_{tag} where
  | obligation | permission | prohibition | assignedDuty
  deriving DecidableEq

def classify_{tag} (scope : Bool) (role : String → String → Option Bool) : Option LocalMode_{tag} :=
  if scope && decide (role "{who}" "{event}" = some true) then some .{mode} else none
theorem rule_{tag} (s : Bool) (role : String → String → Option Bool) :
    classify_{tag} s role = some .{mode} ↔ s = true ∧ role "{who}" "{event}" = some true := by
  simp [classify_{tag}]
example : classify_{tag} true (fun r act => some (r == "{who}" && act == "{event}")) = some .{mode} := by decide
example : classify_{tag} true (fun _ _ => some true) ≠ some .{other} := by decide
example : classify_{tag} false (fun _ _ => some true) = none := by decide
example : classify_{tag} true (fun _ _ => none) = none := by decide'''

LOCAL_DUTY_KINDS={'明示义务的对象、行为和履行核对','明示禁止的行为与对象核对','明示许可的行为范围'}
KINDS.update(LOCAL_DUTY_KINDS)
LOCAL_DUTY_INTRO='''import Std

/- 仅核对节选的一个行为分支。对具体事项，先从完整原文另查主体、辖区、前置事实、例外、
   各项并列或选择关系及期限。第一项输入只有在该分支确实单独适用时才取 some true。
   事实表按事项、行为及原文所列对象或要求取值，含限定词的行为需连同限定词核实。
   对义务和禁令，some true 表示该项要求得到遵守，some false 表示已核实相反行为事实。
   不适用或资料缺失返回 none。许可只检查可选行为是否落在本项明示范围，不要求行使。
   所引文字须与上下文合读，不据此认定总体合规或责任。 -/
namespace LocalLaw.Supplement

'''
LOCAL_DUTY_VERBS='组织开展 建立健全 建立完善 组织实施 制定实施 切实履行 提交 出示 申报 领取 保存 提供 协助 申请 保护 保障 告知 公布 发布 回复 答复 参加 组织 履行 制定 修订 报告 监督 核对 登记 接受 执行 采用 采取 建立 完善 加强 进行 遵守 具备 结合 坚持 设置 落实 取得 配合 开展 配备 附有 遵循 实行 纳入 承担 贯彻 实施 做好 学习 兼顾 依据 开设 使用 包含 制止 加入 支付 负担 遵循 尊重 维护 支持 服从 出具 报送 停止 确定 享受 举行 听取 审议 召开 审查 办理 丢弃 占用 转让 收取 改变 妨碍 歧视 侵占 挪用 扣留 危害 破坏 伪造 侵犯 限制 干涉 干扰 拒绝 泄露 设立 允许 从事 经营 销售 运输 开发 建造 参加 免交 免除 免收 提请 恢复 委托 决定 选择 参照 查阅 申请 符合 达到 通过 经过 邀请 委派 履行 移送 保证 完成 给予 公示 列入 缴纳 配合 执行 执掌 开办 报请 报经'.split()
LOCAL_DUTY_RE=re.compile(r'(应当|必须|不得|禁止|严禁|可以|有权)((?:依法|及时|立即|积极|严格|按规定|按照规定|根据规定|按照有关规定|依法及时|非法|擅自|定期|无偿|免费|直接|优先|事先|共同|专门|分别|如实|主动|自觉|全面|认真)?(?:'+'|'.join(LOCAL_DUTY_VERBS)+r'))([\u4e00-\u9fff（）()、]{2,46})(?=[，。；;：])')
LOCAL_DUTY_UNSAFE=re.compile(r'医源|安死|屠宰|临床|医用|诊断|隔离|应急|妊娠|武力|安全巡查|强制戒|感染|防渗|火攻|烟熏|行猎|认可的|要件|配种|的项目$|传输|的区域$|应当依据|保护的要求|任务$|演习|安全控制|的区域$|战时|演练|战斗|边境|军事|反恐|恐怖|极端主义|安全检查|监测|血|畜禽|屠宰|配种|传染|传授|养殖|繁殖|去污|无害化|防渗|防溢|防泄漏|弹|训练|武装|军|战备|防护|设施防|防范|警报|监控|警戒|安保|疏散|急救|避难|防空|技防|防控|布设|防御|隐患|检测|技术|装备|器材|防治|实验|种苗|采集|兽医|育种|养殖|病|生物|手术|转基因|试验动物|血液|毒|药品|医学|放射|致害|制种|枪|爆|种植|化学品|消毒|应急处置|哺乳|医疗操作|诊疗|接种|饲养|网络攻击|信息系统|情报|保密措施|安防|强制措施|救护|免疫|设备操作|器械|施用|灭火|剂量')
def local_duty_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in LOCAL_DUTY_RE.finditer(src):
        op,verb,obj=m.groups()
        q=m[0]
        if obj.startswith(('性、','性建设','的','者','类','标准的')):continue
        if op=='可以' and re.search('能力|能够|可以完成|可行|可以使用.*工具',q):continue
        if src.count(q)!=1 or obj=='其他事项':continue
        if re.search('不$|未$|违反$|没有$|是否$|未能$|所$|没有按$|依法不$|尚未$|非$|指$|依照$|按照$|履行$|拒不$|免除$|或者$|和$|可以$|或$|其他$|可$|以及$|无$|取消$|法定$|另有$|违反有关$|法律规定$|等$|条件$|将$|对$|除$|享$|的规定$|如$|下列$|另$|法$|享有$|有$|不再$|应$|均不$|经营权$|所有权$',src[:m.start()]):continue
        if re.search('的$|或者$|或者不|之一$|除外|除非|时$|事项的|有关规定执行|其他法律|违反|[应必]当|不得|可以|禁止|应否|不能|但|下列|以下|如下|前款|上述|依照|之一|除外|有权|无权|情形|[有无]下述|按照|^的|^和|^或|^、|^与|^并|^及|^对|^到|^由|^于|^者|^在|[、和或与的]$|后$|前$|以及$|条件下$|期间$|范围内$|办法规定$|为$|则$|需要时|原因$|行为的|情况下|情况下的|内的|^其余|如有',obj):continue
        if obj.count('（')!=obj.count('）') or obj.count('(')!=obj.count(')'):continue
        if any(r.search(q) for r in (SKIP,FILTER,EXTRA,LOCAL_DUTY_UNSAFE)):continue
        if src[m.end()] in '：:' or '下列' in src[max(0,m.start()-6):m.start()]:continue
        if op in ('应当','必须'):label='明示义务的对象、行为和履行核对'
        elif op in ('禁止','不得','严禁'):label='明示禁止的行为与对象核对'
        else:label='明示许可的行为范围'
        return [label,q,[len(verb),len(obj)]]
def local_duty_render(tag,kind,quote):
    op,verb,obj=LOCAL_DUTY_RE.match(quote+'。').groups()
    if op in ('可以','有权'):
        return f'''def permittedChoice_{tag} (branch : Option Bool) (act aim : String) : Bool :=
  decide (branch = some true ∧ act = "{verb}" ∧ aim = "{obj}")
theorem rule_{tag} (a b : String) :
    permittedChoice_{tag} (some true) a b = true ↔ a = "{verb}" ∧ b = "{obj}" := by simp [permittedChoice_{tag}]
example : permittedChoice_{tag} (some true) "{verb}" "{obj}" = true := by decide
example : permittedChoice_{tag} (some true) "{verb}" "其他事项" = false := by decide
example : permittedChoice_{tag} none "{verb}" "{obj}" = false := by decide'''
    expected='true' if op in ('应当','必须') else 'false'
    opposite='false' if expected=='true' else 'true'
    check='requiredAct' if expected=='true' else 'prohibitedAct'
    func=f'{check}_{tag}'
    return f'''def {func} (i : Nat) (branch : Nat → Option Bool)
    (observed : Nat → String → String → Option Bool) : Option Bool :=
  if branch i = some true then (observed i "{verb}" "{obj}").map (· == {expected}) else none
theorem rule_{tag} (i : Nat) (b : Nat → Option Bool) (r : Nat → String → String → Option Bool)
    (h : b i = some true) (v : r i "{verb}" "{obj}" = some {opposite}) :
    {func} i b r = some false := by simp [{func}, h, v]
example : {func} 2 (fun _ => some true) (fun n a o =>
    if n == 2 && a == "{verb}" && o == "{obj}" then some {expected} else none) = some true := by decide
example : {func} 2 (fun _ => some true) (fun _ _ _ => some {opposite}) = some false := by decide
example : {func} 2 (fun _ => some false) (fun _ _ _ => some {opposite}) = none := by decide
example : {func} 2 (fun _ => some true) (fun _ _ _ => none) = none := by decide'''

GUIDING_ROLE_KINDS={'地方工作方针中的主次和定位','协作与治理中的角色分配'}
KINDS.update(GUIDING_ROLE_KINDS)
GUIDING_ROLE_INTRO='''import Std

/- 地方条文的原则性部分。将同一工作中明列的方面与其定位或角色对应，
   区分“以某项为主”和一般提及，也区分参与、协作、主导和负责。
   只核对一条方针记录，其他方针、机关范围和是否适用由上文及外部事实确定。
   未核或错配只表示本项未获确认，不据此判定违法，亦不引出具体处置权。 -/
namespace LocalLaw.Supplement

'''
GUIDING_PAIRS={
    '预防为主':('预防','为主'),'以爱国主义为核心':('爱国主义','核心'),
    '以保健为中心':('保健','中心'),'以人为本':('人','根本'),
    '以集体活动为主':('集体活动','为主'),'教育为主':('教育','为主'),
    '保护为主':('保护','为主'),'自愿为主':('自愿','为主'),
    '以学校教育为基础':('学校教育','基础'),'保护优先':('保护','优先'),
    '生态优先':('生态','优先'),'安全第一':('安全','第一'),
    '以经常性教育为主':('经常性教育','为主'),'以群众为主体':('群众','主体')
}
GUIDING_ACTORS={
    '坚持中国共产党的领导':('中国共产党','领导'),'坚持党的领导':('党','领导'),
    '政府主导':('政府','主导'),'政府领导':('政府','领导'),'政府负责':('政府','负责'),
    '党委领导':('党委','领导'),'社会参与':('社会','参与'),'公众参与':('公众','参与'),
    '部门协同':('部门','协同'),'部门协作':('部门','协作'),'部门联动':('部门','联动'),
    '部门配合':('部门','配合'),'部门负责':('部门','负责'),'群众参与':('群众','参与'),
    '全民参与':('全民','参与'),'企业负责':('企业','负责'),'社会监督':('社会','监督'),
    '行业自律':('行业','自律'),'公众监督':('公众','监督'),'社会协同':('社会','协同'),
    '与经济建设协调发展':('经济建设','协调发展'),'与城市建设相结合':('城市建设','相结合'),
    '政府引导':('政府','引导'),'市场运作':('市场','运作'),'社会支持':('社会','支持'),
    '政府组织':('政府','组织'),'单位负责':('单位','负责')
}
def guiding_role_select(text):
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seq,table in enumerate([GUIDING_PAIRS,GUIDING_ACTORS]):
        for q,(side,role) in table.items():
            if src.count(q)!=1:continue
            before,after=src.split(q)
            if re.search(r'不|不得|拒绝|不予|非|未能|没有|缺乏|未|是否',before[-3:]):continue
            if not re.match(r'[，。；、：]|的原则|的方针|的机制|的工作机制|的制度|的体制|的要求|的格局|的方式|和|与',after):continue
            if not q.startswith(('以','坚持','与')) and before and not re.search(r'(?:[，、；：。]|实行|贯彻|坚持|遵循|按照|采取|落实|执行|加强|完善|健全|发挥|构建|树立|依靠|推动|以|和|以及|与|注重|强调|采用|倡导|履行|建设|实行由)$',before):continue
            if q in ('政府组织','单位负责','企业负责','部门负责','社会监督') and not re.match('[、]|的原则|的机制',after):continue
            return [('地方工作方针中的主次和定位','协作与治理中的角色分配')[seq],q,[len(side),len(role)]]
def guiding_role_render(tag,kind,quote):
    item,role={**GUIDING_PAIRS,**GUIDING_ACTORS}[quote]
    wrong='参与' if role!='参与' else '主导'
    return f'''def guidingRole_{tag} (work : Nat) (record : Nat → String → Option (List String)) : Bool :=
  match record work "{item}" with
  | some roles => roles.contains "{role}"
  | none => false
theorem rule_{tag} (w : Nat) (r : Nat → String → Option (List String)) (xs : List String)
    (h : r w "{item}" = some xs) :
    guidingRole_{tag} w r = true ↔ "{role}" ∈ xs := by simp [guidingRole_{tag}, h]
example : guidingRole_{tag} 2 (fun w k => if w == 2 && k == "{item}" then some ["{role}"] else none) = true := by decide
example : guidingRole_{tag} 2 (fun _ _ => some ["{wrong}"]) = false := by decide
example : guidingRole_{tag} 2 (fun w _ => if w == 3 then some ["{role}"] else none) = false := by decide'''

EVENT_PAIR_KINDS={'同一事项中的两类活动记录','选择表述中的任一活动记录'}
KINDS.update(EVENT_PAIR_KINDS)
EVENT_PAIR_INTRO='''import Std

/- 只译地方原句并列或选择列出的活动范围。输入为逐事项核实的活动记录，
   用同一事项的编号查两项，防止拿不同事项的记录拼成一组。前置条件、主体和对象由原条另核。
   并列时分别保留两项事实，不从顿号推断两项都属强制，也不推断同时发生。
   “或者”仅检查是否命中至少一项。未查明时保留未知，不能凭记录缺失断言未发生。
   记录本身不表示履行义务、违反禁令或取得授权。 -/
namespace LocalLaw.Supplement

'''
EVENT_PAIR_TEXT='''听取审议 审查批准 讨论决定 审议决定 听取讨论 表决通过 提出审查 决定执行 审查决定 修订实施 制定实施 组织实施 制定完善 讨论通过 审议通过 贯彻落实 表彰奖励 奖励表彰 审批备案 申请受理 申请登记 审核批准 批准核准 评估鉴定 调查评估 申报登记 审查确认 审核认定 监督检查 管理监督 指导监督 组织指导 组织协调 协调指导 指导协调 鼓励支持 支持鼓励 鼓励引导 鼓励扶持 支持配合 支持引导 协助配合 指导督促 协调督促 指导帮助 建立实施 建立完善 建立健全 监督指导 调查处理 受理处理 受理审查 检举控告 举报投诉 投诉举报 反映举报 控告检举 侮辱诽谤 伪造变造 伪造冒用 涂改伪造 转让伪造 伪造涂改 买卖转让 出租出借 变更解除 订立变更 变更终止 解除终止 生效终止 订立履行 离休退休 录用聘用 教育培训 培训教育 宣传教育 管理服务 保护开发 开发利用 开发经营 管理使用 建设保护 规划建设 保护管理 管理保护 管理利用 新建改建 改建扩建 改建新建 建设管理 投资建设 规划设计 设计施工 勘察设计 设计建设 生产销售 生产经营 生产使用 生产买卖 经营运输 经营使用 使用经营 出售购买 出售运输 运输销售 销售使用 销售运输 运输经营 生产加工 加工销售 购买使用 经营销售'''.split()
EVENT_PAIR_RE=re.compile('(?:'+'|'.join(x[:2]+'(?:、|和|或者|或|以及|与|并)'+x[2:] for x in EVENT_PAIR_TEXT)+')')
def event_pair_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in EVENT_PAIR_RE.finditer(src):
        q=m[0]
        if src.count(q)!=1:continue
        left=src[:m.start()].split('。')[-1].split('；')[-1]
        right=src[m.end():].split('。')[0].split('；')[0]
        context=left+q+right
        if any(rx.search(context) for rx in (SKIP,FILTER,EXTRA)):continue
        if re.search('军|战备|警戒|设防|人防|防空|恐怖|预备役|民兵|装备|技术|武装|作业|临床|消毒|疫|病|实验|基因|培养|解剖|生物|采血|血液|麻醉|栽培|养殖|药品|毒|兽医|繁殖|训练|生殖|射线|危险|化学|放射|动物|设施保护|监控',context):continue
        if re.match('者|人|部门|单位|机构|企业|行政|批准书|人员|机关|公司|管理部门|负责人|协会|服务业|权|许可|执照|资质|资格|能力|主体|证|法律|专家|委员会|标准|中心|员|团体|商|厅|局|院|站|学校|组织者|制度|办公室|机构|性',right):continue
        if re.search(r'安全$|国民$|部门$|法规$|体制$|监督管理$|行政审批$|文化$|法律$|权$|程序$|费用$',left) and q[:2] in ('生产','教育','建设','管理','服务','审查'):continue
        if '《' in context and left.rfind('《')>left.rfind('》'):continue
        label='选择表述中的任一活动记录' if '或' in q else '同一事项中的两类活动记录'
        return [label,q,[len(q),int('或' in q)]]
def event_pair_render(tag,kind,quote):
    l,r=quote[:2],quote[-2:]
    if '或' in quote:
        return f'''def oneActivity_{tag} (i : Nat) (fact : Nat → String → Option Bool) : Option Bool :=
  match fact i "{l}", fact i "{r}" with
  | some true, _ | _, some true => some true
  | some false, some false => some false
  | _, _ => none
theorem rule_{tag} (i : Nat) (f : Nat → String → Option Bool) (h : f i "{l}" = some true) :
    oneActivity_{tag} i f = some true := by simp [oneActivity_{tag}, h]
example : oneActivity_{tag} 3 (fun _ k => if k == "{r}" then some true else none) = some true := by decide
example : oneActivity_{tag} 3 (fun _ _ => some false) = some false := by decide
example : oneActivity_{tag} 3 (fun _ k => if k == "{l}" then some false else none) = none := by decide'''
    return f'''def activityPair_{tag} (i : Nat) (fact : Nat → String → Option Bool) : Option Bool × Option Bool :=
  (fact i "{l}", fact i "{r}")
theorem rule_{tag} (i : Nat) (r : Nat → String → Option Bool) :
    activityPair_{tag} i r = (some true, some true) ↔
      r i "{l}" = some true ∧ r i "{r}" = some true := by simp [activityPair_{tag}]
example : activityPair_{tag} 2 (fun n k => some (n == 2 && (k == "{l}" || k == "{r}"))) =
    (some true, some true) := by decide
example : activityPair_{tag} 2 (fun n k => some ((n == 2 && k == "{l}") || (n == 3 && k == "{r}"))) =
    (some true, some false) := by decide
example : activityPair_{tag} 2 (fun _ k => if k == "{r}" then some true else none) =
    (none, some true) := by decide'''

ACTION_MODE_KINDS={'办理行为及其法定或书面要求','公开、自愿或无偿等行为限定','办事时间与组织方式的限定'}
KINDS.update(ACTION_MODE_KINDS)
ACTION_MODE_INTRO='''import Std

/- 将原文片段里的行为与限定条件绑定在同一事项、同一行为记录上。
   例如有申请记录但书面形式不明时，不能确认“书面申请”。未申请不等于违规，
   并且不能用另一事项的书面记录补正。本节仅判断经限定的行为是否得到证实。
   “及时、定期、依法”等按外部核实的原条要求取值，不设置原文没有的具体期限。
   不据本项推断整句的许可、禁止或责任，若原文有否定、例外或多个行为须分别核对。 -/
namespace LocalLaw.Supplement

'''
ACTION_MODE_A='依法 依法依规 合法 按规定 按照规定 按照有关规定 依照规定 按有关规定 书面'.split()
ACTION_MODE_B='免费 公开 自愿 自主 无偿 直接 间接 独立 优先 共同 严格 如实 专门'.split()
ACTION_MODE_C='联合 统一 分别 单独 提前 立即 及时 当场 逐级 事先 定期 先行 集中 自行 按时 亲自 限期 同时'.split()
ACTION_MODE_STEPS='取得 获取 登记 注册 许可 批准 核准 审核 审查 选举 推荐 推选 提名 选派 聘请 选派 告知 通知 申请 申报 报告 上报 提交 报送 签订 订立 签署 出具 印制 认定 划定 公示 公告 公开 发布 出版 予以公布 制定 修订 组织 开展 举行 召开 执行 实施 处理 检查 监督 管理 配合 协助 指导 办理 保障 保护 查处 行使 履行 享有 参与 享受 担任 决定 确定 提出 受理 提供 支付 承担 执业 从事 制止 捐献 参加 审议 处罚 解聘 录用 招聘 安置 划拨 涉及 经营 生产 供应 销售 交纳 缴纳 缴存 征收 免收 免缴 免交 免征 免除 承包 使用 享用 利用 开放 携带 乘坐 进入 游览 参观 维修 出版 分配 配置 设立 设置 组建 撤销 核发 办证 纳入 建立 执行 确认 评估 调查 听取 公布 备案 收取 退还 返还 转让 移送 所有 持有 发放 赔偿 补偿 处置 通报 说明 答复 答辩 决策 选拔 禁止 履约 访问 核验 查验 报批 查阅 呈报 认领 审批 申领 领取 送达 查询 开具 签发 承诺 记载 记录 填写 披露 编制 变更 办结 评定 规划 培训 评价 审理 授权 委托 送交 确认 审定 列支 列入 命名 受托 选择 调解 示范 补贴'.split()
ACTION_MODE_RE=re.compile('('+'|'.join(sorted(ACTION_MODE_A+ACTION_MODE_B+ACTION_MODE_C,key=lambda x:(-len(x),x)))+')('+'|'.join(sorted(set(ACTION_MODE_STEPS)-{'涉及','禁止'},key=lambda x:(-len(x),x)))+')')
def action_mode_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in ACTION_MODE_RE.finditer(src):
        mode,verb=m.groups();q=m[0]
        if src.count(q)!=1 or any(r.search(q) for r in (SKIP,FILTER,EXTRA)):continue
        if re.search('未|不|非|是否|不得|无须|禁止|拒绝|应否|违法',src[max(0,m.start()-4):m.start()]):continue
        after=src[m.end():]
        if re.match('人员|人|者|权|企业|机构|单位|部门|机关|员|站|章程|书|证|大会|制度|事项|程序|办法|主体|管理部门|处|法|合同法|区域|要求|中心|体制|技术|委员会|服务机构|专业|条件|范围|标准|资格|问题|有限公司|业|批复|信息系统|系统|机制|性|点|用地|许可证|文件|档案|设备|设施|器械',after):continue
        if q=='独立利用' and after.startswith('价值'):continue
        if re.match('军事|民兵|训练|防空警报|施用|预防接种|病原|畜禽遗传|动物疫病|恐怖活动|危险品|射击|武装|演练|试鸣|采血',after):continue
        if mode==verb or q in ('合法取得','集中使用','独立承担','自行决定','公开出版') and re.match('物|的报|期刊|的报刊',after):continue
        if mode in ('间接','直接') and verb in ('经济','负责','管理','损失','监督'):continue
        if mode=='书面' and verb not in ('报告','通知','告知','申请','答复','说明','提交','提出','委托','授权','承诺','答辩'):continue
        label=('办理行为及其法定或书面要求' if mode in ACTION_MODE_A else
               '公开、自愿或无偿等行为限定' if mode in ACTION_MODE_B else '办事时间与组织方式的限定')
        for obj in ('个人所得税','行政许可权','集体合同','代表小组会议','使用权','服务费用','加入工会','不动产登记','会议','劳动合同','紧急救援','人力资源服务','履职情况','公共交通工具','辅助器具','导盲犬','市内公共交通工具','有关业务','公共文化服务','个人基本信息'):
            if after.startswith(obj) and not re.match('人|法|者|性|大会|工作|机构|条例|证|会议|员|管理|部门|办公室|登记|主体|候选人',after[len(obj):]):
                q+=obj
                break
        return [label,q,[len(mode),len(q)-len(mode)]]
def action_mode_render(tag,kind,quote):
    mode=ACTION_MODE_RE.match(quote)[1]
    verb=quote[len(mode):]
    return f'''def qualifiedEvent_{tag} (matter : Nat) (events : List Nat)
    (belongs : Nat → Nat → Bool) (act : Nat → String) (verified : Nat → String → Option Bool) : Bool :=
  events.any fun e => belongs e matter && act e == "{verb}" && verified e "{mode}" == some true
theorem rule_{tag} (i e : Nat) (b : Nat → Nat → Bool) (a : Nat → String) (v : Nat → String → Option Bool) :
    qualifiedEvent_{tag} i [e] b a v = true ↔
      b e i = true ∧ a e = "{verb}" ∧ v e "{mode}" = some true := by
  simp [qualifiedEvent_{tag}, and_assoc]
example : qualifiedEvent_{tag} 5 [1] (fun e i => e == 1 && i == 5) (fun _ => "{verb}")
    (fun _ k => some (k == "{mode}")) = true := by decide
example : qualifiedEvent_{tag} 5 [1,2] (fun e _ => e == 1) (fun _ => "{verb}")
    (fun e _ => some (e == 2)) = false := by decide
example : qualifiedEvent_{tag} 5 [1] (fun _ _ => true) (fun _ => "{verb}") (fun _ _ => none) = false := by decide'''

LOCAL_EVIDENCE_KINDS={'法定作为要求与同一事项的履行状态','禁止行为及违反条件的核对','可选择行为与授权范围核对'}
KINDS.update(LOCAL_EVIDENCE_KINDS)
LOCAL_EVIDENCE_INTRO='''import Std

/- 只核所列行为分支。须按完整条文先核实主体、适用事实、所引外部规则、期限、其他分支和例外。
   记录按主体和事项分别查找。行为原句分成开头词和余下文字两部分，二者必须合读，不把列举拆成独立义务。
   对义务、禁令，结果 some true 表示已证实本项不符合，some false 表示已证实本项符合。
   外部事实必须来自同一主体同一事项。未核、不适用或事实缺失一律返回 none。
   许可分支只判断拟议活动是否落入授权表述，不把没有选择行使解释为违约。 -/
namespace LocalLaw.Supplement

'''
LOCAL_EVIDENCE_OPS='应当 必须 不得 禁止 严禁 可以'.split()
LOCAL_EVIDENCE_ACTS='向 对 以 在 由 将 与 为 就 从 根据 按照 依照 凭 通过 报 依法 及时 立即 如实 协同 共同 分别 临时 无偿 使用 采用 设立 设置 取得 列入 实行 服从 申请 接受 委托 协助 组织 安排 参与 参加 协商 承担 追究 建立 采取 进行 允许 载明 说明 办理 给予 具备 具有 符合 包括 遵循 遵守 保护 保持 保证 保障 提供 公开 配合 督促 负责 公告 发布 附具 附有 开展 听取 提出 明确 注意 配备 申请 加强 驳回 直接 选择 减免 减少 减轻 返还 告知 退还 拒绝 免予 决定 占用 侵占 妨碍 阻碍 干扰 侵害 收取 损害 侵犯 伪造 变造 改变 泄露 贬低 歧视 拖欠 转让 出借 载客 从事 擅自 非法 违规 强制 委派 实施 培训 统筹 结合 鼓励 维护 着重 支持 包含 缴纳 坚持 享受 接受 利用 报告 审核 取消 适用 登记 处理 移送 提请 要求 批准 纳入 明示 征得 建设 订立 制定 公布 完善 领取 停止'.split()
LOCAL_EVIDENCE_RE=re.compile('('+'|'.join(LOCAL_EVIDENCE_OPS)+')('+'|'.join(sorted(LOCAL_EVIDENCE_ACTS,key=lambda s:(-len(s),s)))+r')([一-龥、（）]{2,42})(?=[。；，])')
LOCAL_EVIDENCE_OMIT=re.compile('违法|关键岗位|除害|隔离|无害化|官兵|集中销毁|配种|辐射|妊娠|防渗|防溢|行猎|火攻|陷阱|烟熏|猎捕|征兵|反恐|枪|防空|人防|战时|平战|防护|军事|武装|民兵|预备役|作战|战备|兵役|军|动员|警报|战斗|武器|演练|安防|生物|物种|防疫|检疫|畜禽|动物|繁殖|养殖|种子|育种|种植|疫|处置措施|病毒|化学|血|医疗|医师|急救|麻醉|临床|传染|剂量|病|医药|药物|药品|用药|遗传|基因|接种|试剂|品种|技术|监控|安全防范|安保|反间谍|数据安全|网络安全|防御|防护|飞行|侦察|防范|安全检查|检查站|危险|爆|技术|设备|装置|警戒|制止|射线|毒|应急|作业|安全控制|检测|消防|储存|器械|生殖|器官|灭火|防治|防灾|实战|选址|灾害|训练|执勤|检验|仪器|施工图|生产工艺|生产过程|无线电|放射|感染|实验|处方|取样|操作|制备|灭杀|灭菌|播种|防控|公安检查|敏感信息|销毁|种苗|产品检验|通行证|干扰源|采取强制')
def local_evidence_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in LOCAL_EVIDENCE_RE.finditer(src):
        op,act,obj=m.groups();q=m[0];left=src[max(0,m.start()-6):m.start()];right=src[m.end():]
        if src.count(q)!=1 or any(x.search(q) for x in (SKIP,FILTER,EXTRA,LOCAL_EVIDENCE_OMIT)):continue
        if re.search('违反|无须|拒不|不得|未|不$|是否|其他依法|可以|不必|非|或者|应否|不予|以内|规定的|视为|被|是指|包含|以及|应当|不得不|[其该需除或与所将仍可]$|必要的',left):continue
        if re.search('^的|^、|^和|^者|^或|^且|^并|^及|^了|^是|^此|^能|^等|^有权|[的或之内时前后由为中除和期并其而在与于、]$|之日起|除外|以外|但|之一|下列|列举|其他情形|按照下|以下|以上|必要时|时候|可以|应当|必须|禁止|不得|规定的除外|另有规定|未能|由此|之一|符合下|条件下|其他依法|有关情形|之日|期间|时限|不予|根据需要$|规定时间|视为|下述|行为人$|的人$|的单位$|的工作$|的场所$|的规定$|有关规定$|有关要求$|办法$|适用范围$|工作人员$|的活动$|的部分$|的项目$|工作需要$|条件的|使用人$|^责人|的要求$|以便|发生时',obj):continue
        if obj.count('（')!=obj.count('）') or obj.endswith('等'):continue
        if act in ('向','对','以','在','由','将','与','为','就','从','根据','按照','依照','凭','通过','结合','经','报') and not re.search('提供|办理|公布|登记|审批|许可|通知|公示|移送|报送|提出|处理|协助|决定|组织|申请|负担|报告|负责|实施|支付|发放|给予|安排|监督|执行|查处|通报|备案|缴纳|确认|保护|建立|开展|列入|明确|提交|退还|收取|交纳|征收|认定|申报|审核|订立|表示|设置|补偿|赔偿|签订|使用|推选|协商|承担|检查|妨碍|解释|免除|履行|查阅|参加|委托|退回|退费|受理|撤销|适用|审议|救助|制定|返还|保障|公告|标明|告知|征求|记录|出具|注明|核准|开具|指定|听取|答复|公开',obj):continue
        if obj.endswith(('约定的其他事项','其他事项','的其他工作')) or q in ('应当依法进行','应当保持稳定','应当统筹规划','可以按照指定路线在通道内通行','可以采用金黄色标志线标志','应当在决定许可通知书上注明'):continue
        if act=='负责' and obj.startswith(('人','任')):continue
        if right.startswith('，才能') or right.startswith('，方可'):continue
        label=('法定作为要求与同一事项的履行状态' if op in ('应当','必须') else '可选择行为与授权范围核对' if op=='可以' else '禁止行为及违反条件的核对')
        return [label,q,[len(act),len(obj)]]
def local_evidence_render(tag,kind,quote):
    op,act,obj=LOCAL_EVIDENCE_RE.match(quote+'。').groups()
    if op=='可以':
        return f'''def optionBranch_{tag} (actor matter : Nat) (authority : Nat → Nat → Option Bool)
    (proposal : Nat → Nat → String × String) : Bool :=
  decide (authority actor matter = some true ∧ proposal actor matter = ("{act}", "{obj}"))
theorem rule_{tag} (a m : Nat) (h : Nat → Nat → Option Bool) (p : Nat → Nat → String × String)
    (unknown : h a m = none) : optionBranch_{tag} a m h p = false := by simp [optionBranch_{tag}, unknown]
example : optionBranch_{tag} 2 5 (fun _ _ => some true) (fun _ _ => ("{act}", "{obj}")) = true := by decide
example : optionBranch_{tag} 2 5 (fun a _ => some (a == 3)) (fun _ _ => ("{act}", "{obj}")) = false := by decide
example : optionBranch_{tag} 2 5 (fun _ _ => some true) (fun _ _ => ("{act}", "")) = false := by decide'''
    breach='false' if op in ('应当','必须') else 'true'
    other='true' if breach=='false' else 'false'
    fn=('omission_' if breach=='false' else 'forbidden_')+tag
    return f'''def {fn} (actor matter : Nat) (eligible : Nat → Nat → Option Bool)
    (record : Nat → Nat → String → String → Option Bool) : Option Bool :=
  if eligible actor matter = some true then (record actor matter "{act}" "{obj}").map (· == {breach})
  else none
theorem rule_{tag} (a m : Nat) (e : Nat → Nat → Option Bool) (r : Nat → Nat → String → String → Option Bool)
    (applies : e a m = some true) (fact : r a m "{act}" "{obj}" = some {breach}) :
    {fn} a m e r = some true := by simp [{fn}, applies, fact]
example : {fn} 2 7 (fun _ _ => some true) (fun a i k v =>
    if a == 2 && i == 7 && k == "{act}" && v == "{obj}" then some {breach} else none) = some true := by decide
example : {fn} 2 7 (fun _ _ => some true) (fun _ _ _ _ => some {other}) = some false := by decide
example : {fn} 2 7 (fun _ _ => some false) (fun _ _ _ _ => some {breach}) = none := by decide
example : {fn} 2 7 (fun _ _ => some true) (fun a _ _ _ => if a == 1 then some {breach} else none) = none := by decide'''

INTRO='''import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
def render_clause(tag,kind,quote):
    if kind in LOCAL_EVIDENCE_KINDS:return local_evidence_render(tag,kind,quote)
    if kind in ACTION_MODE_KINDS:return action_mode_render(tag,kind,quote)
    if kind in EVENT_PAIR_KINDS:return event_pair_render(tag,kind,quote)
    if kind in GUIDING_ROLE_KINDS:return guiding_role_render(tag,kind,quote)
    if kind in LOCAL_DUTY_KINDS:return local_duty_render(tag,kind,quote)
    if kind in ACTOR_LOCAL_KINDS:return actor_local_render(tag,kind,quote)
    if kind in PAIR_CHECK_KINDS:return pair_check_render(tag,kind,quote)
    if kind in SEAT_KINDS:return seat_render(tag,kind,quote)
    if kind in TRACE_KINDS:return trace_render(tag,kind,quote)
    if kind in LOCAL_TIER_KINDS:return local_tier_render(tag,kind,quote)
    if kind in CLASS_KINDS:return class_render(tag,kind,quote)
    if kind in UNDERTAKING_KINDS:return undertaking_render(tag,kind,quote)
    if kind in CONTACT_KINDS:return contact_render(tag,kind,quote)
    if kind in LEVEL_KINDS:return level_render(tag,kind,quote)
    if kind in ALLOCATION_KINDS:return allocation_render(tag,kind,quote)
    if kind in MANDATE_KINDS|PORTFOLIO_KINDS:return mandate_render(tag,kind,quote)
    if kind in OFFICIAL_KINDS:
        typ,mode,who,op,what=official_parse(quote)
    elif kind in OFFICE_KINDS:
        typ,mode,who,op,what=designated_parse(quote)
    else:
        typ,mode,who,op,what=public_parse(quote) if kind in PUBLIC_KINDS else parse(quote)
    assert typ==kind and quote==who+op+what+quote[-1] and quote[-1] in '。；'
    yes,no=ANS[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{who}", "{what}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = finding check_{tag}.role true ↔ e.sameCase = true ∧
    e.identity check_{tag}.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_{tag}.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_{tag}.office check_{tag}.remit = .yes :=
  seen_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .{no}, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl'''

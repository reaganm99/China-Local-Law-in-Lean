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

INTRO='''import LocalLaw.OfficeRemits

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

'''
def render_clause(tag,kind,quote):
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

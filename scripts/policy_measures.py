"""核对地方条文中明示的工作措施。每个动词分别取证，不将目标已实现作为实施措施的证据。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from record_sets import ENDINGS
from twin_clauses import BLOCK,MODAL
VERBS=('鼓励 支持 引导 倡导 扶持 促进 推动 加强 完善 建立 健全 推进 大力发展 发展 保障 保护 推广 维护 培育 实行 统筹 开展 规范 加快 落实 提倡 组织 实施 倡导 采取 加大 推行 深化 依法保护 弘扬 提升 发挥 优化 制定').split()
VERBS=tuple(dict.fromkeys(VERBS))
ACTOR=tuple(set(ENDINGS)|set('本省 本市 本区 本县 本旗 本州 本自治区 本行政区域 国家 本经济特区 经济特区 自治州 自治县 自治区 市区 自治旗 自治地方 省 市 县 区 旗 盟 本市各级人民政府 本省各级人民政府 主席团 建设单位 行业协会 人民团体 事业单位 社会组织 自治组织 立法机关 公共机构 有关单位 有关部门 经营者 媒体 新闻媒体 学校 高等学校 单位 人民政府及其有关部门 工会 政协 街道 乡镇 管委会 第三方机构 企事业单位 企事业组织 职能部门 行政机关 社会 本区域'.split()))
BLOCKED=re.compile(r'受法律保护|受.*保护的|合法权益受|权益不受|由.*负责|所需经费|所需费用|在.*领导下|受国家保护|种质|品种选育|病原|有害生物|种苗|试剂|受保护|制备|防治技术|繁育|培养基|菌|前条|前款|所称|本条所|本项|下列|之一|条件下|法律责任|另有|给予处分|以下情形|违反|构成犯罪|其中|不得不|新型毒品|动物|植物病|农药|基因|实验室|饲养|养殖|移植|药品|医疗|疫情|血液|解剖|疾病|疫苗|沼气|安防|监控|公安|化工|管制|防空|战备|安全生产|公共安全|危险|军事|防护|刀具|防范技术|交通事故|伤亡|爆破|感染|免疫|有害生物|病虫|安全技术|生物|制毒|[;；：:《》“”"！？]|不予|除外|免除|有条件的除外|补作|不适用|其他.*除外|不具备|禁止性|限期|不履行|申诉|享有|执法检查|药|感染|病毒|制剂|制备|农作物品种|毒|器械|人体|武器')
ADVS=('依法','进一步','积极','大力','逐步','切实','合理','科学','持续','不断','全面','分别','优先','共同','有效','着力','统筹','按照职责','根据需要','有序','认真','及时','适时','鼓励性','定期','重点','统一','还','也','应当','必须')
JOIN=('并且','并','、','和','与','以及','及')
BAD_ACTOR=re.compile('种质|及其他社会|民事|与法人|受|要求|选择|推荐|通过|组织的|依据|结合|按照|根据|代表的|需要|依法对|属于|指导|负责|协助|协调|鼓励|引导|支持|制定|有关规定|同意|审批|管理的|参与|建设的|经批准|授权|获得|帮助|具有|享有|对其|各自|提出|禁止|附属|为主|外的|推动|及其所|审议|申请|保护的|责成|发生|由|对|未按|的规定|经审查|加强|督促|应当|必须|则|另有|拟定|促进|组织召集|有关要求|会同')
def parse(q):
    if q.count('。')!=1 or not q.endswith('。') or not 9<=len(q)<=174:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,BLOCKED)):return
    marks=list(MODAL.finditer(q))
    if len(marks)>1 or marks and marks[0][0] not in ('应当','必须'):return
    if q.startswith(('不','无','另','本条例','前','应','所称','未经','除','其余','或','是','未','对','由','为','在','向','以','经','各类','鼓励和引导各级人民政府')):return
    poss=[]
    for s in [m.start() for m in re.finditer('|'.join(VERBS),q)]:
        if s>72:break
        head=q[:s]
        if '，' in head[:-1] or '；' in head:continue
        pre=head.rstrip('，')
        adv=''
        for _ in range(2):
            z=next((w for w in ADVS if pre.endswith(w)),None)
            if not z:break
            adv=z+adv;pre=pre[:-len(z)].rstrip('，')
        if pre and (not pre.endswith(ACTOR) or BAD_ACTOR.search(pre) or pre.startswith(('部分','只有','少数','委托','通过','拟','其他','由','包括','应当','其他有关'))):continue
        if pre and pre[-1] in '省市区县旗盟' and pre not in ('自治区','本省','本市','本县','本区','本旗','本自治区','经济特区','自贸试验区','本经济特区','自治县','省','市','县','区','旗','盟','本区域','本行政区域','本自治县','本自治旗','本自治州','本市、区县'):continue
        if pre.endswith('社会') and pre!='社会':continue
        if not pre and head:continue
        rest=q[s:-1]
        verb=next(v for v in VERBS if rest.startswith(v))
        if not pre and verb not in ('鼓励','支持','倡导','提倡','引导'):continue
        if pre and len(pre)==1 and pre not in '省市区县旗盟':continue
        if '应当' in rest or '必须' in rest:continue
        act=rest[len(verb):]
        join=second=''
        for link in JOIN:
            if not act.startswith(link):continue
            nxt=next((v for v in VERBS if act[len(link):].startswith(v)),None)
            if nxt:
                join,second=link,nxt
                act=act[len(join)+len(second):]
            break
        if verb in ('组织','发展','实施','保护','建立','维护','开展','保障','制定','加强','落实','规范','采取','实行','大力发展') and not adv and pre and pre not in ('自治区','本省','本市','本县','本区','本旗','本自治区','经济特区','自贸试验区','本经济特区','自治县','省','市','县','区','旗','盟','本自治县','本自治州','国家') and not pre.endswith(('政府','部门','管理局','管理机构','主管机关','管理委员会','代表大会','委员会','人大常委会','工会','办事处','工作机构','办公室','主席团','教育机构','学校','理事会','常务会议')):continue
        if re.search('^(?:领导下|主管|范围|区域|主管部门|遇有|行政主管|职能|部门|单位|机构|改革|委员会|计划|职责|目标|条例|规划|办法|规则|细则|权利|组织者|经费|情况|工作机构|工作部门|工作由|经费由|项目的|工作应|制度由|工作以|管理机构|工作遵循|工作坚持|标准|保护区|规划区|站|工程的|活动的|之间|人员|和改革|工作所需|和支持的|组织和个人|、个人|的|者|机构或|工作是|工作在|工作包括|的职责)',act):continue
        if '权利受' in act or '的合法权益受' in act or '享受国家' in act:continue
        if second==verb or len(act)<4 or len(act)>124:continue
        if act.startswith(('和','与','以及','、','并','或','的','及','，','等','制度的','对象的','责任的','工作由','区域内的','或者','情况的','委员会','执法部门')):continue
        if act.endswith(('的','之日起','除外','前','之后','后','时','、','，','及','以及','为主','为','以下','以上','以内','的规定')):continue
        if re.search('的，|时，|前，|后，|，由|，应|，对其|，另|，但|，各|，其他|，本|，省|，县|，市|，可以|，有权|，政府|，有关|，按照|，共同|，经|，可|自愿原则|，未|，则|负责|有下列|情况，|，其|，若|，拟|的范围|，以便|部门规定|，必要时|按照规定报|，任何|规定的除外',act):continue
        if act.count('，')>4 or any(s.count('（')!=s.count('）') for s in (head,act)):continue
        poss.append([head,verb,join,second,act])
    if len(poss)!=1:return
    head,verb,link,second,act=poss[0]
    return ('两项措施逐项核对' if second else '工作措施与目标分列核对'),head,verb,link,second,act
KINDS={'两项措施逐项核对','工作措施与目标分列核对'}
ANY=re.compile('|'.join(VERBS))
def select(text):
    if not ANY.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not ANY.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

# 只核对原文开头明示的工作措施。拆出并列动词前确认它们共用同一对象。
LOCAL_LABEL='地方行动与政策成效分开记录'
LOCAL_PAIR='同一事项的两项地方行动记录'
LOCAL_KINDS={LOCAL_LABEL,LOCAL_PAIR}
KINDS.update(LOCAL_KINDS)
AREA=re.compile(
    r'(?:(?:本市|本省|本区|本县|本自治区|本自治县|本自治州|本州|本旗|自治州|自治县|自治区|经济特区|本经济特区|特区|示范区|开发区|自贸试验区|高新区|新区|'
    r'[^，；：。]{0,65}?(?:人民政府|部门|机关|委员会|办公室|机构|街道办事处|办事机构|协会|工会|学校|高校|企业|社会组织|单位|人民团体|理事会|管理局|村委会|居委会|代表大会))'
    r'(?:积极|大力|重点|依法|逐步|全面|统筹推进|着力|进一步|持续|优先|鼓励并|共同|联合|协同|不断|适时|有序)?|(?:积极|大力|逐步|重点|依法|着力|持续|进一步)?)')
MEASURE=re.compile(
    r'鼓励|倡导|提倡|支持|引导|扶持|加强|加快|建立健全|建立|健全|完善|促进|推进|推动|统筹|优化|加大|加快发展|深化|培育|'
    r'推广|开展|保障|落实|弘扬|维护|提升|加大|推行|实施|实行|制定|采取|组织开展|编制|明确|探索|规划建设|协调|改革|发挥|健全完善|强化|坚持|设立|建设|发展')
AREA_BAD=re.compile(
    r'^(?:由|在|依|将|从|未经|对|凡|因|为|向|属于|经|当|其|除|接受|按|以|禁止|有关规定|报|涉及|并|有下|申请|经由|通过|至|给|本条例|自本|其他|指|'
    r'根据|授权|督促|委托|负责|会同|本级.*决定)|依照|按照|依法设立|具有|应当|可以|通知|报请|实施的|提交|提出|责令|批准|组织实施|代表大会通过|'
    r'指定|进行|给予|决定|分工|申请|针对|委托|领取|选举|管辖|规定的|接受|办理|承担|完成|鼓励并|同意|负责|牵头|对|认定|统一|经费|经批准|派出|'
    r'确认|采取|协助|告知|要求|负责|属于|，|不再|不是|由|所指|分别|受理|及其工作人员')
ACTION_BAD=re.compile(
    r'应当|必须|不得|可以|有权|严禁|禁止|未按|不应|不予|前款|前条|所称|应由|不适用|属于|应予|违反|下列|另有|除外|但|无须|'
    r'的，|后，|时，|前，|，由|，经|，则|，不|，若|，未|，另|，现|，如|，可|，该|，其|，根据|，其他|，依法由|，按照|，由其|，给予|，属于|，本|，省|，市|，县|，区|，各|，有关部门|，对其|，有权|责令|处罚|罚款|处分|'
    r'安全技术|设备安装|安全防护|涉军|部队|战斗|战术|防暴|防范机制|消防通道|消防站|感染|育种|病虫害|病媒|防治技术|疫|消杀|采血|病害|诊疗|实验|疗法|操作规范|繁育|军事|药物|培养基|应急救援设备')
def local_parse(q):
    from scoped_acts import plain_clause,balanced
    if not plain_clause(q) or q[-1] not in '。；' or ACTION_BAD.search(q):return
    for m in MEASURE.finditer(q):
        head=q[:m.start()]
        if '会同' in head or '制定' in head or '建设项目' in head or '进行' in head or not AREA.fullmatch(head) or AREA_BAD.search(head) or not balanced(head):continue
        v=m[0];obj=q[m.end():-1]
        if re.search('^[的了]|应当|免缴|免交|依法免征|可以免|应服|必须|受理后|送交.*审议|享受|适用本|采取.*后的|负责制|有关规定的|为主的.*是|应按|应在|是本级|在.*的领导下|由.*组成的.*是|是指|是.*机构|指的是|有权|具体办法由|经.*同意|按照.*权限|由.*确定|按.*批准|不符合|发生.*时|不再|构成|依照.*处理',obj):continue
        if not head and re.search(r'^(?:优化营商环境|加强.*工作|促进.*发展|推进.*建设|建立.*制度|实施.*办法|推进.*工作).{0,20}(?:坚持|遵循|应|适用|实行|是|按照|由|以.*为原则)',q.split('，')[0]):continue
        if v in ('发展','实施','建设','推广','设立','采取','制定','编制','组织开展','规划建设') and re.search('的.{1,25}(?:负责|是|由|经|为本|属于)|必须|费用|缴纳|免收|另行|依照.*规定',obj):continue
        if re.search('战时|打击|军事|免疫|发病|生物医学|药品生产|原料药|诊治|执法装备|放射源|装备建设|标本|消防装备|防护|有害生物|安保|军民|研究开发.*化学|监视|设防|试剂|合成生物|药物|作业规范|种植技术|育苗|血站|病虫|生产技术|处置技术|防治方法',q):continue
        if v in ('建设','发展','明确','制定','实施','规划建设','保障','落实','采取','编制','协调','改革','统筹','发挥','维护','提升','探索','设立','坚持') and not head:continue
        if re.search(r'^(?:[，、及和的与或了]|办法|单位|期间|中的|条件|规划的|项目的|部门|主管|范围|机构|工程|实施|管理条例|条例|方案的|经费|资金的|标准的|决定的)',obj) and not obj.startswith(('和支持','、支持','和引导','、引导','和鼓励','、鼓励','和倡导','、倡导')):continue
        if v in ('发展','建设','改革','统筹','实施','落实','维护','保障','推广','制定','建立','编制','规划建设','设立') and re.match(r'(?:规划|改革|项目|工作|工程|用地|单位|经费|企业|机构|人员|主管|部门|资金|服务|标准|方案|条例|法规|规定|办法|行政|计划|成果|制度|组织|技术|管理|机关|职责|基金|细则|发展|实施)',obj):continue
        if re.search(r'(?:的|时|前|后|等|或者|之日起|之一|期间|负责|审批|为准|行为的|范围内|条件下|依据|办理的)$|由.{1,42}(?:负责|统一|制定|批准|实施|决定|办理)|委托.*办理|按照.*规定执行|应予|包括下列|享有|批准后|实行.*的制度的|经.*批准|主管部门负责|属于|接受.*监督|负责实施|，是|，按.*规定执行',obj):continue
        if not 4<=len(obj)<=246 or not balanced(obj):continue
        link=v2=''
        both=re.match(r'([和、])(支持|鼓励|引导|倡导)(.{3,})$',obj)
        if both:
            link,v2,obj=both.groups()
            if v2==v or obj[0] in '、，和及的':continue
        if obj[0] in '、，及和的或':continue
        return (LOCAL_PAIR if v2 else LOCAL_LABEL),head,v,link,v2,obj

def local_select(text):
    from scoped_acts import lead_pieces
    for q in lead_pieces(text):
        r=local_parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]


IMPLEMENT_LABEL='制度和政策行动的记录与成效分核'
IMPLEMENT_KINDS={IMPLEMENT_LABEL}
KINDS.update(IMPLEMENT_KINDS)
IMPLEMENT_VERB=re.compile('实行|施行|推行|建立健全|建立完善|建立|健全|完善|加强|支持|鼓励|提倡|倡导|推广|开展|推进|推动|设立|设有|坚持|遵循|贯彻|推行|深化|逐步实行|组织开展|加快|强化|完善|优化|普及|探索|扶持|实行统一|引导|提倡|实行分类|落实|制定|编制')
def implementation_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced,WORD
    if not review_segment(q) or WORD.search(q):return
    if re.search('所称|是指|以下称|试验技术|警务|防治技术|发射|射程|机构备案|武力|防御|疫（菌）|技术标准|药品生产|杀虫|医药生产|病害|野生动物捕|猛兽|药品经营|诊治|采供血|浓度|安保|警报|技术防范|预警|执法装备|危险物|危险源|配制|制备|敏感信息|侦察|生物工程|种苗|操作流程|育种|技术操作|繁育|保护设施|布控|布设|技术方法|医务|防控措施|医疗救治|安全设施|临床|防控技术|技术规范|抢救|急救|装备|种子生产|救援技术|警备|化验|检测技术|隐蔽|检查站|应急处置|采集|优良品种|生产技术|实验|生物医药|试剂|下列|或者另有|前款|前项|本条第|行政处罚|责令|处分|罚款|禁止|依法追究|违反|未按|尚未|免予|免于|未依|不予|不再|不受|不能|另有|除外|另行|不履行|视为|确定为|未能|成立的|除.*外|，但|不得|之一|情形下|以外的|未经|是否|的，.*的，|经批准的|不符合|依法办理|从其规定|不适用|严禁|有权|立法目的|自公布|自本|本条例自|本规定自|本办法自|施行之日|关于|之日起',q):return
    m=IMPLEMENT_VERB.search(q)
    if not m:return
    head,verb,act=q[:m.start()],m[0],q[m.end():-1]
    if not balanced(head) or not balanced(act) or len(head)>158 or not 3<=len(act)<=211:return
    if verb in ('施行','设有') or (not head and verb in ('制定','编制','设立','贯彻','落实')):return
    if head and re.search('^(?:为|自|经|被|由|除|凡|从|因|未|依照|如|若|拟|只有|但是|或|没有|对于|是|已按|依本|依前|对未|审议|以|禁止|不|按照本|使用|提出|上述|向|协助|经由|不按|接受|要求|反对|提请)|'
                         '实行|设立|组建|成立|申请|经批准|编制|制定|承担|确定|决定|负责|督促|支持|规定|通过|未|同意|违反|登记|保证|批准|视为|委托|执行|已经|要求|拒绝|允许|鼓励|报送|计划|听取|审查|适用|完成|不宜|所需|审议|命令|统一领导|引导|接受|有权|经办|解释|采用|检查|召集|讨论|规定|选举|主持|提出|用于|责成|属于|必须|有利于|'
                         '(?:和|或|及|与|、|的|等|不|要|所|已|未|拟|有|于|以|从|及其|可|为|须|对|按|并|或|即|中由|包括|应|将|由|依法应|根据|按照|依靠|应予|予以|组织|共|有条件的)$',head):return
    if head and verb not in ('实行','坚持','遵循','推行') and not AREA.fullmatch(head) and not head.endswith(('，','地方','部门','政府','机关','地区','委员会','本市','分区','单位','有关组织','全省','全市','区内','市区','学校','机构','企业','条例','系统','组织','统筹','联合','依法','有关部门','社会','共同','市县','各乡镇','街道办事处','园区','流域','组织','行业','组织和个人','公司','联席会议','议会','街道','县','本省','市','州','区','市辖区')):return
    if re.search(r'^(?:[、和或，及与的]|办法|细则|期间|之后|以来|前|内容|工作由|条例|行为|单位|主体|机构由|的决定|的原则|有关.*要求的|条款|之前|区域内|项目的|项目由|有关的|本办法|本条例|本规定|规划的|本条)|'
                 r'(?:[、和或，及与的]|以内|范围内|期间|之后|之前|以后|以下|时|前|后|依据|的意见|的申请|的建议|的行为|条件下|为准|负责人|的单位|为主的|权限内|依照|除外|之日|予以公布)$|'
                 r'后，|前，|时，|的，|依法.*办理|等情形|除外|有下列|负责|由.*(?:实施|决定|办理|批准|确定|负责)|[（(].*以下称|依照.*办理|，(?:未经|其中|仍需|按照前|另|具体|需要|由|经|若|则|属于|依法由|其余|对其|请|本条|其他|如|当事人|并由|现|因|除|县级|市人民|可以|应|未|不得|在此|申请人)|在本.*施行|批准后|实施前|处以|自.*起施行|成立后|之前|的部门|的单位和个人|的组织|的机关|的机构|之日起|应予|适用范围|作出决定|决定是否|方可|才可|经.*批准|是由|是为了|的行为人|同时废止',act):return
    return IMPLEMENT_LABEL,head,verb,'','',act

def implementation_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        if not IMPLEMENT_VERB.search(q) or x.count(q)!=1:continue
        r=implementation_parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]


# 仅核对明文写出的地方政策行动或工作原则。政策目标另行核实。
DIRECT_KIND='专门事项的工作原则与地方行动'
DIRECT_KINDS={DIRECT_KIND}
KINDS.update(DIRECT_KINDS)
DIRECT_ACT=re.compile('坚持|遵循|实行|推行|鼓励|提倡|倡导|支持|引导|加强|保障|保护|促进|建立健全|建立|健全|完善|推进|推动|维护|落实|统筹|开展|组织实施|实施|制定|编制|提高|执行|设立|监督|审查|审议|听取|组织开展|采取|贯彻|协调|参与|协助|履行|行使|享有|承担|协同|负责|主管|适用|禁止|接受|尊重|提请|公开|公布|提供|指导')
DIRECT_PARTY=re.compile(r'(?:本[市省县州区盟旗]|自治区|特区|全[省市区州县]|街道|乡镇|政府|机关|组织|单位|部门|协会|公司|工会|机构|法院|检察院|代表团|代表|主席团|会议|成员|当事人|主任|主席|常委会|委员会|代表大会|办公室|办事处|管理局|行政局|行业协会|学校|企业|社团|个人|公民|居民|中心|社区|旅游者|消费者|劳动者|经营者|建设者|管理者|管理人|人民团体|工作人员|责任人|所有人|业主|工作|制度|管理|保障|治理|建设|发展|服务|监督|行政执法|保护|人民|公民|产品|人员|税务局|自治州|联合会|各方|双方|主体|职工|组织者|代表小组|行业|主席会议|市长|普查|地方立法|立法|全社会|城乡规划|选举|审计|财政|居委会|村委会|管理处|合作社|学校|单位和个人|行政区域内|本行政区域内|本省行政区域内|本市行政区域内)(?:依法|统一|共同|分别|直接|具体|主要|全面|积极|优先|严格|分级|定期|负责|按照职责分工|按照各自职责|按职责分工|依职权|自愿|在各自职责范围内|协同|，)?$')
def direct_parse(q):
    from duty_evidence import review_segment
    from conditional_routes import PROCEDURAL_AVOID
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q):return
    if re.search('应当|必须|不得|严禁|可以|下列|除外|但|是指|所称|属于|必须|有权|所规定|是否|有关规定执行|另有|免于|行政处罚|处罚|责令|罚款|赔偿|违反|不予|非经|不适用|刑事|应予|技术措施|警力|技术标准|处置|发射|警察|警务|器械|安防|消防设施|技术要求|防范措施|巡逻|实战|监测|试验|病虫|采集|种苗|生物|患者|临床|诊疗|毒品|涉密|爆|警戒|医疗技术|转运|抢险|抢救|应急救援|有害物|治疗|诊断|处方|预防接种|医学|动物疾病|化验|农药|救护|输血|种植|诊治|天然疫|安全保卫|设备维护|防护|试验|合成|作战|炮|灭火|病害|风险评估|侦查|公安.*巡查|边防|检查站|新技术|技术规程|国家安全|火灾|技术服务',q):return
    for m in DIRECT_ACT.finditer(q):
        actor,verb,obj=q[:m.start()],m[0],q[m.end():-1]
        if not 3<=len(obj)<=192 or not balanced(actor) or not balanced(obj):continue
        if actor:
            if len(actor)>115 or not DIRECT_PARTY.search(actor) or re.search('^(?:[为对向由从因按将经除把如随于或未被凡让与是及自]|根据|支持|鼓励|接受|依照|依法成立|通过|取得|受理|申请|建立|采取|要求|由|违反|其他|本条例|本办法|本规定|不|具体|制定|受)|，|由|关于|须|依照|采取|对.*的|取得|报送|审查|提交|设在|提请|交付|委托|指定|申请|批准|决定|涉及|通知|不.*的|配合|组织开展|协助|鼓励|行使|奖励|指导|服务于|引导|是.*的|未按|可以|按照.*进行|下达|受理|依法设立|需要|任命|协商|监督检查|实行|主持|属于|设立|履行|编制|制定|赋予|代表提出|的规定|成立|依照.*规定|交由|职责是|受.*委托|是.*机构|规定的|其他.*的',actor):continue
        elif verb not in ('坚持','遵循','提倡','鼓励','倡导','支持','加强','推进','推动','建立健全','健全','完善','维护','促进','引导','推行'):continue
        if verb in ('禁止','适用','享有','主管'):continue
        if verb=='负责' and obj.startswith(('人','的','制','部门','单位','机构','同志','领导','组织的')):continue
        if re.search(r'^(?:[，的、及与和或中为是按由对等性]|范围|区域|管理部门|工作机构|主体是|主管部门|机关|办公室|机构|职责是|委员会|单位|的规定|项目的|行政机关|负责人|工作由|部门)|(?:的|时|前|以后|期间|以后|之后|后|情况下|情形|情形之一|条件下|为准|以上|以下|境内|等|之一|除外|之日|范围内|的规定的)$|的，|后，|时，|前，|，(?:经|其|由|如|若|但|未|本|其他|属|需要|县|市|省|区|乡|涉及|主管|具体|另|任何|当事人|有关|对于|还|则|不得|应|可以|各级|对其|必要时|或者由|依照|按照|其中|特别是|有关|上级)|是指|另行规定|不适用|由.*(?:承担|负责|管理|办理|确定|制定|规定|决定|批准)|未依法|必须|不属于|按规定办理|的权利和义务|的机关|的行政区域|的部门|作为.*依据|由.*组成|及其.*部门负责|，对.*的|按照.*规定执行|有.*情形之|工作实行|范围是|职责是|权利是|情形是|办法是|，是|负责.*的职责|另有规定|是.*机构',obj):continue
        if verb not in ('坚持','遵循','提倡','鼓励','倡导','支持','引导','加强','推进','推动','履行','行使','负责','接受','实行','推行') and re.search('的.*(?:监督|管理|依法|参照|依照|按照|负责|主管|条件|履行|管理部门|组成|制定|依据|承担|实行|进行|适用|编制|建设单位|范围|提供|权限|是|应|由|委员会|规定)|[是由]|按照|作为|负责|主管|管理部门|经费',obj):continue
        if re.search('(?:的|按|由|经|委托|涉及|及其|确定|以下|为|是|，)$',actor) or re.search('^.+?(?:负责|主管|是指|依照|按照|属于|为准|依照|履行职责|具体办法另|另行|有权|不得|设在|批准后|授权|经.*批准|条件下|合同的|负有|依照本|适用于|承担责任|的范围|必须|所需|行政区域内.*[是由])',obj):continue
        if re.search('^(?:听取|督促|[0-9]|审查|依法享有|负责|采取|行使|要求|保障|【|履行)|组织和教育|交.*审议|落实.*职责|提出.*建议|报告及|自用工|按照.*规定|经.*同意|享有政治权利|国家规定|从业人员的|负有|讨论决定|代表提出|以下称|任免|关于|对所属|引导.*企业|提出.*的|检查.*代表|依托|权力机关的|有关工作.*政府|委托',actor):continue
        if len(actor)>33 and not re.fullmatch('[^，、和及]{1,23}(?:、[^，及]{1,32}){1,10}(?:等部门|主管部门|管理部门|部门|组织|单位|政府)',actor):continue
        if not actor and verb in ('支持','坚持','加强','促进') and re.search('所需|行政机关|的条件|^法律|提请|管理部门|范围|从事|，由|安全生产|成立|工作中|违反',obj):continue
        return DIRECT_KIND,actor,verb,'','',obj

def direct_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        if not DIRECT_ACT.search(q) or x.count(q)!=1:continue
        r=direct_parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,head,verb,link,second,act=direct_parse(quote) if kind in DIRECT_KINDS else implementation_parse(quote) if kind in IMPLEMENT_KINDS else local_parse(quote) if kind in LOCAL_KINDS else parse(quote)
    if kind in LOCAL_KINDS|IMPLEMENT_KINDS|DIRECT_KINDS:
        assert head+verb+link+second+act+quote[-1]==quote
        head=head or "本分句适用的主体和语境，由原条文核定"
    assert typ==kind
    names=', '.join(f'"{v}"' for v in (verb,second) if v)
    a,b=('gap','pending') if second else ('recorded','recorded')
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", [{names}], "{act}"⟩
theorem rule_{tag} (e : Evidence) (f : String → Fact) :
    ((review check_{tag} e).1 = .recorded ↔
      check_{tag}.verbs ≠ [] ∧ e.scope check_{tag}.context = .yes ∧
      e.sameSubject check_{tag}.subject = .yes ∧
      ∀ v ∈ check_{tag}.verbs, e.measure v check_{tag}.subject = .yes) ∧
    review check_{tag} {{e with outcome := f}} = ((review check_{tag} e).1, f check_{tag}.subject) :=
  ⟨recorded_iff check_{tag} e, outcome_independent check_{tag} e f⟩
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .{a}, .gap, .{b}, .pending] := by rfl'''

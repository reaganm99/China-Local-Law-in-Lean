"""核对“由……办理”分句明列的承办机构、办理环节和适用前提。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

OFFICES={
    'assembly':'人民代表大会','standing':'人民代表大会常务委员会 常务委员会 人大常委会 常委会',
    'government':'人民政府 政府','department':'部门','committee':'委员会',
    'body':'机关','agency':'机构','unit':'单位','office':'办公室 办事处 办公厅 管理局 管理处',
    'meeting':'主任会议 全体会议 主席团会议 会议','presidium':'主席团',
    'organization':'组织 团体 协会','court':'人民法院','procuratorate':'人民检察院'}
ACTIONS={
    'decision':'决定 确定 规定 认定 选定 指定 划定 核定 评定 作出',
    'approval':'批准 审批 核准 同意 审核 审查 审议 审定 讨论 表决 通过',
    'drafting':'制定 拟定 制订 拟订 编制 编写 起草 提出 制作 修订 编纂',
    'submission':'提请 报请 报送 提交 移送 转交 交付 申请 报经 推荐 提名',
    'publication':'公布 发布 公示 公告 印发 通知 告知 通报 向社会公布',
    'operation':'组织 负责 实施 管理 承担 办理 执行 落实 主持 召集 开展 受理 登记 备案 发放 颁发 签发 出具',
    'supervision':'监督 检查 调查 督促 评估 考核 核实 审计 监督检查',
    'response':'处理 协调 调解 解释 答复 解决 纠正 撤销 变更 撤回 撤消 撤换 补偿 支付 取消 返还 赔偿 收回',
    'order':'责令'}
ROLES={s:k for k,words in OFFICES.items() for s in words.split()}
STEPS={s:k for k,words in ACTIONS.items() for s in words.split()}
def options(keys):
    return '('+'|'.join(sorted(keys,key=len,reverse=True))+')'
RULE=re.compile(r'([^。；：由]{0,125})由([^，。；：由]{0,56}?)'+options(ROLES)+
                r'(统一|直接|具体|分别|共同|依职权|依法|及时|依法予以|予以|另行|另行组织|集中|负责组织|牵头|负责)?'+
                options(STEPS)+r'([^，；。：]{0,110})[，。；]')
KINDS={'明示承办与办理环节','可选承办与办理环节'}
STOP=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff]|不得|不予|不再|不能|除外|另有|未经|未能|并非|可以不|应否|是否|以下规定|前项|其他情形|之一|拒不|不必|下列|强制|武器|弹药|开枪|爆炸|侦查|执法装备|公安|刑事|司法拘留|殴打|暴力|恐怖|追究|治安|危险物品|应急处置|监控|毒品|医疗|安检|安防|预警|消防设施|安全检查|（[一二三四五六七八九十0-9]+）')
BAD_ROLE=re.compile('或者|^或|以及|和其|指定|确定|选举|根据|依照|以上的|负责|由|通知|组织的|本条例|会同|提出|审查|决定|召开|批准|提交|报送|提请|报请|申报|审核|审议|同意|规定的|监督检查|责令|通过|主持|其余|牵头|分别|推荐|受委托|委托|后报|可|需要|征求|提名|办理|申请|进行|经办|移交|接受|参加|报经|所属的|成立的|代表团|工作报告|指派|授权|履行|处理|机构的|其他|出席|审定|交付|予以|转交|按照|执行|组织编制|机关的|应当|必须|送交|报同级|报本级|材料|召集|名单')
END=re.compile(r'的|前|后|时|内|为主|情况下|条件下|情形下|的意见|后再|之日|方可|以后|之后|之前|为止|之日起|为准|下|同时|一起|按照|或者|及|和|分别|以及|之内|为|由其|时限|依据|交由')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or STOP.search(q):return
    ctx,base,role,adverb,step,tail=m.groups()
    adverb=adverb or ''
    actor=base+role
    if len(actor)>36 or re.search('负责人|协商|会议期间|推选|报告|联名|代行|产生|选派|报|交|向|须|同级其他|提交|经办|受理|出具|批准|提名|委托|分别|管理的|协助|审查|通过|讨论|同意|由|拟订|备案|过半数|建议|签署|负责|签发|解释|指定|有关的|以外|提案|委派|听取|组建|指定|通知|授权|会议的|报送|移送|请求|发放|作出|报经|起草|施行|代表大会及其|人民代表大会和|履行|配合|责成|派出人员|会同|召集|代表大会常务委员会和|、|以及|及其',actor):return
    if base.endswith(('的其他','指定','确认','相关的','提出','提名','作出')):return
    if re.search('可$|可直接$|通过$|得$|^[^，]+以$|不应$|委托$|是否$|决定$|须经$|各自$|批准$',ctx) and not ctx.endswith('可以'):return
    if step=='负责' and tail.startswith(('人','同志','组织','牵头')):return
    if step=='通过' and tail:return
    if step in ('组织','提请','提交','组织实施','召集','公布','指定','提出','委托','出具','报请') and q[-1]=='，' and tail.endswith(('委员会','机关','单位','人员','部门','政府','组织','专家','代表','机构','组织者','个人','职工','会议','成员','职员','行政区')):return
    if re.search('^(人员|人选|人负责|人提出|人指定|人签署|人批准|事项|意见的|并经|有关部门|后报|选举产生的|提出的|名单|的|的机关|后再|的机构)',tail):return
    if step in ('指定','推荐','提名','确定','选定') and re.search('作为|行使|依法|承担|组织|批准|履行|实施|负责|管理机构|管理部门|单位|机关|代表|人员|组成',tail):return
    if (adverb+step+tail).startswith(('组织的','负责人','组织人员','组织机构','负责同志','审议的','公告的','备案的','召集人','组织或者','批准的','指定的','处理的')):return
    if re.search('批准后|选举产生的|完成后|决定前|审查后|交由|审议后|通过后|审核后|审定后|会议审议|审查通过后|按照规定报|公示后|批准前|提出后',tail):return
    if re.search('联系|统一领导|或|领导并|组织有关|有权决定|组成|并|授予|选举|给予|签发|予以|召集|委派|安排|委派|推荐|提供|提出|要求|决议|组织召集|产生|联名|召开',actor):return
    if re.search('应当|需要|可能|可以|必须|不得|规定的|办法的|审核的|编制的|实施的|通过的|提出的|受理的|发布的|设立的|选举的|组织的|负责的|召集的|管理的|承担的|审议的|批准的|分管|提名的|确定的|决定的|指定的|选定的|选派的|牵头的|起草的|制定的|解释的|主持的|执行的',step+tail):return
    if step=='组织' and re.search('专家组$|有关人员$|领导小组$|委员会$|技术人员$|等单位$|机构$|等部门$',tail):return
    if (step+tail).startswith(('负责人','组织者','组织机构','组织成员','组织负责人','组织代表','负责部门','工作人员','责令其','管理人','召集人','管理者','组织实施后')) and not (step=='责令' and len(tail)>1):return
    if role in ('委员会','主席团','机构','部门','组织','单位','会议','机关') and actor.startswith(('各级政府及','有关单位和','会议期间','各级人民政府及','市人民代表大会代表','有关部门及','依照','代表联名')):return
    if BAD_ROLE.search(actor) or re.search(r'应当|必须|可以|准予|另由|未经|指定的|报请|提名的|按照|根据|依据',tail):return
    if ctx.endswith(('自','事','理','源','原','经','授予','不','所','准','除','已','未','向','归','为','理由','具有','享有','不再','也不','交','须经','尚未','应否','是否','同意','建议','决定','认为','不应','不宜','均不','凡','设立','包括','规定','是')):return
    if '可以' in ctx and not ctx.endswith(('可以','也可以','还可以')):return
    if re.search('委托|认为|须经|不必|不需|无需|只有|经其|未经|参照|应由.*的|要求|拟由|下述|以免|拒绝',ctx):return
    if ctx.count('，')>4 or any(p.count(a)!=p.count(b) for p in (ctx,actor,tail) for a,b in [('（','）'),('《','》'),('(',')'),('“','”')]):return
    if tail.startswith(('的','后','前','时','下','或','与','及','并由','和','或者','所','、','或是','主席','委员','组成','权限','决定的','会议的','以前','以后','之日','方可','由','交由','报经','后再','意见的','人员','工作的','方案的','处理的','办法的')):return
    if re.search(r'(?:批准|规定|确定|审查|审核|审议|同意|决定|指定|公布|通过|选举|设置|管理|提名|组织|制定|负责|认可)的',step+tail):return
    if END.search(tail) and any(END.fullmatch(tail[i:]) for i in range(max(0,len(tail)-5),len(tail))):return
    if len(actor)<3 and role not in ('政府','部门','机关','单位','组织','机构','会议'):return
    if not ctx and not tail:return
    if not tail and q[-1]=='，' and step in ('负责','组织','进行','提请','管理','召集','责令'):return
    if step in ('责令','作出','组织','提请','申请','报经','提出','报请','撤销','划定','发放','推荐','提名') and not tail:return
    if any(v in tail for v in ('后由','前由','后报','后经','应予','的机构','的部门','批准后','通过后','审议后','审核后','决定后','同意后','公布后')):return
    if '和' in actor and not re.search('城乡|住房和|文化和|和旅游|和信息|和社会|和自然|和改革|和农村|和保障|和草原|和环境|和林业|和管理|和体育|和水务|和城市|计划和|和建设|和规划',actor):return
    return ('可选承办与办理环节' if ctx.endswith('可以') else '明示承办与办理环节'),ctx,base,role,adverb,step,tail

def select(text):
    if '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1100 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

NAMED_ROLE_KINDS={'原句承办机关与指定办理环节','原句可选承办机关与办理环节'}
KINDS.update(NAMED_ROLE_KINDS)
NAMED_STAGE=re.compile(r'((?:可以|应当|必须)?)由([^，,。；;：:由]{0,48}?)'+options(ROLES)+
    r'(依法予以|统一组织|依法组织|另行组织|向社会|统一|直接|具体|分别|共同|依职权|依法|及时|予以|另行|集中|负责组织|牵头|负责|依照有关规定|按照有关规定|按照规定)?'+
    options(STEPS))
def named_stage_parse(q):
    from local_referrals import basis_safe
    m=NAMED_STAGE.match(q)
    if not m or not basis_safe(q):return
    ctx,base,role,adv,step=m.groups()
    tail=q[m.end():]
    actor=base+role
    if len(actor)>48 or not basis_safe(actor) or not basis_safe((adv or '')+step+tail):return
    if re.search('(?:^或者|^或|^自贸区以外|在(?!地)|征兵|成立|施行|委派|委任|国家机关工作人员|办完|当事人|及其常务委员会|起草|拿到|向|^相关的|按照|受托|任命|授权|[^区市县州]的|同意|提名|主持|负责|指定|委托|同级的|政府确定|提出|代表大会代表|组成人员|通过|报请|提交|提请|报送|邀请|依照|经办|移交|指派|代理|委派|批准|审议|要求|决定|审查|组成|召开|组织.*参加|成立|牵头|进行|确认|选举|安排|召集|制定|受理|担任|和其他|需要|会同|领导|组织实施|分级|可以|共同|报经|负责人|部门及|办理|设立|公布|发布|部门或者|协助|机关或|以及|根据|人民政府和|机关、|本条|通知|聘请|指定|派出|协商|出席|确定|调查|实施|委派|形成|主持|协同|提议|[，：]|承办|[及和与、]$)',base):return
    if not base and role in ('组织','会议','机构','部门','机关','单位','委员会','办公室','政府'):return
    if step in ('组织','负责','作出','承担','管理','实施','发放','执行','办理','主持','协调','受理','指派','提出','确定','交付','处理','提交','提请','负责组织','指定') and not tail:return
    if re.search('征兵|训练|戒严|武装|军事|征集|行政强制|刑事|侦查|追究|缴获|公安|保密|警|医|药|毒|治安|国家安全|火工|爆|武|枪|动员|民兵|安防|防护|防范|安全检查|生物|军|战时|验收技术|动物|疫|传染|血|防空|安检|监视|监控|网络|放射|病害|实验|诊断|兽|植物|样品|检测|菌|种苗|繁殖|检验|操作|病虫|防治|有害|品种|危险|枪|救治|射击|防盗|恐怖|实验室|弹药|化学',q):return
    if tail and re.search('^(?:的|人|制|后|事项|机关|部门|单位|工作机构|通过的|并由|期限|前|时|以下|下列)|[，；。]|不得|除.*外|另有|前项|但|其他|由.*决定|关于|权力|另行规定的|是指|以下|以上|[^，]的[，。]|(?:的|后|时|内|之日|以来|期间|同时|之中|之日起|之前|之后|之前|期限|[、及和与或]|之内|为准|为主|结果|之一|由|前|如下|如下事项|负责|会同|程序|前提下|权限|职权|区间|等)$',tail):return
    if step=='责令' and not re.fullmatch('(?:限期|立即|停止违法行为，)?(?:改正|整改|纠正|改正违法行为|停止违法行为|恢复原状|补办手续|退还|停止侵害)',tail):return
    return ('原句可选承办机关与办理环节' if ctx=='可以' else '原句承办机关与指定办理环节'),ctx,base,role,adv or '',step,tail
def named_stage_select(text):
    if '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for sentence in re.split('[。；;]',x):
        for m in NAMED_STAGE.finditer(sentence):
            pre=sentence[:m.start()]
            if re.search('^(?:由[^，]{0,50}的)|不得|不应|不是|不予|不能|不再|禁止|不必|除外|应否|是否|未经|无需|无须|无需|但|免于|否决|拒绝|不由|可以不|不宜|原则上|无权|否定|未经|依照.*规定的其他|已经|本应|许可的|未按|其他情形|另有规定|可以.{1,20}$|(?:可|应|所|理|案|事|原|缘|借|按|能|根据|须|认为|被|规定|与|经|受|含|自|非|无|其他|已经|已|如|需|不|未|自由|必须经|是|指|让|因|责任|检查|以|之前|或者|除)$',pre):continue
            action=re.split('[，,：:]',sentence[m.end():])[0]
            if re.search('^(?:的|负责的|实施的|人|制|通过的|前|后|权|条件|确定的|职权|权限|范围|期限|时|事项|或者|之日|工作机构|下列|规则|会议|机构|机关|组织的|人员|部门)|的$|(?:后|前|时|后方可|后报|之一|之日起|后再|后由|后向|为准|为主|之内|之日|期间|同时)$|共同.*的|，但|不予',action):continue
            if re.search('另有规定|除外|，但|依据.*的决定|不同意|的由|的其他|不按照|不予|不得|交由.*的，|由.*的事项|是否',sentence[m.start():]):continue
            if re.search('监督下|^下|的(?:重大事项|条例|立法项目|决定|报告|规定|文件|议案|事项|批准|程序|地方性法规|人员|申请|情形|计划|方案|其他|方式|办法|责任|材料|期限|意见|命令|目录|权利|通告|建议)|^(?:的|和|及|或者|人员|期限|名单|权|职责|授权|内容)|后方|自.*之日起',action):continue
            if m[5]=='负责' and action.startswith(('人','的','制')):continue
            for q in dict.fromkeys([m[0]+action,m[0]]):
                if x.count(q)!=1:continue
                z=named_stage_parse(q)
                if z:return [z[0],q,list(map(len,z[1:]))]

LOCAL_PARTY_GROUPS={
 '单位 个人':['任何单位和个人','任何单位或者个人','任何单位、个人','单位和个人','单位或者个人','单位或个人','单位、个人','个人和单位','个人或者单位'],
 '个人 组织':['任何个人和组织','任何组织和个人','任何组织或者个人','组织和个人','组织或者个人','个人或者组织','个人和组织','组织、个人'],
 '公民 法人 其他组织':['公民、法人和其他组织','公民、法人或者其他组织','公民、法人、其他组织'],
 '企业 事业单位':['企业、事业单位','企业和事业单位','企业事业单位','企事业单位'],
 '国家机关 事业单位':['国家机关、事业单位','国家机关和事业单位'],
 '机关 团体':['机关、团体','机关和团体'],
 '机关 团体 企业 事业单位':['机关、团体、企业、事业单位','机关、团体、企业事业单位','机关、团体、企事业单位'],
 '事业单位 社会团体':['事业单位、社会团体','事业单位和社会团体'],
 '机关 事业单位':['机关、事业单位','机关和事业单位'],
 '法定代表人 主要负责人':['法定代表人或者主要负责人','法定代表人或主要负责人','法定代表人、主要负责人'],
 '直接负责的主管人员 其他直接责任人员':['直接负责的主管人员和其他直接责任人员','直接负责的主管人员及其他直接责任人员','直接负责的主管人员、其他直接责任人员'],
 '直接负责的主管人员 直接责任人员':['直接负责的主管人员和直接责任人员','直接负责的主管人员及直接责任人员'],
 '劳动者 用人单位':['劳动者和用人单位','用人单位和劳动者','用人单位与劳动者','劳动者与用人单位'],
 '生产者 经营者':['生产者和经营者','生产者、经营者','生产者或者经营者'],
 '单位 成年人':['任何单位和成年人','单位和成年人'],
 '居民委员会 村民委员会':['村民委员会、居民委员会','居民委员会、村民委员会','居民委员会和村民委员会','村民委员会和居民委员会','居民委员会或者村民委员会','村民委员会或者居民委员会'],
 '中小学校 幼儿园':['中小学校、幼儿园','中小学校和幼儿园'],
 '学校 幼儿园':['学校、幼儿园','学校和幼儿园'],
 '学校 工作单位':['学校、工作单位','学校和工作单位'],
 '父母 其他监护人':['父母或者其他监护人','父母或其他监护人','父母和其他监护人'],
 '生产经营单位 其他生产经营者':['生产经营单位和其他生产经营者','生产经营单位、其他生产经营者'],
 '企业事业单位 其他生产经营者':['企业事业单位和其他生产经营者','企业事业单位、其他生产经营者','企事业单位和其他生产经营者'],
 '职工 企业':['职工和企业','职工与企业','企业与职工','企业和职工'],
 '乡镇人民政府 街道办事处':['乡镇人民政府、街道办事处','乡（镇）人民政府、街道办事处','乡镇人民政府和街道办事处','乡（镇）人民政府和街道办事处'],
 '人民法院 人民检察院':['人民法院、人民检察院','人民法院和人民检察院','人民法院或者人民检察院'],
 '人民法院 监察委员会 人民检察院':['监察委员会、人民法院、人民检察院','监察委员会、人民法院和人民检察院']}
LOCAL_PARTY_LINKS=['企业','邮政企业','快递企业','部门','有关部门','主管部门','行政机关','国家机关','医疗机构','医疗卫生机构','医疗卫生单位','单位','用人单位','执法机关','行政执法机关','组织','行业协会','经营单位','学校','社会团体','人民政府','乡镇人民政府','工会','慈善组织','事业单位','企业事业单位','委员会']
LOCAL_PARTY_INDEX={s:(items.split(),False) for items,alts in LOCAL_PARTY_GROUPS.items() for s in alts}
LOCAL_PARTY_INDEX.update({who+'及其'+member:([who,member],True) for who in LOCAL_PARTY_LINKS for member in ['工作人员','从业人员','负责人','主要负责人','成员','组成人员','分支机构','有关部门','下属单位']})
LOCAL_PARTY_RE=re.compile('|'.join(map(re.escape,sorted(LOCAL_PARTY_INDEX,key=len,reverse=True))))
LOCAL_PARTY_KINDS={'列举的两种以上主体身份','单位和所属人员的关联身份'}
KINDS.update(LOCAL_PARTY_KINDS)
LOCAL_PARTY_INTRO='''import Std

/- 仅核对所列主体身份。身份以原条限定的范围为准，先核对前置限定及具体案涉对象。
   对于“及其”，除机构本身外，人员或内设单位必须与该机构有经核实的归属关系。
   列举不代表封闭清单，未列出不推出条款不适用。共同事项仍须另行检验各方，不由单方身份推出共同义务已履行。 -/
namespace LocalLaw.Supplement

'''
def local_party_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in LOCAL_PARTY_RE.finditer(src):
        q=m[0];left=src[:m.start()];right=src[m.end():]
        if src.count(q)!=1 or any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        if left.rfind('《')>left.rfind('》') or re.match('(?:信息|资料|隐私|档案|账户|账号|名义|标识|名称|登记表|事项|身份|公章|数据|所得|经营者|岗位|权利|档案|财产|资格|子女|代表|之间|生活|用户|工作|行为|地址|信用|制度|组织机构|权益|评选|标准|资源|利益|使用权|经济组织|组织和领导|组成人员|组织实施|管理|职务|职工|法定代表人|职责|责任|证明|本人|负担|证件|职能|财务|财产|团体会员|文化|负责人|法人|成员|的负责人|的工作人员|的代表|的成员|及其|部门|批准|领导|审批|执行|选举|召集人)',right):continue
        if q.startswith('机关') and re.search('行政|军事|司法|执法|审判|公安|检察|国家|自治|监察|监督|权力|党政|主管',left[-2:]):continue
        if q.startswith('组织') and re.search('实施|负责|开展|应当|共同|统一|或|工作|不得|必须|依法|可以|领导|并|本级|机构|参加|及时|政府|部门|委员会|积极|主管|加强|指导|督促|协调|需要|研究|支持|推动|鼓励|个人|由其',left[-2:]):continue
        if q.startswith('单位') and re.search(r'(企事业|经营|事业|生产|建设|工作|用人|用工|经营者|经营性|个人|所在|社会|责任|使用|管理|施工|建设|有关|其他|用血|设计|相关|服务|收集|产权|维护|排污|所有权|权利|成员|法人|医疗|权属|文物保护|国有|所属|主管|运输|委托|事业|责任|组织)$',left):continue
        if '企业' in q and re.search('私营|国有|中小|快递|邮政|外商|生产|经营|有关|投资|支持私营|金融|集体|个人独资',left[-2:]):continue
        if q in ('企业事业单位','企事业单位') and right.startswith(('和其他','、其他')):continue
        if q in ('企业事业单位','企事业单位') and not re.match(r'^(?:应当|必须|不得|可以|有权|要|依法|负责|[、，。；]|以及|及|和|或者|等|的|在|违反|应)',right):continue
        roles,linked=LOCAL_PARTY_INDEX[q]
        if linked and q.startswith(('部门','委员会','单位','组织','经营单位')) and left and not re.search('[，。；、：]|机关|行政|主管|相关|有关|所属|其他|社会|工作|同级|监督管理|各|其|各级|的|违反|本|以及|对|与|和|条$',left[-2:]):continue
        return ['单位和所属人员的关联身份' if linked else '列举的两种以上主体身份',q,[len(roles),int(linked)]]
def local_party_render(tag,kind,quote):
    roles,linked=LOCAL_PARTY_INDEX[quote]
    if linked:
        cond=f'(status "{roles[0]}" = true ∨ (status "{roles[1]}" = true ∧ affiliation "{roles[0]}" = true))'
        decl='(status affiliation : String → Bool)'
        call='status affiliation'
        tests=f'''example : party_{tag} true (fun x => x == "{roles[1]}") (fun _ => true) = true := by decide
example : party_{tag} true (fun x => x == "{roles[1]}") (fun _ => false) = false := by decide
example : party_{tag} true (fun x => x == "{roles[0]}") (fun _ => false) = true := by decide'''
    else:
        cond='('+' ∨ '.join(f'status "{r}" = true' for r in roles)+')'
        decl='(status : String → Bool)'
        call='status'
        tests=f'''example : party_{tag} true (fun x => x == "{roles[0]}") = true := by decide
example : party_{tag} true (fun x => x == "{roles[-1]}") = true := by decide
example : party_{tag} true (fun _ => false) = false := by decide
example : party_{tag} false (fun _ => true) = false := by decide'''
    return f'''def party_{tag} (qualified : Bool) {decl} : Bool :=
  decide (qualified = true ∧ {cond})
theorem rule_{tag} (qualified : Bool) {decl} :
    party_{tag} qualified {call} = true ↔ qualified = true ∧ {cond} := by simp [party_{tag}]
{tests}'''

DEPT_DOMAINS='供水 节约用水 用水 排水 平安建设 空中交通 教育 卫生 卫生健康 卫生和计划生育 卫生计生 计划生育 交通 公安机关交通 公安交通 农业 农业农村 兽医 畜牧兽医 畜牧 农牧 林业 草原 林业和草原 农林 林草 交通运输 道路运输 水路运输 航运 海事 港口 公路 航道 自然资源 国土资源 城市规划 城乡规划 规划 建设 住房和城乡建设 住房城乡建设 住房保障 水利 水 环境保护 环保 生态环境 价格 发展改革 发展和改革 财政 民政 人力资源和社会保障 人力资源社会保障 劳动和社会保障 劳动保障 劳动 人事 社会保险 司法 司法行政 法制 市场 工商 工商行政 食品药品 药品 食品 医疗保障 卫生计生 中医药 中医 经济和信息化 地质矿产 矿产 渔业 海洋 海洋与渔业 海洋和渔业 测绘 科学技术 科技 文化 文化和旅游 旅游 体育 广播电视 信息产业 文化市场 新闻出版 出版 电影 档案 文物 商务 统计 审计 商业 电力 能源 石油 天然气 园林绿化 绿化 城市 市政 市容 环境卫生 房地产 房产 土地 城市绿化 无线电 通信 广播电影电视 气象 应急管理 安全生产 质量技术监督 质量技术 消防 救灾 退役军人事务 人民防空 人防 人民防空工作 人民防空工程 国防教育 知识产权 版权 金融 反洗钱 外汇 外事 税务 保密 物业 经济贸易 经济 经济综合 地震 宗教事务 宗教 民族事务 民族 监狱 监狱管理 城市管理 公共交通 民航 邮政 盐业 烟草专卖 水土保持 市政设施 园林 林业和草原 畜牧业 绿化市容 粮食 药品和医疗器械 食品安全 房屋 城乡建设 红十字事业'.split()
DEPT_FORMS='行政主管部门 行政管理部门 行政部门 主管部门 监督管理部门 管理部门 行政主管机关 主管机关 行政管理机关 管理机关 主管机构 管理机构 监督机构 管理委员会 行政机关'.split()
DEPT_PATTERN=re.compile('('+'|'.join(sorted(set(DEPT_DOMAINS),key=len,reverse=True))+')('+'|'.join(sorted(DEPT_FORMS,key=len,reverse=True))+')')
DEPT_EFFECT=['审核批准','审查批准','审核同意','审查同意','批准','许可','同意','备案','审核','审查','登记','核准','认定','授权','核发','颁发','指定','确认','审批','决定','受理','委托','公布','验收']
DEPT_KINDS={'部门的职能领域与原文称谓','指定领域的行政办理机关与行为'}
KINDS.update(DEPT_KINDS)
DEPT_INTRO='''import Std

/- 核对条文中指定的职能领域、机构类型或相应的办理环节。仅限该称谓，机构改革前后对应关系需查证。
   subject 为经核对的候选机构，competent 按机构、领域、类型核验行使职能的依据。辖区、层级和条内前提应先认定。
   明列办理动作时，另查同一机构对本件该项行为的肯定记录。无记录只表示未核实。
   本分支不判断是否必须办理、否定情形是否成立，亦不据称谓确定其他权限或操作方法。 -/
namespace LocalLaw.Supplement

'''
def dept_parts(q):
    m=DEPT_PATTERN.match(q)
    if not m:return
    area,form=m.groups()
    op=q[m.end():]
    if op and op not in DEPT_EFFECT:return
    return area,form,op
def dept_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    matches=[]
    for m in DEPT_PATTERN.finditer(src):
        l=src[:m.start()];r=src[m.end():]
        if l.rfind('《')>l.rfind('》') or re.search('人民|道路|防空|自然|公共|业务|农产品|城乡|牲畜|水生|产品质量|林业和|畜牧|医疗|种植|动物|交通|人民政府负责|专项|技术|科学|职业|保护|安全|车辆|环境|计划|房屋|项目|卫生|社会|经济和|行政|工程|应急|有关的|国防|人力资源和|城市|高等|船舶|建设工程|轨道|军队|工业和|财产|进口|物价|林|种|食品药品|价格|体育|铁路|道路交通|出入境|农业|劳动|矿产|旅游|公安|专业|水|城乡|防汛|民航|相关行业|财政',l[-2:]):continue
        q=m[0]
        op=next((s for s in DEPT_EFFECT if r.startswith(s)),'')
        if op and not re.search('不|未|无须|未经|无需|不得|禁止|非法|擅自|没有|不再|不需|可以不|免于|无权|尚未|未获',re.split('[。，；：]',l)[-1]) and not re.match('或者|或|和|、|文件|表|书|事项|制度|范围|权限|项目|手续|程序|条件|证|取消|不予|不同意|意见|结果|行为|规定|以外|之外|的除外',r[len(op):]):q+=op
        if re.match('^(?:所属|指定的机构|的工作人员|工作人员|的负责人|负责人|派出|的派出|的下属|下属|的指定机构|所属的|下设|的下设|的所属|的委托|的上级|的领导|的监督机构|的下级|的办事机构)',r):continue
        if src.count(q)!=1 or any(rx.search(q) for rx in (SKIP,EXTRA,FILTER)):continue
        area,form,act=dept_parts(q)
        matches.append(['指定领域的行政办理机关与行为' if act else '部门的职能领域与原文称谓',q,[len(area),len(form),len(act)]])
    return max(matches,key=lambda z:bool(z[2][-1]),default=None)
def dept_render(tag,kind,quote):
    area,form,op=dept_parts(quote)
    cond=f'inScope = true ∧ competent subject "{area}" "{form}" = some true'
    if op:
        cond+=f' ∧ action subject "{op}" = some true'
    decl='(subject : Nat) (inScope : Bool) (competent : Nat → String → String → Option Bool)'
    if op:decl+=' (action : Nat → String → Option Bool)'
    arg='subject inScope competent'+(' action' if op else '')
    pos=' (fun i _ => some (i == 1))' if op else ''
    extra=f'''\nexample : dept_{tag} 1 true (fun _ _ _ => some true) (fun i _ => some (i == 2)) = false := by decide''' if op else ''
    return f'''def dept_{tag} {decl} : Bool :=
  decide ({cond})
theorem rule_{tag} {decl} :
    dept_{tag} {arg} = true ↔ {cond} := by simp [dept_{tag}]
example : dept_{tag} 1 true (fun _ a f => some (a == "{area}" && f == "{form}")){pos} = true := by decide
example : dept_{tag} 1 true (fun _ _ f => some (f == "其他机构")){pos} = false := by decide
example : dept_{tag} 1 true (fun _ _ _ => none){pos} = false := by decide
example : dept_{tag} 1 false (fun _ _ _ => some true){pos} = false := by decide{extra}'''

REL_BIND={
 '其所在单位':('单位','归属'),'所在单位':('单位','归属'),'本人所在单位':('单位','归属'),'所在学校':('学校','归属'),'所在企业':('企业','归属'),'所在组织':('组织','归属'),'所在机构':('机构','归属'),'所在社区':('社区','归属'),'所居住的社区':('社区','居住地'),
 '用人单位':('单位','用工关系'),'用工单位':('单位','用工关系'),'工作单位':('单位','工作关系'),'原工作单位':('单位','原工作关系'),'原单位':('单位','原归属'),
 '本单位':('单位','本单位'),'本部门':('部门','本部门'),'本系统':('系统','本系统'),'本机关':('机关','本机关'),'所属单位':('单位','隶属'),'所属部门':('部门','隶属'),'上级机关':('机关','上级'),'上级部门':('部门','上级'),'下级人民政府':('人民政府','下级'),'本级财政预算':('财政预算','本级'),'同级财政预算':('财政预算','同级'),'本级财政':('财政','本级'),'同级财政':('财政','同级'),
 '会同有关部门':('部门','会同'),'会同其他有关部门':('部门','会同'),'会同相关部门':('部门','会同'),'会同有关单位':('单位','会同'),'会同其他部门':('部门','会同'),
 '协调有关部门':('部门','协调'),'协助有关部门':('部门','协助'),'配合有关部门':('部门','配合'),'配合相关部门':('部门','配合'),'组织有关部门':('部门','组织'),'督促有关部门':('部门','督促'),'通知有关部门':('部门','通知'),'指导有关部门':('部门','指导'),'商有关部门':('部门','商议'),'征求有关部门意见':('部门','征求意见')}
REL_MARK=re.compile('|'.join(sorted(REL_BIND,key=len,reverse=True)))
REL_WORK={'会同','协调','协助','配合','组织','督促','通知','指导','商议','征求意见'}
REL_LOCAL_KINDS={'条款指定单位与人员的关系','有关部门协作的角色与方向','本级和同级财政归属'}
KINDS.update(REL_LOCAL_KINDS)
REL_LOCAL_INTRO='''import Std

/- 只核对主体间的关系。候选机构、人员、预算、主管主体和参照对象使用同一案件中已核实的标识。
   归属按人员到单位查询，隶属按主管主体到所属单位查询。协作关系按原文动作从主办方指向相关方。
   财政条款比较实有级别与参照级别，不由层级相同推出资金已经落实。未取得记录不认定关系成立。
   代词所指、具体事由、时间和例外另核。 -/
namespace LocalLaw.Supplement

'''
def rel_local_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    choices=[]
    for m in REL_MARK.finditer(src):
        q=m[0];left=src[:m.start()];right=src[m.end():]
        if src.count(q)!=1 or any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        if left.rfind('《')>left.rfind('》') or re.search('(?:非|除了|不得|不再|并非|是否|未|未能|不|无|未与|除|没有|不能|无需|不是|曾经|未经|禁止|不得以|原|非本|违反|拒绝|不予|其他|原来|曾在|一个|无固定|有无|变动|变更|另有|外地|离开|原来所在|与原|同意|无须|未按规定)$',left):continue
        if re.match('以外|之外|另有|除外|不存在|不明|没有|解散|撤销|撤并|不具备|未|以外|变动|变更|撤消|解体|破产|被撤销|被吊销|组织法|关系终止|迁移|终止|的除外',right):continue
        obj,op=REL_BIND[q]
        if q.startswith('商') and re.search('工商|外商|协|经|工|电|从|磋',left[-1:]):continue
        if op in REL_WORK and re.search('没有|不再|未能|未经|拒不|不予|拒绝|未按|未及时|不履行|是否|未予|禁止|不按照',re.split('[，。；：]',left)[-1]):continue
        if op in ('本单位','本部门','本系统','本机关') and left.endswith(('基','成','样','标','副')):continue
        kind='有关部门协作的角色与方向' if op in REL_WORK else '本级和同级财政归属' if obj.startswith('财政') else '条款指定单位与人员的关系'
        choices.append([kind,q,[len(obj),len(op),int(op in REL_WORK)]])
    return max(choices,key=lambda c:c[-1][-1],default=None)
def rel_local_render(tag,kind,quote):
    obj,op=REL_BIND[quote]
    if obj.startswith('财政'):
        return f'''def budgetMatch_{tag} (reference actual : Nat) (item : String) (sameJurisdiction : Bool) : Bool :=
  decide (reference = actual ∧ item = "{obj}" ∧ sameJurisdiction = true)
theorem rule_{tag} (r a : Nat) (k : String) (j : Bool) :
    budgetMatch_{tag} r a k j = true ↔ r = a ∧ k = "{obj}" ∧ j = true := by simp [budgetMatch_{tag}]
example : budgetMatch_{tag} 2 2 "{obj}" true = true := by decide
example : budgetMatch_{tag} 2 3 "{obj}" true = false := by decide
example : budgetMatch_{tag} 2 2 "{obj}" false = false := by decide'''
    cond=f'category b "{obj}" = true ∧ relation a b "{op}" = some true'
    if op=='会同':cond='a ≠ b ∧ '+cond
    decl='(a b : Nat) (category : Nat → String → Bool) (relation : Nat → Nat → String → Option Bool)'
    return f'''def linkedEntity_{tag} {decl} : Bool := decide ({cond})
theorem rule_{tag} {decl} :
    linkedEntity_{tag} a b category relation = true ↔ {cond} := by simp [linkedEntity_{tag}]
example : linkedEntity_{tag} 2 3 (fun _ t => t == "{obj}") (fun x y _ => some (x == 2 && y == 3)) = true := by decide
example : linkedEntity_{tag} 3 2 (fun _ t => t == "{obj}") (fun x y _ => some (x == 2 && y == 3)) = false := by decide
example : linkedEntity_{tag} 2 3 (fun _ _ => true) (fun _ _ _ => none) = false := by decide'''

INTRO='''import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

'''

def render_clause(tag,kind,quote):
    if kind in REL_LOCAL_KINDS:return rel_local_render(tag,kind,quote)
    if kind in DEPT_KINDS:return dept_render(tag,kind,quote)
    if kind in LOCAL_PARTY_KINDS:return local_party_render(tag,kind,quote)
    label,ctx,base,role,adverb,step,tail=named_stage_parse(quote) if kind in NAMED_ROLE_KINDS else parse(quote)
    assert label==kind
    office=ROLES[role]
    phase=STEPS[step]
    optional=ctx.endswith('可以')
    unused='.unused' if optional else '.missing'
    a=', '.join('.matched' if v==office else '.wrongOffice' for v in ['government','department','standing'])
    b=', '.join('.matched' if v==phase else '.wrongStep' for v in ['order','decision','approval','publication','operation'])
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", {str(optional).lower()}, .{office}, "{base+role}", .{phase}, "{adverb+step+tail}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, {unused}, .pending, {a},
     {b}] := by rfl'''

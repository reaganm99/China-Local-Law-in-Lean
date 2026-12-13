"""一个规范词下的主体、适用语境、明示方式与行为。保留复杂行为的整体含义。"""
import re
from consequence_checks import ordinary,source,balanced
OPS={'应当':'duty','必须':'duty','不得':'ban','禁止':'ban','严禁':'ban','有权':'right','可以':'choice'}
ANS={'duty':('performed','missing'),'ban':('forbiddenAct','noSuchAct'),'choice':('chosen','notChosen'),'right':('exercised','unusedRight')}
NAMES={'duty':'履行义务','ban':'禁止行为','choice':'选择办理','right':'行使权利'}
LABEL={(m,has):('限定方式与' if has else '适用语境与')+v for m,v in NAMES.items() for has in (True,False)}
KINDS=set(LABEL.values())
WORD=re.compile('应当|必须|不得|禁止|严禁|可以|有权(?!人|利|属|机关|机构|部门|单位|组织|企业|证|的|方|代表|转让|登记)')
MANNER=re.compile('^(?:依法及时|依法主动|依法公开|及时主动|无正当理由|未经许可|未经批准|未经同意|擅自|及时|依法|如实|主动|立即|定期|按期|按时|免费|无偿|书面|直接|自行|共同|分别|自愿|优先|事先|公开|严格|逐级|同步|统一|独立|全面|合理|适时|依规|及时向社会公开)')
DROP=re.compile('下列|本条第|前款|前条|上款|前项|上述|前述|后款|第一项至|以下情形|所称|是指|其中之一|但|免于|不受|另有|例外|除外|无需|无须|免予|不需要|不适用|不必|不再|不用|不予|不承担|不符合规定的除外|无权|不执行|不可以|不应当|不得不|可以不|可以免|不论是否|能否|是否|如有|[：:；;]|追究|处分|刑事|犯罪|处罚|处以|罚款|责令|定义|所指|视为|指的是|或有权|有权利|不得以外|有权取得的|明知|应当知道|不属于|不得已|除非|不履行|不接受|应当予以的|未依法|按照本款|应当或者|符合以下|有下列|也就是说|以下列|本款|依据前|以下简称|未按照|应当承担的|没有按照|应当具备的|法律法规另有|规定应当|依法应当|本条例中|违反.*规定的行为')
def standard(q):
    if not ordinary(q) or DROP.search(q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    w=marks[0]
    pre,op,act=q[:w.start()],w[0],q[w.end():-1]
    if not (2<=len(pre)<=145 and 2<=len(act)<=192):return
    if not balanced(pre) or not balanced(act):return
    if pre.endswith(('不','的权利','依法必须','无','认为','是','属于','或者','或','系','未','享','所有','禁止','按规定','对于','因','为','有','，但','指','按照','以及','涉及','任何','具有','尚未','一律不得','其他','履行','解释','下','除了','规定的','认定为','在','依照','依法应','和','与','其','按','适用','提出','知道','说明','属于','所','部分的','如','作为','不得','比如','将','由')):return
    if pre.startswith(('其中','或者','再','并','但是','且','分别','同时也','以上','其他事项','属于','这一','有下','还','包括','认定','依照前','所称','即','下列','第（一）','（一）','（二）','（三）','有权')):return
    if re.search('之[一二三]的，.*的，|没有履行|擅自|未能|不得|义务的，|本应|以为|不能|拒绝|不按照|无法|未.*按照.*规定|要求.{1,20}按照|违反.*规定，|法定.*之外|分别为|对于.*所作|第[一二三四五六七八九十]+条.*规定的，|符合.*情形|不按规定|以外，|没有履行|作出决定的|对其.*行为.*，',pre):return
    if act.startswith(('，','、','等','的','或','和','且','为其所','而','在内','应当','以及','再由','从其','是指','是由','是依法','可以','由其自行','取得的','予以的','后','同时具备的','适用的','提交的','履行的','进行的')):return
    if act.endswith(('的','前','时','后','等','其中','期间','之日','之日起','之一','以上的','情况下','以外','除','或','并','之时','之后','之前','的行为','的情形','的情况','的规定除外','范围内的')):return
    if re.search(
            '的，|，若|，如|，由|，经|，向其|，其|，对其|，不|，否则|，则|，有|，尚|，另|，也|，各|，按照前|，未|，按照本|，确需|，需要|，在|，同|，市|，县|，区|，省|，对于|，发生|，应|，可|，又|，按|，本|，其他|，有关|，还|，而|，由其|，及其|，前|，后|，因|，对[^，]{0,24}，|，或者|，除|'
            '，依法由|，必要时|，对方|之日起|，上|，未经|，并由|，遇有|，如有|，该|，由此|，经其|，符合|，视|，以外|，随|时，|后，|前，|才可|方可|另行规定|不履行|视同|依照前|所列.*事项|而未|情形之一|对于本|可以由|未按', act):return
    if op in ('禁止','严禁') and (not pre.endswith('，') or act.startswith(('性','的','区域','范围','规定','标志'))):return
    context,_,party=pre.rpartition('，')
    if not balanced(party) or not balanced(context):return
    if len(party)==1 or party in ('也都','还应','并且','同时','此外','因此','一般','原则上','一般也','也都','其中','还应当'):return
    if not party and not context:return
    if re.search('，[^，]{1,22}(?:由|另行|应予|负责|不再|为准|办理|归属)|主体是|以外的，|依照其规定|才准|应当知道|属于|视同|经其|不认为|依照本规定第.*条的',act):return
    if party.endswith(('的','时','后','前','期间','中','范围内','区域内','情形下','对','应','规定','属于','要求','有关','已','如果','还','必须','暂不','或','或者')):return
    if party.startswith(('属于','并且','建议','对于','例如','以便','其中','至','以','当','但','未','通过','方可','对于','对未','作为','以及')):return
    if not context and (len(party)<2 or party.startswith(('由','如果','凡是','如','依照','根据','按照','对','对于','凡','未经','未按照','按照前','在'))):return
    if not party and not re.search(
            '的$|时$|后$|前$|中$|期间$|范围内$|^对|^在|^经|^未经|^凡|^对于|^为|^申请|^从事|^开展|^建设|^发生|^进行|^实施|^确定|^制定|^办理|^申请|^组织|^需要|^编制|^办理|^召开|^设立|^使用|^生产|^举办|^提请|^涉及|^建立|^修改|^经|^有|^选举|^审查|^提出|^因|^'
            '利用|^各级|^任何|政府$|单位$|代表$|机关$|部门$|组织$|企业$', context):return
    if not context and op=='有权' and party.endswith(('财产','房屋','享有','物','业主','合法','所有享','占','财产所','土地','权利','被征收房屋')):return
    qual=''
    hit=MANNER.match(act)
    if hit and len(act)-len(hit[0])>=2 and not act[hit.end():].startswith(('，','的','、','或','和','及')) and not re.search('或|以及|之一|任选|选择|与|和|，|、',act):
        qual=hit[0]
        act=act[hit.end():]
    mode=OPS[op]
    return LABEL[mode,bool(qual)],mode,context,party,op,qual,act
def primary(text):
    if not WORD.search(text):return
    x=source(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=standard(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

# 同一主体后面跟有一个明示规范词时，保留未拆解的完整行为。
# 法条没有明示方式条件的，不额外添加方式要求。
ACTOR_END=re.compile(r'(?:[人市县区州省乡镇]民政府|政府|主管部门|部门|管理机构|管理单位|部门和单位|企事业单位|单位和个人|单位或者个人|经营者|管理者|申请人|组织|个人|公民|学校|人员|机关|委员会|代表|企业|居民|机构|组织者|使用人|权利人|所有人|义务人|受托人|当事人|管理人|登记人|业主|权人|行业协会|人民法院|人民检察院|代表团|会议|主席团|办事处|村民|物业服务人|所有者|使用者|经营户|公司|单位|成员|常务委员会组成人员|建设者|有关方面|法人)$')
OP_ONLY=re.compile(r'应当|必须|不得|可以')
UNSURE=re.compile(r'禁止|应予|有权|必须经|不必|经审查|可以不|可以免|另有|不得不|不应当|不得以外|可以由其|下列|以下简称|所称|是指|；|：|[“”‘’"]|履行.*义务的，|除非|除外|但|前款|前条|上述|上款|本条第|另行规定的|可以依照.*的规定处罚|以外的情形')
PRE_UNCLEAR=re.compile(r'^(?:按照|对|由|在|凡|涉及|对于|依照|依|相关规定|未|除|根据|给予|依据|关于|从|如果|当|作为|经|属于|申请办理|为|发现|建议|鼓励|支持|向|如|要求|对照|通过|根据)|认为|经批准|提出|提请|告知|通知|组织实施|召集|责令|规定|承诺|授权|建议|委托|批准|责成|认定|要求|需要|依法承担|督促|违反|属于|办理|申请.*的|确定|已经|或者由|其他.*的')
def stated(q):
    if not ordinary(q) or UNSURE.search(q) or len(q)>230:return
    found=list(OP_ONLY.finditer(q))
    if len(found)!=1:return
    w=found[0]
    party,op,act=q[:w.start()],w[0],q[w.end():-1]
    if not (2<=len(party)<=58 and 2<=len(act)<=210):return
    if re.search(r'^[(（][一二三四五六七八九十0-9]|，[^，。]{2,25}由|，具体|，其他|，分别由|，并可|，并应|，其中|，除|，除非|，但|的除外|可以不|，否则|，其余|，方可|，不得|，也可|，应当',q):return
    if any(ch in party for ch in '，,《》') or not ACTOR_END.search(party) or PRE_UNCLEAR.search(party):return
    if not balanced(party) or not balanced(act):return
    if act.startswith(('，','、','的','是','或','以及','享有','视为','并非','只有','有权')):return
    if re.search(r'的，|，则|，若|，其|，如|，由|，经|，未|，对|，县|，市|，省|，与|，在|，由|，也|，要|，可|，不|，并由|，否则|，按照|，属于|，构成|，视为|，给予|，责令|，处以|的除外|不受|情形之一|以外|由其|转交|免于|。|另行确定|另有规定|依照前',act):return
    if act.endswith(('的','的除外','的行为','条件下','情形下','时','期间')):return
    mode=OPS[op]
    return LABEL[mode,False],mode,'',party,op,'',act

def parse(q):
    return standard(q) or stated(q)

def select(text):
    item=primary(text)
    if item:return item
    x=source(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=stated(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]


# 只翻译带明示主体的一整句。对复合行为的认定须由外部按原句整体给出。
ADMIN_LABEL={mode:'明示主体的整句'+name for mode,name in NAMES.items()}
ADMIN_KINDS=set(ADMIN_LABEL.values())
KINDS.update(ADMIN_KINDS)
ADMIN_PARTY=re.compile(
    r'(?:人民政府|政府|部门|机关|单位|机构|组织|人民法院|人民检察院|管理人|所有人|经营人|经营者|主体|企业|'
    r'办事处|管理处|自然人|使用权人|法人|个人|代表|代表团|委员会|常委会|组成人员|领导人员|管理人员|工作人员|'
    r'从业人员|执法人员|建设者|业主|组成人员|当事人|申请人|被申请人|所有者|公民|主管机关|管理局|学校|公司|协会|主席团|理事会|居民|村民|受托人|承包人|责任人|权利人|服务中心)$')
ADMIN_BLOCK=re.compile(
    r'[“”"\\\ue000-\uf8ff]|[：；;]|[（(][一二三四五六七八九十0-9]+[)）]|前款|前项|另有|除外|不适用|但|除非|无需|不承担|不需要|免予|可以不|不必|'
    r'血液|毒|感染|诊疗|检验|鉴定技术|治疗|防疫|消毒|药|实验|病害|病原|检测|临床|检疫|疫|传染|生物|菌|遗传|样本|病毒|医学检查|试验|'
    r'火器|枪|武器|弹药|刀具|作战|军事|涉军|军队|武装|国防|防空|爆|化学|易燃|危险物|危化|动植物|病虫害|动物|活禽|养殖|'
    r'防盗|安防|安全防范|监控|监测预警|报警|安检|搜查|反恐|警戒|防护|保卫|侦查|侦察|保密|秘密|个人隐私|救护|抢救|战时|处置方案|技术规程|消防设施|'
    r'安全设施|防范措施|武力|暴力|威胁|伤害|拦截|设卡|布控|警报|拘留|拘捕|扣押|袭击|查缉|枪炮|黑客|信息系统漏洞|网络攻击|密码|入侵|恶意程序|'
    r'借助|未经许可|未经批准|未按规定|的除外|可以免|不得不|下列|其中之一|是否|所称|是指|应当由.*的，|须经|其他情形|依照前|上述|前述|违反.*规定|有下列')
ADMIN_TASK=re.compile(
    r'审查|备案|公布|公告|公示|登记|申请|办理|监督|记录|公布|检查|通知|协调|给予|依法|提供|报告|配合|组织|报请|管理|推广|落实|编制|计划|'
    r'指导|答复|审核|提出|告知|编报|批准|公开|制定|推进|促进|加强|保障|确定|设立|建立|健全|公布|服务|维护|保护|执行|参加|安排|召开|'
    r'决定|作出|实施|纳入|补贴|补助|支持|奖励|支付|缴纳|负责|履行|受理|教育|协助|宣传|开展|完善|预算|经费|调查|妥善|受理|负担|报送|设置|'
    r'遵守|按照|会同|行使|表决|批准|报备|查阅|实行|送达|统计|评估|协商|审议|意见|合同|费用|签订|公布|提交|保存|档案|权益|承办|核实|修订|核定')
def admin_parse(q):
    if len(q)>250 or not q.endswith('。') or q.count('。')!=1:return
    if re.search(r'[\[\]{}|#*_]|\.mark|PAGE|PAGEREF|HTML|bookmark|<span|<a |[\u200e\u200f\u2028]',q):return
    if re.search(r'技防|征兵|枪|防范|警力|军|部队|值守|防火设备|防暴|灭火器|消防器材|救护操作|医疗操作|医疗技术|设备操作|院前急救技术|急救技术|急救技能|急救方法|施救|现场急救|应急救援|救治|监视|执勤|巡逻|手术|用血|采血|血站|危险货物|危险物质|危险品|危险源|干扰|边防|安全检查|技术防范|信息安全|安保|安检|设防|防卫|查验|紧急救援|疏散|突发暴力|冲突|强制隔离|风险评估|特种设备|现场处置|现场警|处置方法|操作规范|处置程序|使用专用|装备|出入境|设卡|网络安全|监测设备|警务|防控|恐怖|预警信号|信号系统|现场救|器械|医疗救|救援技术|事故现场|排查隐患|遗体|诊断|急救处置|急救操作|伤病员|医疗行为|人体|采集血|检疫|传染',q):return
    if ADMIN_BLOCK.search(q) or not balanced(q) or any(v in q for v in ('/-','-/','http','�',chr(96))):return
    matches=list(WORD.finditer(q))
    if len(matches)!=1:return
    mark=matches[0]
    who,op,act=q[:mark.start()],mark[0],q[mark.end():-1]
    if op not in ('应当','可以','必须','不得','有权'):return
    if not (2<=len(who)<=68 and 3<=len(act)<=190 and ADMIN_PARTY.search(who)):return
    if not ADMIN_TASK.search(act) or not balanced(who) or not balanced(act):return
    if re.search(r'[，,《》]|认为|告知|提出|建议|负责监督|由其|委托其|适用|通知|承诺|责令|报请|责成|督促|要求|鼓励|授权|违法|按照|根据|依照|应由|规定|以外|除|^(?:由|向|对|在|如|经|与|作为|为|当事人认为|该|其|并|如果|凡|因|受|关于|涉及|其他|依|未|对照|按|当场|给予|属于|行为人|以及|组织实施)',who):return
    if act.startswith(('，','、','的','是','为其所','也可','只有','无需','未','不符合','不予','不再','除','并非','免除','或者','以及')):return
    if act.endswith(('的','等','期间','时','后','前','以外','的行为','的情形','的规定除外')):return
    if re.search(r'的，|，则|，又|，对其|，由|，视为|，经|，其|，并由|，可|，不|，若|，另|，应|，必须|，县|，市|，省|，处|，给予|，其他|，如|，或者由|，仍|，构成|，否则|，负责|，报请|，责令|，属于|，具体|，其中|，分别由|，方可|，同时由|，再由|，依法追究|不受|，依照.*处罚|未履行|逾期|未在|不按照|不履行|未按照|不具备|拒不|情形之一|之一的|擅自|另行规定|执行完毕|查处|追究.*责任',act):return
    mode=OPS[op]
    return ADMIN_LABEL[mode],mode,'',who,op,'',act

def admin_select(parts):
    for sentence in parts:
        q=sentence.split('　',1)[1]
        r=admin_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]


# 明确写出规范对象的规定。若对象是报告、规划或程序，检查该事项本身，不推断具体负责人。
SUBJECT_LABEL={k:'事项及完整规范内容核对·'+v for k,v in NAMES.items()}
SUBJECT_KINDS=set(SUBJECT_LABEL.values())
KINDS.update(SUBJECT_KINDS)
TOPIC=re.compile(
    r'(?:建设|管理|规划|保护|使用|治理|服务|处理|申请|审批|监督|工作|审核|制定|公开|实施|验收|选举|设置|调整|经营|核定|评估|安置|登记|'
    r'处置|变更|活动|补偿|认定|决议|决定|办法|规定|意见|原则|方案|项目|行为|权利|财产|办法|质量|人员|考核|办理|收费|制度|程序|会议|'
    r'任务|标准|事项|义务|申请书|合同|协议|规约|证明|报告|公告|议案|预算|草案|建议|议程|提案|措施|档案|名录|记录|目录|设施|建筑物|'
    r'产品|道路|场所|费用|资金|价格|标志|信息|材料|文件|要求|资料|结果|内容|经营者|承包方|申请人|权利人|所有人|单位|机关|组织|企业|'
    r'人民政府|部门|办事处|机构|委员会|代表|公民|个人|公司|当事人|负责人|企业事业单位|管理人|法人|主管部门|使用者|所有者|所有权人|受托人)$')
NON_TOPIC=re.compile(
    r'^(?:按照|依照|对|自|为|根据|当|有|由|如|除|从|向|经|若|按|因|受|现|从事|采取|要|建议|作为|对于|或者|属于|上述|其中|'
    r'在|未经|未|其他|凡|并|涉及|具有|违反|有关规定|本条例所称|鼓励|支持|倡导|作出|依|不|已经|取得|视为|比照|以|通过|落实|建立|委托|'
    r'确定|要求|证明|负责|指定|提交|报送|书面|发现|给予|通知|报告|组织实施|应|提交)|认为|须经|提出|委托|规定的.*的|依据|以前|实行.*的|'
    r'授权|报请|告知|要求|同时|负责管理|逾期|未按|督促|申请.*的|依照|责令|指出|建议|同意|报送|未履行|审议通过的|另行|视为|未在|经批准')
def topic_parse(q):
    if not ordinary(q) or len(q)>215 or ADMIN_BLOCK.search(q) or DROP.search(q):return
    if re.search(r'[；;：:，]{2}|[\[\]{}|#*_<>\x00-\x1f]|\.mark|PAGE|http|/-|-/|�|军|警|生物|处置技术|药品|刀具|爆|安防|安全设施|物种|致病|武器|涉密|病毒|防控|执法装备|防护|战备|枪|病虫|养殖|保密|急救|安检|武装|攻击|医学|预警|伤员|安全检查|干扰|消防|检验|检测',q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    m=marks[0]
    left,op,act=q[:m.start()],m[0],q[m.end():-1]
    if op not in ('应当','必须','可以','不得','有权') or not 3<=len(act)<=174:return
    if not 2<=len(left)<=120 or not balanced(left) or not balanced(act):return
    context,_,topic=left.rpartition('，')
    if context and (not topic or '，' in context or len(context)<3 or not balanced(context) or re.search('认为|通知|要求|规定.*的规定|指示|建议|依据.*决定|之一|责令|认定|委托|交由|授权|有权|需要|包括',context)):return
    if not TOPIC.search(topic) or NON_TOPIC.search(topic) or not balanced(topic) or len(topic)>74:return
    if re.search(r'[、,]$|只有|以下|时$|在[^《》]{1,24}(时|前|后|内)$|要求|办法规定|本条例第|所称|告知|以及由|或由|按照|申请.*的|以下.*的|下列|分别由',topic):return
    if op=='有权' and not ADMIN_PARTY.search(topic):return
    if act.startswith(('，','、','或','和','及','是','的',';','以及','由其','作为','不再','属于','只有','并非','无需')) or act.endswith(('的','之一','等','期间','除外','时','后','前','行为的','方可')):return
    if re.search(r'，由|的，|，若|，则|，不|，请|，经|，其|，还|，另|，对其|，如|，有|，未|，再|，依照|，否则|，会同|，按照|，按|，以及|，各|，县|，市|，省|，乡|，申请|，应|，可|，不得|，给予|，报|，其中|，同时由|，责令|，依法追究|，属于|，及时|，符合|，在|，向|，导致|，视为|，具体|不履行|未按|未经|擅自|追究|处罚|责令|不承担|予以免|要求.*提交|拒不|无正当理由|不符合|另有|选举产生的',act):return
    mode=OPS[op]
    return SUBJECT_LABEL[mode],mode,context,topic,op,'',act

def topic_select(parts):
    for part in parts:
        q=part.split('　',1)[1]
        r=topic_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 定位整句或分号前的完整分句。只抽取一个主规范词，不将附属条件中的词当作主句。
from consequence_checks import SKIP, EXTRA, FILTER
LEAD_LABEL={m:'前件合读与'+v for m,v in NAMES.items()}
LEAD_KINDS=set(LEAD_LABEL.values())
KINDS.update(LEAD_KINDS)
TECHNICAL=re.compile(
    r'["\\/#*|<>\x00-\x1f\ue000-\uf8ff{}\[\]]|http|PAGE|�|武器|枪|弹药|作战|军用|军队|武装|国防|兵器|爆|战备|防空|射击|反恐|'
    r'监控|安防|搜查|侦查|侦察|安全防范|安检|警报|警戒|攻击|侵入|漏洞|口令|密码|拦截|网络安全|涉密|技防|'
    r'毒|病原|生物技术|基因|病毒|疫苗|疫病|传染|免疫|菌|血液|细胞|取样|采样|样本|检疫|防疫|药剂|饲养|屠宰|'
    r'有害生物|繁育|育种|种质|试验|实验室|诊疗技术|诊断|处方|用药|救治|临床|操作方法|操作规程|武力|暴力|'
    r'配备.*设备|安全防护|安全警示|标本|有害物种|菌种|动植物检|生物制|生物安|繁殖|遗传|繁育|种畜|种禽|养殖技术|动物病|易燃|易制|危险化学|化学品|易爆|危化|设备安装|排查隐患|防盗|布防|布控|执法装备|应急处置|隔离|隐私|安全技术|急救|'
    r'安全检查|消防器材|消防设施|防护设备|监视|设卡|防范系统|警示系统|技术设备|特种装备|民防|预警系统|避难场所|安全设施|技术防范|杀灭|防治技术|医疗技术|疾病防治|防控技术')
def plain_clause(q):
    return (7<=len(q)<=390 and balanced(q) and
            not any(rx.search(q) for rx in (TECHNICAL,SKIP,FILTER,EXTRA)))

def lead_pieces(text):
    # 不跨越句号或分号，不从列举项中抽取没有引导语的片段。
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for v in body.split('。')[:-1]:
        v=v.lstrip('\\\ue004')
        left,sep,_=v.partition('；')
        q=left+(sep or '。')
        if body.count(q)!=1 or not plain_clause(q):continue
        if re.search(r'[：:;]|[（(][一二三四五六七八九十0-9]+[)）]|^第.+[项章节]|下列|下述|如下|以下各项',q):continue
        if re.match(r'^(?:或|且|其中|但|并|另|此外|还|以上|前款|前项|前述|上述|对此|为此|该|其(?!他)|同时|后者|相应的|这些|这类|除此|本款|本项|又|以及)',q):continue
        yield q

LEAD_BLOCK=re.compile(
    r'是否|不应当|不可以|不得不|可以不|不必|不需要|无须|另有|另行规定的除外|不得已|不得以外|未履行|不履行|未按照|未依法|'
    r'不承担|免于|免予|不予|但|不适用|除非|除外|不受|无需|不属于|上述|前述|前条|前款|本款|所称|是指|有权利|规定应当|认为应当|'
    r'明知|应当知道|告知.*应当|应当或者|依法应当|未按规定|违反.*规定|应当承担的|必须具备的|应当.*的，.*(给予|依法|责令|处以)|'
    r'禁止性|禁止的|不享有|以外的，|未能|以.*为由拒绝|可以免|不能|方可|应当由.*的，|具有.*权利的|不符合.*的，|'
    r'构成犯罪|罚款|处罚|处分|依法追究|刑事|依法责令|法律责任|清单所列|可以.*的情形')
LEAD_PREFIX=re.compile(
    r'提出|拒绝|接到.*通知要求|申请.*许可后才|发生.*行为时应|是否|知道|建议|履行.*的义务|指出|提醒|督促.*企业|告知|'
    r'未依|所列|建议|表明|有证据证明|认为|说明|要求.{1,45}$|指定|承诺|转告|明确指出|宣告|认定|规定为|包括|符合.*规定应|列为|'
    r'下列|前项|依法禁止|违反|指示|依据.*条.*的规定，.*规定')
def lead_parse(q):
    if not plain_clause(q) or q[-1] not in '。；' or LEAD_BLOCK.search(q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    m=marks[0]
    pre,op,act=q[:m.start()],m[0],q[m.end():-1]
    if op not in ('应当','必须','可以','有权','不得'):return
    if not 2<=len(pre)<=172 or not 2<=len(act)<=216 or not balanced(pre) or not balanced(act):return
    if LEAD_PREFIX.search(pre) or pre.startswith(('除','不','能','未','对未','为防止','没有','无权','对不','凡不','原','如果没有')):return
    if pre.endswith(('不','未','无','或者','或','且','和','及','能','的规定','是','由','与','的行为','须','有','持','身','被','享','包括','非','其','类','的情形','说明','为','的事项','确定','按照','谓','在','涉及','并','凡','属','适用','标明','可','指','了','属于','的','对于','时','可由','，但','对','将','而','以','所','明','报','对其','的内容','下','的范围','之一','告知','如','经','通过','提出','规定','要','和其他','明知','关于','告','让','证明','依法应','的权利','特别是','知道','才','受','的义务')):return
    if act.startswith(('的','、','和','或','，','属于','是指','权','性','按照前','不予','由其','当','享有的','在内','之前','为其所','之一','承担的','并且','以及','需由')):return
    if act.endswith(('的','之前','之后','时','情形','情况下','之一','以外','前','后','等','期间','规定的行为','之日起','的事项','的范围','以上的','不包括','或','以及','和')):return
    if re.search(r'的，|才可|，其|，经|，由|，未|，如|，另|，若|，可|，否则|，则|，也|，在.*(后|时|前)，|，按.*规定的|，其他|，还|，如有|，有|，发生|，对.*的，|，市|，县|，区|，省|，不|，现|，并由|，该|，有关|，依照前|，相关|，任何|，当事人|，各级|，是|，除|，上级|，本|，根据.*需要，|，对其|，应|，因|，确需|，并可|时，|后，|前，|，方|，其中|，一律|，视为|，仍|，且由|，可以|，再由',act):return
    if op=='有权' and (not ADMIN_PARTY.search(pre) or act.startswith(('属','利','证','人','机关','组织','部门','使用的','单位'))):return
    # 以整段前件及其末尾的明示主体为依据。前件以逗号结束时，不从中猜测主语。
    context,_,party=pre.rpartition('，')
    if not balanced(context) or not balanced(party):return
    if party and (len(party)<2 or party in ('同时','原则上','一般','此时','依法','还应','通常','均应','方才','按规定','也就','并且','仍然')):return
    if context and len(context)<2:return
    if not party and not context:return
    qual=''
    z=MANNER.match(act)
    if z and z[0] not in ('统一','严格','公开','合理','主动','书面','自行','直接','独立','全面') and len(act)-z.end()>=3 and act[z.end()] not in '，、和及的或者与':
        qual=z[0]
        act=act[z.end():]
    mode=OPS[op]
    return LEAD_LABEL[mode],mode,context,party,op,qual,act

def lead_select(text):
    for q in lead_pieces(text):
        r=lead_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

# 只取能独立核对的明示行为。分号分隔的并列分支及逗号前的行为均需结合原条文核实。
UNIT_LABEL={m:'单独分句中的'+v for m,v in NAMES.items()}
UNIT_KINDS=set(UNIT_LABEL.values())
KINDS.update(UNIT_KINDS)
UNIT_BLOCK=re.compile(
    '^(?:未经.*许可的除外|除|不应当|为使|但是|而且|或者|并且|如有|按照前|依照前|在前款|根据前|其中|其他.*除外|如果不是|而非)|'
    '所称|是指|定义|不得不|应当知道|明知|可以不|认为必须|未按照|无须|应当具有的|不受.*约束|鼓励.*应当|应当.*的行为，|按前款|不意味着|'
    '免于|不履行|不应当|免予|不需要|禁止性|禁止的|禁止.*的除外|应当.*的规定，.*处|所禁止|是否应当|认为应当|合法权益的，.*责令|'
    '本款|前款|前述|上述|前条|后款|本条第|前项|下列|后项|前两项|下述|情形之一|对违反|违反.*规定|给予.*处分|适用.*罚款|以下情形|'
    '兵器|军|鱼叉|渔具|狩猎|猎具|猎杀|弹弓|弩|刀具|火药|危险物品|试验|实验|标本|传染|病媒|药品生产|监测设施|安全设备|发射装置|起爆|涉密|信号干扰|保护系统|防暴|防范系统|防空|隐藏|血液|感染|凭证入侵|技术防范|采样|疫|病原|畜禽产品|物质成分|助燃|猎捕|繁殖|防护|部队|军用|警械|反制|安全保障系统|弹药|民防|实战|警用|监视|盘查|危害.*设施|破坏.*设施|'
    '应急处置|危险物品|危化品|安保|警用|军事|攻击|暴力|危险作业|预警系统|设备安装|警务|部署|执勤|安全防范|动植物检|动物诊疗|野生动物繁|'
    '疫情|诊治|采血|采集血|处方|有害生物|消杀|病媒|临床|技术操作|病害|转基因|遗传|治疗方法|试剂|安全保卫|化验|操作流程|养殖技术|标本')
UNIT_FRAGMENT=re.compile(
    r'(?:^|，)(?:在|自|从|除|于|对|确定为|依据|依照|组织|按照|根据|通过|针对|向|结合|依|按|会同|接受|配合|由|将|因|以|沿|根据|经|'
    r'建立在|有关部门会同|视|除非|考虑|参照|随着|本着|使用|关于|由其|利用|持|凭|本|负责对|要求|属于|采取|符合条件的|就|为|基于|如|若|鉴于|自从)')
UNIT_END=re.compile(r'的$|等$|包括$|之前$|之后$|期间$|时$|起$|内$|外$|[和或及、与]$|之日$|之一$|情况$|需要$|按照规定$|根据.*规定$|有关要求$|有关规定$|职责分工$|实际情况$|批准后$|执行的规定$|规定的期限$|依照法律法规$|在场$|经.*同意$|经.*批准$')
def unit_parse(q):
    if not plain_clause(q) or q[-1] not in '。；;，' or UNIT_BLOCK.search(q):return
    if re.search('[：:；;。]|[（(][一二三四五六七八九十0-9]+[)）]',q[:-1]):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    m=marks[0]
    pre,op,act=q[:m.start()],m[0],q[m.end():-1]
    if len(pre)>171 or not 3<=len(act)<=201 or not balanced(act) or not balanced(pre):return
    if pre.endswith(('不','的','非','要','如果','应','将','无','不得','指','应由','承担','享','属于','对','按照','由','以','因','按照规定','认为','规定','未','所','知','或者','及','的行为','向','是否','的内容','为','的义务','会同','的事项','明确','已','在','与','须','并','如','除','有','据','应予','接受','经','按')):return
    if re.search('拒绝|要求[^，]{1,35}$|申请.*批准.*的|自愿履行|声称|告知|督促|确定.*属于|决定是否|说明|提出.*要求|未履行|所列|违法|应依照|违反|证实|称为|明确.*为|指明|内容包括|未依|没收|包括|准予|通知.*单位|强令|指示|不履行|视为|没有履行|^(?:仅|指|对未|未按|没有|但|无|不按|未依法|责令|其他不|仅指|未在)',pre):return
    if not pre and op not in ('禁止','严禁','不得','必须','应当'):return
    if op in ('禁止','严禁') and pre and not pre.endswith(('，','内','中','期间','上')):return
    if op=='有权' and (not ADMIN_PARTY.search(pre) or act.startswith(('利','属','证','人','组织','单位','机关','部门'))):return
    if re.search(r'^(?:[，。；、的或及且和]|是指|无须|性|区内|区域|事项|范围|标志|目录|情形|行为的|时|后|前|所列|内容|由其|不再|不予|无需|但|属于|先于|为其所)|'
                 r'的，|时，|后，|前，|，(?:另|各|由|经|如|对其|对方|相关|若|可|有|将其|向其|除|仍|其|也|即|该|以外|否则|应|不|其他|需|未|因|具体|并由|当事人|有关|凡|但|所|本|省|市|县|区|又|再|同时由)|'
                 '才可|方可|而未|以外的|但是|不适用|不在此限|依照前|所列的|除外|另有|不得已|经批准的|未达到|未取得|，须经|以下的|由此|其余|才准|仍然|未依照|，法定|不履行|(?:的|后|之前|时|前|等|期间|以外|之日|之日起|之后|情形|行为的|之一|属于|期限内)$',act):return
    if q[-1]=='，' and (UNIT_FRAGMENT.match(act) or UNIT_END.search(act) or len(act)<5 or '，' in act):return
    context,_,party=pre.rpartition('，')
    if not balanced(context) or not balanced(party):return
    if len(party)==1 or len(context)==1 or party in ('还应','其中','一般','也就','原则上','同时','还要'):return
    mode=OPS[op]
    return UNIT_LABEL[mode],mode,context,party,op,'',act

def unit_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for sentence in body.split('。')[:-1]:
        if re.search('：|:|[（(][一二三四五六七八九十0-9]+[)）]|但书|之一的除外|下列|以下情形',sentence):continue
        for match in re.finditer(r'[^；;。]+[；;。]',sentence+'。'):
            q=match[0].lstrip('\\\ue004')
            m=WORD.search(q)
            if not m or body.count(q)!=1:continue
            r=unit_parse(q)
            if r:return [r[0],q,list(map(len,r[2:]))]
            comma=q.find('，',m.end())
            if comma<0 or not re.match(
                '应当|不得|严禁|禁止|可以|必须|并应|并按|并将|并在|并向|并提|并及|并对|并报|并依|并履|并防|并进|并配|并做|并自|并建|并与|并接|并保|并支|并公|并予|并如|并实|'
                '同时|鼓励|倡导|支持|引导|严格|加强|完善|及时|提高|推动|落实|采取|发挥|组织|建立|开展|强化|健全|做好|促进|确保|保障|维护|协调|实行|积极|遵守|推进|落实|履行|享有|加大|制定|改善|禁止|明确|加快|规范|提供|实施|保护|依法|宣传|培育|坚持|公布|教育|指导|设置|执行|遵循|普及|优化|构建|合理|防止|防范|配合',q[comma+1:]):continue
            fragment=q[:comma+1]
            if not plain_clause(q) or UNIT_BLOCK.search(q) or body.count(fragment)!=1 or re.search('方可|另有规定|不在此限|除外|违法|罚款|责令|处罚|不适用|违反|的，|但|才可|先行.*再|，否则|尚未|前款|具体.*另行',q[comma:]):continue
            r=unit_parse(fragment)
            if r:return [r[0],fragment,list(map(len,r[2:]))]

# 同一句中的明确主体与整组行为。保留内部并列、顺序、数量和时限，需在同一事项下外部核实。
GROUP_ACT_LABEL={k:'同一主体整组行为的'+v for k,v in NAMES.items()}
GROUP_ACT_KINDS=set(GROUP_ACT_LABEL.values())
KINDS.update(GROUP_ACT_KINDS)
GROUP_PARTY=re.compile(
    r'(?:人民政府|部门|机关|单位|个人|企业|组织|机构|委员会|工作委员会|办公室|代表|代表团|主席团|会议|召集人|主持人|工作人员|管理人员|公务员|经营者|使用者|管理者|所有者|经营户|'
    r'村民|成员|居民|公民|业主|经营单位|协会|团体|公司|团体|管理人|学校|学生|家长|劳动者|申请人|申请单位|申请者|建设者|服务者|当事人|监护人|'
    r'中心|法院|检察院|工会|联合会|职工|社会公众|代表大会|代表小组|人大常委会|负责人|街道办事处|主任|专门委员会|承办方|申请方|承办人|'
    r'承租人|出租人|管理局|历史文化名城|有关各方|图书馆|博物馆|档案馆|权利人|所有权人|使用权人|责任人|执行人|代理人|村委会|居委会|行为人|消费者|建设方)$')
GROUP_BAD=re.compile(
    r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff“”]|\.mark|PAGE|http|�|[：:;。；]|[（(][一二三四五六七八九十0-9]+[)）]|'
    r'[\[\]{}]|，其依法|，其合法|，其所|，其余|，其他|，并由|，应由|，应按照|，由其|执法设备|治安|民防|射击|防控系统|生产技术|药物|人工影响|技术方案|检测方法|违法犯罪|机密|非法进入|危险物质|涉密|侵入|警|暴力|伤害|军事|枪|射击|武装|武器|狩猎|捕杀|防空|战时|火药|爆炸|爆破|烟花|弹药|暴恐|安检|安防|安保|军|安置炸|袭击|技术防范|查验设备|安全检查|监控|警戒|反恐|'
    r'恐怖|安保|消防|火灾|事故应急|危险品|危险化学品|毒品|保护装置|应急预案|抢险|试验|生物安全|病毒|标本|样本|病虫|传染|病原|化验|实验|有害生物|采样|检疫|细菌|'
    r'检测技术|生物技术|药品|病媒|防疫|细胞|遗传|菌种|药物|感染|血液|畜禽|繁殖|转基因|防治技术|医学|农药|诊疗|消毒|疫情|消杀|临床|医疗|病害|动物疫|'
    r'不应|不可以|本条规定|免于|违背|不得不|是否|不再|如有|但|另有|所谓|之一|视为|认定为|未经|除外|情形下|下列|前款|除非|宣称|例外|明确要求|方可|才可|是否|处罚|罚款|责令|刑事|未按|拒不|不履行|未履行|以外的|违者|的除外|否则|禁止性|违纪|违反|未依法|未依照|报告称|有关规定的，')
def group_act_parse(q):
    from consequence_checks import SKIP,FILTER,EXTRA
    if q[-1] not in '。；;' or GROUP_BAD.search(q[:-1]) or any(p.search(q) for p in (SKIP,EXTRA,FILTER)):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    m=marks[0]
    pre,op,act=q[:m.start()],m[0],q[m.end():-1]
    if not 3<=len(pre)<=192 or not 4<=len(act)<=230 or op not in ('可以','应当','不得','必须','有权'):return
    if re.search('^(?:不|而非|但|除|仅指|未按|无|未经|要求|针对|鼓励|通知|对未|构成|是指|其余|并不|定义|前述|所谓|其中)|未按|未依|督促|声称|，除|提议|内容为|告知|决定是否|要求其|[^，]认为|是指|说明|属于|含义|明确规定|所称|拒绝|曾经|通知.*单位|授权|表明|以下简称|责成|其他不|不得不|规定为',pre):return
    if re.search(r'^(?:[，。；、的或及且和]|不再|不予|无需|性|属|利|人|证|内容|所列|的行为)|[的和及或与、，]$|规定的事项$|之日起$|期间$|以前$|之后$|之前$|之一$|的情形$|，(?:如|若|可由|由|否则|其中|则|但|各级|其他|该|因|经|具体|不予|尚未|有关部门|相关部门|对于|前款|其余|市人民|县级|省人民|需|符合|并由|本条|包括|其所在|常务委员会|同级人民|主要负责人|公民|有关单位|当事人|申请人|任何|另|属于)|的，|时，|后，|前，|适用本|符合以下|所指|另行规定|按照.*处理的',act):return
    context,_,party=pre.rpartition('，')
    if not party and context:party=context.rpartition('，')[-1]
    if not GROUP_PARTY.search(party) or len(party)>95:return
    if re.search('提交|要求|规定|组成|确认|收到|移交|属于|责成|监督检查|协商|报送|通知|告知|组织召开|委托|认为|批准|责令|安排|选举|提交|委派|督促|报请|答复|召集|审议|给予|支持|不得|办理|有关的.*事项|征求|提请|参加|发表|协助|审查|通过|交付|提出|列为|派出|责成|作出|作为|向.*报告|认为|委任|决定|指导|收取|确认|同意|授权|接受|申请.*批准|因其|要求|遵守|认定|确定|^对|^在|^将|^经|^由|^向|^为|^对于|^从|^随|^依照|^按照|^根据|^责成',party):return
    if not all(balanced(z) for z in (context,party,act)):return
    return GROUP_ACT_LABEL[OPS[op]],OPS[op],context,'' if pre.endswith('，') else party,op,'',act

def group_act_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',body):
        if body.count(q)!=1:continue
        r=group_act_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]


CLAUSE_LABEL={m:'完整引文语境下的'+s for m,s in NAMES.items()}
CLAUSE_KINDS=set(CLAUSE_LABEL.values())
KINDS.update(CLAUSE_KINDS)
CLAUSE_BLOCK=re.compile(
    '处置方法|技术方法|技术参数|破坏.*设施|隐蔽|通讯设备|预警|管制器具|采集|隐匿|涉警|警察|警务|警卫|恐怖|现场处置|处置技术|作业规程|配备.*器材|弹|执勤|防御|防范措施|装备|生产技术|防治方法|人工繁育|试验示范|技术要求|有害物质|检验规程|处方|抽样|活体|菌类|接种|生物制|繁育|有害生物|消杀|种苗|临床|诊疗|处方|抢救|存储装置|疫（菌）|疾病诊断|防火设施|应急处置|技术规程|侦察|监测设施|有毒有害|危险源|'
    '是否|不得不|不可以|不应当|不必|无须|无需|不得已|以外的|没有必要|本款|免于|减轻|依法必须|例外|除外|但书|不适用|不予|不再|另有|非经|下列|所称|是指|定义为|前述|以下简称|有权利|所有权|有权属|所禁止|禁止性|批准的除外|认为必须|允许必须|必须且|应当认定为|应当履行的|应当知道|知道或者|以免|认为应当|属于.*的情形|不履行|未履行|未依法|未按照|未按|依法应当.*的，|应当承担的|不符合.*的除外|禁止.*的除外|依法不得.*的|未依|表明|不承担|制止.*行为的|并非|可以不|可以免于|免予|不应|不受.*限制|是否|方可|才可|才能|，否则|行政处罚决定|免除|拒不|尚未|责令|须经.*同意的|罚款|处罚决定|予以行政处罚|刑事责任|给予处分|有权.*的机关|禁止的行为|不禁止|视为|规定必须')
CLAUSE_JOIN=re.compile(
    r'^(?:但是|但|并不得|并可以|并应当|并必须|不得|禁止|严禁|必须|应当|也可以|还可以|可以|同时应当|同时不得|同时可以|也应当|还应当|有权|'
    r'(?:相关|有关|其他|同级|上级|相应|该|本)?(?:[^，。；;]{2,28})(?:人民政府|政府|单位|申请人|企业|会议|机构|组织|经营者|权利人|代表|主管部门|部门|常委会|大会|委员会|机关|管理人|所有人|个人|当事人|业主|使用人|所有者|用人单位|学校|经营管理者|公民|居民|法院)(?:应当|不得|有权|必须|可以))')
def clause_parse(q):
    from duty_evidence import review_segment
    if not review_segment(q if q[-1]!='，' else q[:-1]+'。') or CLAUSE_BLOCK.search(q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    m=marks[0]
    pre,op,act=q[:m.start()],m[0],q[m.end():-1]
    if len(pre)>185 or not 3<=len(act)<=218 or not balanced(pre) or not balanced(act):return
    if re.search(r'^(?:除|但|未经.*除外|以下|或|声称|不按|对未|如果|若|为防止|未履行|违反.*依法|对于未|明确要求|没有|不得|对拒|有下列|属于前|禁止|其中|前者|后者|凡未|尚未)|除.*外|'
                 r'经审查认为|应否|认为|规定应|擅自改变|作出.*决定的|不按规定|所列|是否|拒绝|未在|不依照|要求.*单位|意图|包含|明知|指的是|有义务|命令|有关规定中|应予以|经认定属于|说明|编造|不承认|认定为|'
                 r'(?:[的及与和或、为非不须向按因未从对被将在以系要是否依据有所]|负责|授权|批准|属于|提出|告知|督促|视同|认为|要求|规定|依照|根据|遵守|按照|证实|应予|采用|包括|涉及|办理|通过|作为|通知|判断|提交|申请|决定|列入|表示|范围|核定|具备|承诺|保证|解释|必须|履行|对其|内容|确定|知道|指出|明确|不经|先行|有义务|指出|未能|依据|享|持|具|拥|有权|记明|处分|无须|准予|由|属于|即|称|只有|设立|说明|依|处分|协助|承担|执行|且|除|应)$',pre):return
    if op in ('禁止','严禁','不得') and ('，' in act or re.search('燃放区域|禁放区|燃放时间|保护范围内$|期间内|燃放地|区域内|地点范围|标志|区内|物品目录',act)):return
    if re.search('水域内的|检测方法|手术|装置操作|对其采取强制|应急技术|技术措施|战备|疾病处置|试验检测|杀灭|生物制剂|疾病干预|毒气|有毒物质|易爆|易燃|监视|血清|医学处置|血浆|药品配置|信息系统安全|监测设施|发射|放射|地下防|设备维护|网络攻|种苗|育种|试养|暴恐|安全保障系统|试验区以外.*试验|交通事故勘查|催泪|防治规程|接种|操作规程|同意后方|[（(]第',q):return
    if op in ('禁止','严禁') and pre and not pre.endswith(('，','内','上','中','期间','范围','区域','场所','内的单位和个人')):return
    if op=='有权' and (act.startswith(('属','利','人','机关','单位','组织','部门','证','机构','使用权','责','问题','处分的','批准的')) or not pre):return
    if not pre and op not in ('禁止','严禁','不得','必须','应当'):return
    if re.search(r'^(?:[、，。的和及或且]|属于|是指|另有|所列|性|范围|情形|区内|规定的|不再|不予|免除|由其决定|例外|不用|无须|不必|无需|行为的|事项|之内|区域|的事项|中有|规定为|予以免除|履行的|接受的|时|以免)|'
                 r'(?:[，、的和及或与]|时期|期间|之一|情形|发生后|以前|以后|之前|之后|期限内|时间内|之日|之日起|时|前|后|的义务|的行为|的范围|的事项|的内容|的条件|的情形|的责任|的规定的|以外|为止|包括|的权利|情况下|的法律后果)$|'
                 r'的，|时，|后，|前，|违反.*规定的|应予|不再适用|另行规定|，(?:经|未|其|但|受|该|在此|其他|由|如|若|视为|当事人|委托人|另|本|其余|需|则|而|上级|有关部门|严禁|任何|不再|应|对拒|须|可|除|也不|也可|具体|有权|同级|或者由|并由|同时由|相关部门|属|根据前款|不予|仍|否则|前款|县级|市人民|省人民|申请人|情节|而未|属于)|视为',act):return
    if q[-1]=='，' and (UNIT_END.search(act) or len(act)<4):return
    if op in ('禁止','不得','严禁') and re.search('^(?:不|有下|性|者|范围|物|场所|地带|标识|活动的|区域|使用的|生产的|饲养的|目录|进入的|部分|内容|地点|类型|品种|条件|方式|事项)',act):return
    qual=MANNER.match(act)
    mod=qual[0] if qual and len(act)-qual.end()>=4 and not act[qual.end():].startswith(('的','性','、','或','，','和')) else ''
    context,_,party=pre.rpartition('，')
    if not balanced(context) or not balanced(party) or len(context)==1:return
    mode=OPS[op]
    return CLAUSE_LABEL[mode],mode,context,party,op,mod,act[len(mod):]

def clause_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        m=WORD.search(q)
        if not m or x.count(q)!=1:continue
        r=clause_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]
        if CLAUSE_BLOCK.search(q):continue
        for comma in re.finditer('，',q[m.end():]):
            pos=m.end()+comma.end()
            if not CLAUSE_JOIN.match(q[pos:]):continue
            sub=q[:pos]
            if x.count(sub)!=1:continue
            r=clause_parse(sub)
            if r:return [r[0],sub,list(map(len,r[2:]))]


# 多分句中独立的首项行为。后文例外、择一分支及省略的主体必须回到原条核实。
INITIAL_LABEL={m:'首项明确行为的'+v for m,v in NAMES.items()}
INITIAL_KINDS=set(INITIAL_LABEL.values())
KINDS.update(INITIAL_KINDS)
INITIAL_INCOMPLETE=re.compile(r'记载的|依据$|依法$|依照$|上述$|为准$|[对与在给由是及的就为从向以或和将按把后前于]$|如下$|之日起$|条件下$|在场$|前提下$|情况下$|之上$|完成时$|可以的$|手续后$|规定时间$|根据.*要求$|按照.*(?:需要|安排|标准|分工|办法|要求|情况|程序|权限|方案|规程|计划|原则|职责|决定|特点|部署|规定)$|(?:事项|情况|期限|标准|原则|方式|情形|范围|条件|材料|职责|行为|证明|对象|义务|权利|内容)之一$')
def initial_parse(q):
    if not q.endswith('，'):return
    r=clause_parse(q)
    if not r:return
    _,mode,context,party,op,qual,act=r
    if not party and not context:return
    if INITIAL_INCOMPLETE.search(act) or '，' in act or re.search('不受|以外|下列|除外|反对|不能|不再|法规另有|相比|其他条件|所需|但是|属于|作出决定的|，[（(]|依照前款|未经.*批准的',q):return
    if re.match('依照|按照|根据|按|依据|经|在|从|自|对|于|向|由|以|采取|将|为|通过|按照|结合|报请',act) and not re.search('编制|提供|发[布给放]|签[订署]|提交|报[告送备批]|履行|办理|受理|公[布示开]|送达|支付|退还|审[议查核批]|征求|协商|作出|申报|出具|出示|处理|通[报知]|答复|登记|缴纳|考核|检查|备案|调查|保护|告知|核实|落实|赔偿|补偿|评估|处罚|移交|检[查测]|查处|实施|提[请出]|制定|组织|实行|管理|确定|批准|审定|监督|建设|报告|转交|服务|执行|开展|给予|听取|[具拥]有|征得|完善|收取|安装|依照.*执行|作出|维护|支持|保障|采取.*措施|制定|统计|宣传|设[立置]|建立|计划|同意|安排',act):return
    if not re.search('加强|规范|参加|执行|召开|配合|完善|采取|建立|出席|设立|禁止|从事|发布|制定|组织|保护|改变|执行|调查|移送|办理|保障|确保|检查|使用|行使|要求|收取|占用|管理|签订|履行|报送|如实|登记|提交|作出|审议|报告|开展|收集|购[置买]|发放|补偿|尊重|提出|提供|告知|进行|遵守|核实|协助|保存|负责|推进|公[布示开]|鼓励|支持|推进|建设|准备|落实|宣传|缴纳|协商|监督|备[案查]|配备|受理|听取|提供|审[核查批]|设置|实行|同意|编制|审批|维护|公布|送达|行使|移交|听取|提交|坚持|记录|保存|申请|纳入|列入|通知|处理|符合|取得|清理|承担|调查|制定|征求|审查|赔偿|签署|答复|保证|制止|整改|安排|教育|优先|实施|执行|发[布给]|核定|报[告批]|委托|引导|推动|参与|标明|采用|通报|检查|查处|支付|履行|接受|说明|保持|处[理置]|退还|认可|说明|送交|撤销|参照|开发|公布|修改|限定|利用|完成|标注|评估',act):return
    if re.search(r'^(?:将|把)',act) and not re.search('纳入|放在|列入|报送|告知|移交|送交|交给|报告|通报|提供|提交|公示|公布|公开|转送|抄送|交由|送达|退还|予以',act):return
    if re.search(r'^采取(?:以下|如下)|^(?:通过|按照|按|依照|根据|依|以|在|对|为|由|经).*(?:方式|管理的要求|情形|情况|渠道|形式|方法|优势|中|事项|范围|资料|主要内容|的规定|保护的需要|特点|职责|情况变化|程序|的意见|分工|条件|有关标准|职责权限|水平|程度|行政区域|人员|载体|实际|批准|原则|需要|、管理|同意|，)$|^对.{1,130}的(?:监督|安全|服务|管理|检查|使用|履行|保护|建设|执行|审议|审查|实施)$|^采取(?:有效|相应|必要|有力)?措施$|临床|患者|人体器官|防治技术|药物|枪|探测装置|技术处置|调查技术|病原|危险化学|制毒|应急救援设备|警戒|技术防范|施放|除害|现场勘验|有害生物|控制设备|操作规程|医疗处置|服用|处方',act):return
    return INITIAL_LABEL[mode],mode,context,party,op,qual,act

def initial_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[；;。]',x):
        m=WORD.search(q)
        if not m:continue
        j=q.find('，',m.end())
        if j<0:continue
        part,tail=q[:j+1],q[j+1:]
        if x.count(part)!=1 or re.match(r'或者|或由|也可选择|也可以选择|方可|才可|才能|可以选择|否则|除.*外|以便|为期',tail):continue
        r=initial_parse(part)
        if r:return [r[0],part,list(map(len,r[2:]))]

# “有…的权利”和“有…的义务”不合并为一项。明文同时列出二者时仅选权利分支。
ENTITLEMENT_LABEL={'right':'明文权利的行使记录','duty':'明文义务的履行记录'}
ENTITLEMENT_KINDS=set(ENTITLEMENT_LABEL.values())
KINDS.update(ENTITLEMENT_KINDS)
EXPLICIT_HOLDER=re.compile(r'^(.{2,88}?)(依法享有|均享有|都享有|享有|负有|均有|都有|有)([^，；;。]{2,130})的(权利和义务|权利|义务)([，；;。])$')
def entitlement_parse(q):
    from conditional_routes import PROCEDURAL_AVOID
    from duty_evidence import review_segment
    if not review_segment(q[:-1]+'。') or PROCEDURAL_AVOID.search(q):return
    m=EXPLICIT_HOLDER.fullmatch(q)
    if not m:return
    lead,verb,act,noun,punct=m.groups()
    if not balanced(lead) or not balanced(act):return
    if re.search('有权|权利|义务|应当|规定的权|保护.*权益的|未依法|督促|没有|不再|不得|所称|判决|属于|可以|无法|拒不|失去|不具有|有下列|之一|取消|明确|享受.*待遇的|保障.*享有|履行.*义务|除外|未履行|上款|作为|无权|禁止|行使.*权利|监督.*承担|不履行|追究|处分|警务|急救|药品|技术防范|医疗技术|抢救|化学|警卫|生产技术|实验|接受治疗|防治技术|实战|临床|样品|保密工作|采血|职业病防治|转基因|消防设施|捕猎|救治|检测设备|教唆|防备|协助公安|装备|民兵|证件检查|军事|打击|检疫',lead+act):return
    if re.search('^(?:鼓励|对于|确认|以|对|凡未|不|明确|享有|鼓励|协助|组织开展|保障|支持|加强|按照.*规定的|尊重|上述|使|维护|保护|所有的|代表.*提出)|(?:[不和及、与于未以享无拥负是所具持为或有其需向得]|免除|保障|让|维护|依法行使|保护|履行|确认|侵犯|行使|代表.*提出|部门依法规定|有责任|不得|支持|其他单位的)$',lead):return
    if re.search('^(?:[的、与和及]|权|关|效|偿|利于|资格|责任|条件|意见|规定|能力|下列|利益|权利|义务|关部门|制度|明确|保证|特定|需要|相应|固定|有关|管理权|法律|其他)|以上$|以下$|未履行|不具备|条件的|的规定$|人员$|单位$',act):return
    if not re.search('公民|代表|居民|市民|经营者|组织|职工|劳动者|部门|企业|单位|消费者|机构|个人|人|农民|村民|家庭|社会|学校|会员|用户|工会|主体|业主|各方|双方|一方|成员|儿童|妇女|学生|委员|员工|工作者|团体|群众|参加者|乘客|公众|首席|公司|承包方|受让方|当事方|教师|受教育者|从业者|旅游者|审计机关|参与者|志愿者',lead):return
    if noun=='义务' and '享有' in verb or noun!='义务' and verb=='负有':return
    mode='duty' if noun=='义务' else 'right'
    context,_,holder=lead.rpartition('，')
    return ENTITLEMENT_LABEL[mode],mode,context,holder,verb,'',act,'的'+noun

def entitlement_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for sentence in re.findall(r'[^。；;]+[；;。]',x):
        m=re.search('的(?:权利和义务|权利|义务)[，。；;]',sentence)
        if not m:continue
        q=sentence[:m.end()]
        if x.count(q)!=1:continue
        r=entitlement_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

DISTINCT_LABEL={k:'分句前提与独立'+v+'核查' for k,v in zip(['duty','ban','choice','right'],['义务','禁止事项','选择许可','行权'])}
DISTINCT_KINDS=set(DISTINCT_LABEL.values())
KINDS.update(DISTINCT_KINDS)
def distinct_parse(q):
    from duty_evidence import review_segment
    from conditional_routes import PROCEDURAL_AVOID,STEP_BLOCK
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or STEP_BLOCK.search(q):return
    if re.search(r'发射|防疫|流行病|疫情|有毒|化学|传染|病原|病死|无害化|细菌|感染|疫苗|生物|军用|枪|武器|战备|放射|弹药|危险品|毒品|病毒|监测系统|安全检查|应急处理|灭杀|设备维护|实验|采血|有害生物|接种|治疗|是指|包括下列|所称|本条规定的|另有|例外|除外|除非|除.*外|但是|，但|不在此限|条件下方可|否则|前提下才能|不受.*限制|原则上|未按规定|拒不|违反.*规定|行为之一|规定的除外|不履行|不服|不予|，如|，若|，除|，或者|，或|，但书|，方可|，才能|，才可|，方能|其情形|须经.*方可|除下列',q):return
    m=re.search('应当|必须|不得|有权|可以|禁止|严禁',q)
    if not m:return
    op=m[0]
    left=q[:m.start()]
    head,sep,rest=q[m.end():-1].partition('，')
    if not 3<=len(head)<=190 or not balanced(left) or not balanced(head) or len(left)>144:return
    if not left and op not in ('禁止','严禁','不得','应当','必须'):return
    if re.search(r'^(?:除|但|若|如|或者|包含|包括|下列|违法|拒绝|对于未|未履行|凡未|是否|责令|有下列|解释|属于|涉及.*不予|对未|任何.*违反)|(?:[、的及和或为不须向按对并其非要依在因由与系是享持无未]|是否|同意|属于|权利|认定|负责|认为|建议|批准|同意|特许|要求|提出|通知|责令|授权|知道|发现|执行|告知|视为|赋予|督促|有义务|包括|监督|决定|履行|确保|规定|不具备|明确|违反|有关|记载|确定|下列|遵守|承担|享受|理解|说明|保证|所列|支付|承诺|依照|根据|按照|有|采取|免于|需要|并非|应予|其他|检查|提示|只有|等同于|仅在|载明|列举|需要|保留|登记|缴纳|主张|受理|法律法规)$|是否|未履行|不履行|禁止.*的|申请.*人提出|声称|没有履行|作出.*决定的',left):return
    if op in ('禁止','严禁') and left and not left.endswith(('，','内','上','中','区','期间','范围','区域','场所')):return
    if op=='有权' and re.search('^(?:利|属|人|机关|组织|者|单位|部门|证|机构|责|处分的)',head):return
    if op in ('禁止','严禁','不得') and re.search('^(?:不|性|有下|范围|区域|标志|目录|标识|时间|地点|情形|或者|警示|物品|标牌)|禁止.*的|标志牌|标示牌|标志$|标识$|禁放区',head):return
    if re.search(r'^(?:[，、和及的与或且]|以下|下列|无须|所列|不必|属于|不再|不予|不适用|例外|另有|内容|可以|以免|依法不|不用|作为.*的$)|(?:[，、的及和或与时前后将把向以在于对为由按]|之日|其他|标准|依照|按照|根据|通过|采取|规定的情形|情形|行为的|行为之一|期间|事项的|之后|之前|范围内|情况下|当中|同时|相关|期限内|之内|以后|条件下|时间内|以外|之日起|基础上|前提下|活动中|日内|年内|月内|权限内|工作中|情形下|程序|方式|有关规定|情况下|需要|实际情况|过程中|时候|要求下|区域内|期间内|范围|领导下|适用条件|情况下|义务的|必要时|原则下|包括|为限|规定内|为主|遵循|会同|有关部门|下列|各项|并且|作为|除外|可以|应当|不得|进行|享有|予以|由其|有权|及时|经批准|予以|有关|程序办理的|行为人|法律责任的)$|有权|应当|不得|必须|可以|视为|另行规定|(?<![严])禁止.*范围|协调.*时|，',head):return
    if sep and (re.search('^(?:根据|在|以|按照|依照|结合|经|依|对|会同|通过|自|就|针对|向|由|因|根据|于|本着|考虑|遵循|从|将|按|把|参照|基于|遵照|除|符合|随|围绕)',head) and not re.search('办理|提供|报告|送达|作出|提出|纳入|颁发|报送|规定执行|征求|处理|设置|告知|登记|通知|申请|组织|签订|制定|履行|受理|采取|公开|听取|报批|缴纳|支付|说明|提交|落实|移交|出具|给予|转送|进行|开展|实施|建立|制止|公示|监督|公告|完成|退还|返还|收集|公布|保障|备案|保存|参加|配备|送交|编制|支付|安排|列入|委托|调查|配置|检查|登记|接受|协商|服务|处理|办理|发放|审查|作出|保护',head)):return
    if rest and re.search('^(?:以及|及其|的|和|或|才能|或者|方可|不可|时|前|后|再由|否则|除|才|方能|还须|始得|但|而|逾期|仍不|经批准后|按以下|在.*后方|构成|拒不|确认后|需要.*的)',rest):return
    ctx,_,party=left.rpartition('，')
    if not balanced(ctx) or not balanced(party):return
    qual=MANNER.match(head)
    mod=qual[0] if qual and len(head)-qual.end()>=4 and not head[qual.end():].startswith(('的','性','、','或','，','和')) else ''
    mode=OPS[op]
    return DISTINCT_LABEL[mode],mode,ctx,party,op,mod,head[len(mod):],sep+rest

def distinct_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not WORD.search(q):continue
        z=distinct_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

ENTRIES={'享有':'right','享受':'right','有权':'right','有义务':'duty','负有':'duty','有责任':'duty','有权利':'right'}
CLAIM_LABEL={'right':'特定人享有权益或待遇的条件','duty':'特定人义务与承担记录'}
CLAIM_KINDS=set(CLAIM_LABEL.values())
KINDS.update(CLAIM_KINDS)
CLAIM_INTRO='''import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

'''
CLAIM_OP=re.compile('享有|享受|(?<![所拥持占具])有权利?|有义务|负有|有责任')
def claim_safe(q):
    from duty_evidence import review_segment
    from policy_measures import GUIDE_GUARD
    from conditional_routes import PROCEDURAL_AVOID,STEP_BLOCK
    return review_segment(q) and not any(p.search(q) for p in (GUIDE_GUARD,PROCEDURAL_AVOID,STEP_BLOCK))

def claim_parse(q):
    if not claim_safe(q) or re.search('除外|另有|，但|不适用|免予|所称|有下列|不再|方可|才可|不应|是否|未能|不得|不符合|不享受|不能|不负|不予|未享受|不能|免于|无须|必须|无权|除.*外|原则上|下列|但是|拒绝|减免.*的，|不按|视为|须经|不受|不履行|危害|行政处罚|，若|否则|申请.*被拒|享有.*权利的|负有.*义务的|依法追究|不因|被取消|取消.*资格',q):return
    m=CLAIM_OP.search(q)
    if not m:return
    left,op,body=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(left)<=192 or not balanced(left):return
    if re.search(r'^(?:不|除|但|无|对未|或者|为了|确认|核实|通过|鼓励|支持|保障|保护|维护|对拒绝)|(?:[的与及为须除非所以非而属和未在不向被无将其按从即要或、是]|拥有|已经|只有|才|不应|保证|保障|负责|使其|确认|要求|明确|认定|同意|属于|承担|指导|建议|符合|批准|通知|督促|取消|并非|指定|剥夺|禁止|申请|停止|检查|知道|决定|列入|审查|保护|授予|应予|符合|确定|以前|以及|之后|报请|视为|理解|依照|根据|按照|允许|有|其中|监督|接受|继续为|提出|扶持|依法对|让|协助|经|授予|未曾|没有|获得|维护|保障其|确保|侵犯|内容|主要|提供|在于|需要|所|均应当|限制|有关|说明|支持|赋予|认为|告诉|法律规定|其所|取消其|保留|允许)$|申请享|建议|保证|应当保障|剥夺|妨碍|侵害|侵犯|督促|确认其|使其|必须|规定.*有权|所谓|影响.*依法|禁止|资格审查|依法保护|停止|取消|是否|核实|不得|中止|限制.*依法|决定是否|有义务|负有|享有|享受|不再',left):return
    if op.startswith('有权') and re.search(r'^(?:属|人|部门|机关|组织|机构|者|利人|利的|的|单位|证|并|和义务|和责任|和权利|、|债权|作出决定的机关|处分的|问题|审核的|要求的|处理的)',body):return
    if op=='负有' and not re.search('义务|责任|职责',body):return
    ctx,_,party=left.rpartition('，')
    if not balanced(ctx) or not balanced(party):return
    # 只在后段是独立句意时才切开，保留同一权利的完整限定。
    match=re.search('，(?:(?:并|还|同时)?(?:有义务|应当|可以|不得|负有|必须|也有|有权|有责任|享有|履行|承担|享受)|任何|有关部门|有关机关|当地|人民政府|县级|所在地|对其|其合法|受理|公安机关|并接受|同时要|并承担|并履行|由|发现|各级|也可以|依照.*规定给予|也应|前款|符合条件|用人单位|组织或者|对于|其他单位|享有.*权利|承担.*义务|组织和个人)',body)
    act=body[:match.start()] if match else body
    rest=body[len(act):]
    if not 2<=len(act)<=210 or not balanced(act):return
    if re.search('^(?:[，、的与和者]|属于|期限|下列|义务的|范围|人员|单位|机构|管辖权的|有关部门|法律规定的$|有关规定的|并|职责的|管理职责的|法律责任的|主管部门|监督职责的|人|是否|领导责任的)|(?:[、与或和的及前后时在为与]|义务的|下列|享有|待遇的|部门|时间内|人员|机关|单位|机构|范围内|期间|义务人|除外|以前|之日|情形|时间|以下|资格的|范围|同期|权利的|责任的|条件下|为止|之一|其|有关规定)$|有义务|应当|可以|不得|必须|有权|负有|享[有受]|履行.*义务|责任人员|责任部门|，.*[应须由]|的，|后，|，但|，不|，其|，如果|，由|，享|并承担|并履行|，承担|，受|，根据|，享受|，未|，另|，除|，其他|，在|，县|，任何|，也|，各|，按照|，本|，并|，依法|，或者|，依据|，实行|，对|，同时|，具体|，禁止|，履行|，享有|，有关|，参加|承担.*义务|按.*规定执行|是指|由.*确定|以及相应的义务|和义务|和责任',act):return
    if op=='负有' and not act.endswith(('责任','职责','义务')):return
    mode=ENTRIES[op]
    return CLAIM_LABEL[mode],mode,ctx,party,op,'',act,rest

def claim_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not CLAIM_OP.search(q):continue
        z=claim_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

REQUIREMENT_KINDS={'局部规范明示行为与前置范围','局部规范选项与范围','局部禁止事项与适用对象'}
REQUIREMENT_INTRO='''import LocalLaw.ScopedActs

/- 只核对节选直接提出的一项要求、禁止或许可。主体、共同限定、例外及后续分支结合原条文核实。
有适用范围但未点明主体时，执行者以同条上下文为准。对事项本身的限制也须查明适用对象。
复合行为须依原文确定并列、选择和先后关系，不从未选择许可推断违法。自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

'''
KINDS.update(REQUIREMENT_KINDS)
REQUIREMENT_OP=re.compile('应当|不得|可以|必须|禁止|严禁|(?<![相适反征效回响供对感支呼答接策顺照])应(?=依法|依照|履行|提供|接受|协助|及时|配合|遵守|保证|责令|确定|建立|执行|设置|保障|提交|采[取用]|设立|检查|安排|将|为|征求|要求|经|实行|加强|组织|做好|公开|公布|办理|具备|以|向|在|予以|进行|制定|确保|按|当|自|妥善|参加|报|符合|如实|明确|定期|负责|保护|尊重|承担|科学|维护|通知|登记|于|对|积极|坚持|遵循|缴纳|支付|按照|签订|优先|设|制订|完成|发放|举行|根据)')
def requirement_parse(q):
    if not claim_safe(q) or re.search('应否|是否|免于|不予|不受|有权|不再|不必|不应|无需|视为|无须|无权|并非|例外|从其|原则上|除外|，但|除.*外|另有|但是|另行规定|不得不|本条所|要求其|责令.*的，|拒绝|依法追究|尚未|没有履行|不履行|未履行|涉及.*的除|下列|有下列|之一的|规定的情形|本条例所称|也就是说|是指|如有|或者可以|或可|方可|才能|才可|才准|在此限|未经批准的，|超过.*期限的，|所称|未按.*依法|解释为|包括.*应当|可以不|不得以.*为由不|指的是|定义|禁止性|违法.*行政处罚|警告|罚款|有管辖权|不得.*应当.*的|没有.*的，|不得.*除非|属于.*的情形',q):return
    m=REQUIREMENT_OP.search(q)
    if not m:return
    op=m[0]
    left,body=q[:m.start()],q[m.end():-1]
    if re.search('突发事件应对|应对工作|应对管理|应对活动|应对能力|应对协作|事件应对|应对措施|应对体系|应对机制|应对突发|应对规划|应对自然|应对重大|应对极端|应对气候|应对情况|应对预案|应对处置|应对条例|应对相关|应对批次|应对工作|其他应当|其他必须|其他可以|属于应|属于必须|属应|现场保护|防范设施|边防|应缴纳的|应支付的|应承担的|应采取的|应履行的|应提供的|应当承担的|应当缴纳的|应当支付的|应当具备的|应当提供的|应当符合的|应进行的|可以取得的|其他不得|应当接受的|应当出具的|可否|边境|应当履行的|应当采取的|任何.*不得以|封山育林的|[，,]高新区应|[，,].{1,18}应(?:予以|支付|安排|缴纳|经|对|办理|为|当|按|根据)|应.*的.*费，|应当.*的地区|应当.*的地方',q):return
    if op=='应' and ('应' in body or '可' in left or re.search('^对(?:法|的|工作|活动|制度|处置|突发|灾害|体系|规划|法律|能力|准备|方案|预案|措施|部门|机制|条例)',body)):return
    if len(left)>185 or not balanced(left):return
    if re.search('^([、，]|或者|除|其中|如|若|如果|但|本条所称|虽然|未按照|拒不|为防止|采取.*方式|上列|对未|属于|有关规定|有以下|是否)|(?:[、与和及或因把对为等有从将不按以向无非未在须是拟所依应欲属的]|其中|采取|认为|明确|指定|只有|包括|指导|支持|保障|应予|作为|提出|告知|视为|责令|通知|建议|批准|另行|决定|法律规定|确认|授予|提交|委托|享有|属于|同意|鼓励|未经|提醒|需要|保证|依照|遵守|按照|要求|申请|承诺|行使|履行|承担|具有|说明|列入|确保|出现|适用|注明|保护|记载|有义务|证明|依法对|禁止|不得|根本|国家规定|规定|指明|下列|督促|鉴定|受理|明确规定|以及|知道|指示|列明|保障|执行|私自|对其|根据|认定|采用|解释|授权|通知其|有权|提出|表示|有以下|确定|对方认为|补足|具备|发现|提出|承担|执行|提请|擅自|未能|知道|知悉|办理|具有|以外|违反|载明|交付|属于|代表提出|记录|确定为|经|含|有权要求|是否|声明)$|未依法|包括|知道|不符合|尚未|认定为|违反.*规定|不履行|表示|认为|拒绝|要求其|未及时|提出.*异议|答复.*情况|超过规定|没有.*依法|知悉|应否',left):return
    if op in ('禁止','严禁') and left and not left.endswith(('，','内','期间','场所','中','上','区')):return
    if not left and op not in ('禁止','严禁','不得','应当','必须'):return
    if op in ('禁止','不得','严禁') and re.search('^(?:[或和性，、及的]|范围|区域|场所|使用的|目录|规定|情形|内容|标志|标识|物品|牌|时间|事项|不|区|期间|地点|者)|禁止.*的区域|的情形|性规定|的禁止|禁止.*行为$',body):return
    end=re.search(r'[，,](?:(?:仍|也|并|还|又|同时|均|且|亦|但)?(?:应当|不得|可以|必须|禁止|严禁)|并由|并经|其余|经批准后|当事人|市人民政府|所在地|县级|由|未经|对未|经查|违反|逾期|无法|不能|否则|报送后|拒不|乡镇|有关部门|其他.*(?:应当|不得)|其.*(?:应当|不得)|授权|涉及|属地|各级|任何|需要.*的|市、|经有|对.*(?:应当|不得)|有.*的，|除|若|并将|如|已|尚|本(?:条|级|市|省|办法)|其中|不得|对拒绝|其他单位|对超过|对其|没有|具体|前款|必要时|符合.*的|被|确有|当.*时|不具备|未取得|不符合|达不到|未能|构成|特殊情况|情节|属于|申请人|经其|未按|鼓励|也可|实际|不愿|确需|仍不|未履行|当事人|造成|并于|或者由|在.*时，)',body)
    act=body[:end.start()] if end else body
    suffix=body[len(act):]
    if not balanced(act) or len(act)<2 or len(act)>211: return
    if re.search(r'^(?:[，、及与的和或且]|以及|范围|下列|之一|属于|行为的|作为.*的|事项|规定的|不予|另行|列举|情形|不再|除外|免除|其他|其余|从事.*行为的|包括.*事项的)|(?:[，、及和或与的于将时前后在按向把对由为]|包括|标准的|时间内|日内|以内|期限内|期间内|期限|之后|以前|期间|情形|之一|工作中|活动中|之后|下列|以外|范围|为止|之后|要求下|前提下|任职期间|基础上|程序|工作日内|依法|具体|原则|按照|依据|根据|职责范围内|区域内|时间|为限|之日起|为主|依照|职责分工|结合实际|实际情况|情况下|必要时|条件|措施的|需要|规定|内容|领导下|情况下|情形下|依照|协商后|同时|有关|权限内|管理部门|在内|选举委员会|采用|加强|负责|分别|之内|范围内|操作规程|有关部门|机构|工作日|一定比例|依规定|根据规定|标准|要求|遵守|程序办理的|选择|之前)$|应当|不得|可以|禁止|必须|严禁|的，|时，|前，|后，|视为|依法予以.*处罚|符合.*的规定的|，(?:其|或由|由|相关|并委托|但|仍|各|有权|可以|需|并由|其他|另|属于|在此期间|涉及|无|对拒|报请.*决定|如|凡|未|不得|经批准|应|可|申请人|主管部门|接受.*的|任何|若|未经|其中|法律|国务院|公安|乡|学校|省|国家|组织.*的|不得|市|县|作为|企业|相关|享受|管理单位|建设单位|被|当事人|有困难|前款|并处|参加.*的|同时由|也|当|不经)|处以|处.*罚款|不再|予以处罚|责令.*改正的',act):return
    if suffix and re.search('^(?:在|按|根据|依据|依照|经|于|从|本着|针对|对|以|结合|就|向|对于|为|通过|由|将|遵循|采取|按照|会同|自|随|优先|因|符合|考虑|遵照|按照各自)',act) and not re.search('提出|出具|作出|建立|完善|接受|开展|办理|缴纳|履行|收取|安排|支付|组织实施|申请|保存|查明|调查|核实|核对|核算|配合|提供|送达|处理|公告|公示|公布|说明|答复|报告|征求|通知|发放|审查|审批|上报|编制|授予|制定|补办|移交|报送|申请|登记|提请|采取.*措施|设置|完成|监督|进行|留存|参加|培训|报批|说明|公告|核定|使用|给予|签订|审议|报请|立案|报备|备案|落实|告知|交付|记录|保障|维护|保护|更正|提交|听取|补偿|表决|处理|查处|报送|审查|列入|确认|公开|重新|建设|检查|受理|查阅|批准|缴费|作出|服务|管理|协商|纳入|出示|报.*批准',act):return
    if suffix and re.search('^，(?:否则|或者|且|的|审批后|并经.*方|如.*不得|经批准后.*才|若|不符合|确有|确需|无法|必要时|有困难|不具备|未履行|未按|逾期|未取得|不能)',suffix):return
    ctx,_,party=left.rpartition('，')
    if not balanced(party) or not balanced(ctx):return
    mode='duty' if op=='应' else OPS[op]
    kind={'duty':'局部规范明示行为与前置范围','choice':'局部规范选项与范围','ban':'局部禁止事项与适用对象'}[mode]
    qual=MANNER.match(act)
    mod=qual[0] if qual and len(act)-qual.end()>=4 and not act[qual.end():].startswith(('的','性','、','或','，','和')) else ''
    return kind,mode,ctx,party,op,mod,act[len(mod):],suffix

def requirement_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not REQUIREMENT_OP.search(q) or x.count(q)!=1:continue
        z=requirement_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

RELATION_MODES={'保护':('受保护事项及适用前提','protectedMatter'),'监督':('监督主体与受监督对象','oversight'),'领导':('领导关系与事项归属','leadership'),'限制':('明示条件下不受特定限制','restrictionLifted'),'追究':('特定发言或表决不受追究','noLiabilityForSpeech')}
RELATION_KINDS={name for name,_ in RELATION_MODES.values()}
KINDS.update(RELATION_KINDS)
RELATION_INTRO='''import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

'''
def relation_parse(q):
    if not claim_safe(q) or re.search('除外|非经|另有|原则上|，但|依法追究|有权|不能|不是|免于|依法不|经批准|所称|下列|是指|违反.*的，|是否|不应该|不应当|不再享有|不能|没有|批评|尚未|有下列|不得.*受|应受|不予|不适用|不按照|未取得|没有履行|免除|除.*外|不履行|构成犯罪|可以不|视为|方可|法律另有|不受理',q):return
    m=re.search(r'(不受|接受|受)([^，,；;。]{1,101}?)(保护|监督和指导|指导和监督|监督检查|监督管理|监督|领导和监督|领导|限制|追究)(?=[，,。；;])',q)
    if not m:return
    op,source,detail=m.groups()
    left=q[:m.start()]
    if detail in ('限制','追究'):
        if op!='不受':return
        if detail=='追究' and not (source=='法律' and '代表' in left and ('发言' in left or '表决' in left)):return
    elif op=='不受':return
    if detail=='保护' and (op!='受' or not re.fullmatch('(?:国家|法律|法律法规|国家法律|国家法律法规|国家和地方政府|国家有关法律法规|法律、法规|法律、法规和规章|国家法律、法规|宪法和法律|中华人民共和国法律|法律和法规|法律和国家|法律及法规)(?:的)?',source)):return
    if detail=='领导和监督':return
    mode='监督' if '监督' in detail else detail
    term=source.rstrip('的')
    if not balanced(left) or not balanced(source) or len(term)<2 or len(left)>203 or len(left)<2:return
    if re.search('^(?:[、的或及和]|或者|经过|办理|向|在.*的，|组织.*开展)|接受|受到|应当|不得|负责|配合|督促|依法进行|按照|依照|采取|享有|参加|实行|没有|所有权.*受到|限于|监督管理部门.*依法|查处|应予|受理|聘用|依法开展|依法保护|经营活动.*受|取得|进行|委托|保障|使用.*的|作为|提供|依法接受|未履行|受到|保护.*的保护|必须',source):return
    if mode in ('监督','领导') and not re.search('政府|国家|集体|行政|部门|机关|选区|选民|委员会|代表|选举单位|公众|群众|职工|社会|工会|人大|机构|联社|大会|人民|成员|主任|司法|公民|居民|村民|监事|上级|基层|办公室|各界|同级|公众|业主|局|院|协会|代表团|党组|新闻|舆论|委员',term):return
    if re.search('^(?:[、及和]|或者|因未|对不|为了|禁止)|(?:[、与及由和不为向从在未尚非可免的或须]|可以|不得|未曾|依法不|不再|依照|未能|拒绝|不予|拒不|无权|无须|无需|有权|认为|取消|依法应当|规定的|应予|受到|享有|应当不|履行|决定|负责|监督|组织的|要求|确定|根据|按照)$|应当.*的，|不再|不在|不受|未按|擅自|依法处理|不予|未接受|不服|申请.*被|未.*的，|不承担|不具备|仅限|不.*依法|不符|未经|符合.*后.*才能|应当接受|保证.*接受|保障.*接受|承诺|被依法',left):return
    if mode in ('监督','领导','保护') and re.search('拒绝|拒不|不接受|应否|逃避|阻碍|妨碍|任何.*不得|应当由|下达|进行.*时|接受.*的|免受|排除|无需|免于|应当.*受|不愿|没有|不.*可以|允许.*接受',left):return
    if re.search('^[，,](?:除|若|如|但是|但|否则|须经|方可|仍须|不在此限|必要时|并非|不得不|具体由)',q[m.end():]):return
    return RELATION_MODES[mode][0],mode,left,op,source,detail

def relation_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if '受' not in q or x.count(q)!=1:continue
        z=relation_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]
def relation_render(tag,kind,quote):
    label,mode,left,op,source,detail=relation_parse(quote)
    assert label==kind and left+op+source+detail in quote
    r=RELATION_MODES[mode][1]
    return f'''inductive ExpressRelation_{tag} where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_{tag} (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_{tag} × String) :=
  if sameMatter && applies "{left}" && !hasException then some (.{r}, "{source}{detail}") else none
theorem rule_{tag} (s : String → Bool) (linked excepted : Bool) :
    check_{tag} s linked excepted = some (.{r}, "{source}{detail}") ↔
    linked = true ∧ s "{left}" = true ∧ excepted = false := by
  simp [check_{tag}, and_assoc]
example : check_{tag} (fun _ => true) true false = some (.{r}, "{source}{detail}") := rfl
example : check_{tag} (fun _ => true) true true = none := rfl
example : check_{tag} (fun _ => false) true false = none := rfl
example : check_{tag} (fun _ => true) false false = none := rfl'''

PUBLIC_LABEL={k:'同一事项的主体范围与'+v for k,v in NAMES.items()}
PUBLIC_KINDS=set(PUBLIC_LABEL.values())
KINDS.update(PUBLIC_KINDS)
PUBLIC_SKIP=re.compile(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|战备|国防|军|武器|射击|战斗|手榴|射程|侦查|侦察|空袭|民兵|防空|炸|爆|雷管|火工|武装|枪|刀具|暴力|袭击|危化|危险化学|放射|剧毒|易制毒|恐怖|安防|安检|侦测|防范设施|防护设施|警械|保卫|演练|排查技术|防盗|防爆|监控|报警|警报|反间谍|涉密|防卫|布控|巡逻|人体|器官|配型|职业暴露|配制|剂量|采集血|献血|采血|输血|传染|防疫|检疫|疫源|疫情|病原|有害生物|动物疫|畜禽疫|生物|消毒|病虫|菌|病毒|药物|用药|试剂|制剂|毒品|毒株|样本|检材|疫苗|实验|核酸|操作|疫病|基因|试验|免疫|繁殖|培育|培养|育种|接种|网络安全|漏洞|入侵|攻击|计算机信息系统|网络安全|技术防范|物防|技防|查缉|缉毒|血|艾滋|标本|样品|种质|种子|药|物种|技术规程|安保|安全检查|防护器材|红外|安全防范|武力|安检|侦查|制暴|制伏|技术措施|临床|诊断|治疗|处方|处置技术|动物诊疗|病|生物|防治|隔离|有毒|危险废物|伤害|废弃物处理|无害化处理|医疗废物|疫|动物卫生|兽医|灭杀|毒性|狩猎|捕杀|检测技术|防护装备|农业技术|尸体|化学|警戒|疾病控制|遗传|病害|病媒|寄生虫|致病|化验|防控技术|扑杀|传病|隔离|病理|病例|病种|毒素|农药|有毒|急救技术|抢救|诊疗技术|医疗技术|诊断标准|化学品|治疗方法|诊疗方案|设施布局|救治措施|刑事侦|武警|应急处置技术|危险物品|防护装置')
def public_safe(q):
    from consequence_checks import SKIP,EXTRA,FILTER
    return len(q)<=330 and not any(g.search(q) for g in (SKIP,EXTRA,FILTER,PUBLIC_SKIP)) and balanced(q)
PUBLIC_REL=re.compile('应当|必须|不得|可以|禁止(?!性|区|范围|目录|标志|标识|性规定)|有权(?!人|利|属|机关|机构|部门|单位|组织|企业|证|的|方|代表|转让|登记)')
PUBLIC_MANNER=re.compile('^(?:依法及时|依法主动|依法公开|及时主动|无正当理由|未经许可|未经批准|未经同意|擅自|及时|依法|如实|主动|立即|定期|按期|按时|免费|无偿|书面|直接|自行|共同|分别|自愿|优先|事先|公开|严格|逐级|同步|统一|独立|全面|合理|适时|依规)')
def public_parse(q):
    if not public_safe(q) or re.search('的其他|所称|是指|本条规定的|下列|之一的|：|另有|除外|但是|，但|前款|以上所称|应否|是否|不予|无须|无需|除.+外|免于|免予|可以不|不得不|无权|不应当|并非|不必|不可以|违法行为的|未按照|未依法|未履行|依法应当|原应当|本应当|不履行|应当履行的|原则上|一般应当|不再|有权要求其|未取得.*可.*的|并不|否则|追究刑事|规定应当|违反.*规定的，|应当.*，方可|处罚|罚款|处分|以外的|以外，|不是|立法目的|对.*规定的行为|作出.*决定的，|除非|有下列|禁止性|“|”',q):return
    ops=list(PUBLIC_REL.finditer(q))
    if len(ops)!=1:return
    m=ops[0];op=m[0];head=q[:m.start()];act=q[m.end():-1]
    if len(head)>140 or len(act)<3 or not balanced(head) or not balanced(act):return
    if re.search('^(?:为了|为使|如果|凡是|违反|对未|对于未|其他|加强对|责令|没有|依法对|禁止|各类违反)|(?:以|不|或|未|对|无|有|为|属于|依据|按照|除|或是|之外|没有|取消|其他|是否|认为|不能|规定|关于|宣布|提出|列明|确定|一些|县级以上|包括|经|针对|适用|对于|依法确定|符合|指|明知|应|审查|或者|法律法规规定|向|与|造成|以及|相应|依照|有关|和|予以|而|要求|准许|、|及|的其他|也不|不属于|应当由)$|因.*未|未按|根据.*规定的|致使|本指引|设立.*的条件|按照.*要求的|明确.*义务|管理范围|如未|概念|不准|不属|不包括|是由|经常需|未对|依法没有',head):return
    if re.search('^(?:的|和|与|、|或者|其|以外|已|有关规定的|在内|由.*的，.*的|情形|行为|事项|要求的|提交的|凭.*证的|标志|性|类别|提供的|报送的|予以的|符合的|采取的|予以保护的|具备的|遵守的|禁止|遵循的|享有的|履行的|承担的|作出的|执行的)|(?:的|的行为|情形|行为的|除外|未履行|不履行|情形的|规定的行为|情形之一|方可.*|才能.*)$|[，,](?:但|除|否则|可以|然而|无须|需要.*的，|有权|方可|如有|按照.*规定处理|向.*申请的，)|的情况下|的情形|的除外|未按.*的，|属于.*的，|应予|可不|视为|是指|不享有|属实的，|，由.*责令|违反.*的，|有权利|明知|其余的|不受.*限制|经.*批准的，|条件之一|法定情形',act):return
    if op=='禁止' and (head and not head.endswith(('，','内','市','县','区','范围','场所','区域','地方','乡','镇','地','期间','本省','境内','流域','段','水域','本州'))):return
    if op!='禁止' and (len(head)<2 or head in ('也','并','还','均','省','县','市','都','或')):return
    context,_,party=head.rpartition('，')
    if not balanced(context) or not balanced(party):return
    if party.endswith('方') or re.search('方可|方能|应当.*的标准|有权得到的|应当.*等行为|依法可以|在.*的过程中，.*的，.*应当|或者可以|有权对.*的决定|其他应当|不能.*应当|设立禁止|经批准可以.*的|可以作为.*的依据的|可以.*为由|不得已|可以.*应',q):return
    if re.fullmatch(r'（[一二三四五六七八九十]+）',party) or len(party)<3 or op=='禁止' or party.endswith(('的','时','后','前','内','期间','情况下','其中','情形','范围','情形下')) or party.startswith(('按照','在','经','从','依照','根据','对','为了','依据','关于','因','由')):
        context=head.rstrip('，') or '条文适用范围'
        party='依原条核实的行为主体或事项'
    else:
        context=context or '依原条确定的共同前提与适用范围'
    manner=PUBLIC_MANNER.match(act)
    modal=manner[0] if manner and len(act)-manner.end()>=3 and not act[manner.end():].startswith(('的','与','和','、','或','，','性','化','地','及','向','权')) else ''
    mode=OPS[op]
    return PUBLIC_LABEL[mode],mode,context,party,op,modal,act[len(modal):]
def public_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if x.count(q)!=1 or not PUBLIC_REL.search(q):continue
        z=public_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

PAIR_HOLDERS={'duty':'组织与个人的义务适用及履行','ban':'组织与个人的行为限制及命中','right':'组织与个人的权利适用及行使','choice':'组织与个人的可选办理与采纳'}
HOLDERS_KINDS=set(PAIR_HOLDERS.values())
KINDS.update(HOLDERS_KINDS)
HOLDERS_INTRO='''import Std

/- 只翻译明示主体的类别、前置限定和该分句列明的行为类别。按原文分别核实其适用前提及例外。
holder 使用“单位”“组织”“个人”等原文称谓。即使数类主体并列，仍须在同一事件下按各自资格判断。
事项目的、前款、但书、期限和技术条件由外部核实。行为事实须对应所引分支，节选可能止于规范词。
none 只表示不按此分支判断。缺少事实时不作输入。未行使权利或未采纳可选措施不表示违反义务。 -/
namespace LocalLaw.Supplement

'''
HOLDER_HEAD=re.compile(r'^([^。；：]{0,68}?)(单位|组织)(和|与|或者|或|及|、)个人(，?)(均|都|皆|也|一律|均应予)?(应当|必须|有义务|不得|有权|可以)(?!利|属|人|无须|不再|的|不予|已)')
def holder_parse(q):
    from consequence_checks import SKIP,EXTRA,FILTER
    from scoped_acts import balanced
    from office_remits import role_excerpt
    if not q or any(p.search(q) for p in (SKIP,EXTRA,FILTER)):return
    m=HOLDER_HEAD.match(q)
    if not m:return
    prefix,org,connector,sep,each,op=m.groups('')
    if prefix not in ('任何','各','所有','一切','有关','相关','其他','','任何有关','各类'):
        if not re.search(r'(?:的|有关|相关|任何|，|其他|经营|管理|用水|使用|建设|生产|排污|责任|经营管理|从业|经营者|用地|作业|实施|养护|销售|施工|维护|运输|产权|所有权|经营性)$',prefix):return
        if re.search('(?:下列|其他.*应|机关、|个人|有权|不得|组织和|单位、|责令|应当|必须|给予|可以|单位和|属于|监督|没有|不予|，由|告知|委托|或者其他|要求|严禁|任何其他|不再|^[一二三四五六七八九十]|^（|^鼓励|^对.*作出|^对.*成绩|^由于|^经.*同意|^经.*许可|对.*贡献|^(?:支持|引导|禁止|帮助|指导|未经|奖励|查处)|^(?:和|与|及|、)|[、及或和与]$)',prefix):return
    if not balanced(prefix) or role_excerpt(m[0],'')!=m[0]:return
    body=q[m.end():]
    if re.search(r'^(?:不|的|由.*的，|履行的|承担的|符合的|提供的|采取的|依法享有的|受到的|知道|，|、|以外)|的除外|要求.*的行为|的情形|依法应当|不得已|，但|，否则|，除.*外|之一的|是否|例外|另有规定|除非|不受.*限制|(?:的|情况|情形|之一)$',body):return
    if not body and prefix in ('任何','所有','一切',''):return
    mode='duty' if op in ('应当','必须','有义务') else 'ban' if op=='不得' else 'right' if op=='有权' else 'choice'
    return PAIR_HOLDERS[mode],mode,prefix,org,m[0],body
def holder_select(text):
    from office_remits import role_excerpt
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',body):
        m=HOLDER_HEAD.match(seg)
        if not m or len(seg)-m.end()<2 or body.count(m[0])!=1:continue
        if re.search(r'^(?:依法不|不|无须|其他|已经|以外|提出的|的|，)|(?:的|情形|情况|之一)$',seg[m.end():]):continue
        q=role_excerpt(seg,m[0])
        if q.endswith(('不得违反法律、法规规定','不得违反规定')):continue
        tail=q[len(m[0]):]
        if re.search('，[^，]{0,36}(?:应当|有义务|有权|须要|必须|不得|可以)',tail):
            tail=re.split('，(?=[^，]{0,36}(?:应当|有义务|有权|须要|必须|不得|可以))',tail)[0]
            q=m[0]+tail
        if q==m[0] and (m[1] in ('其他任何','其他有关','任何有关') or not m[1] or m[1] in ('任何','一切','所有','其他','有关','相关')):continue
        r=holder_parse(q)
        if r:return [r[0],q,[len(x) for x in r[2:]]]
def holder_render(tag,kind,quote):
    label,mode,pre,org,header,action=holder_parse(quote)
    assert kind==label and quote==header+action
    positive,negative={'duty':('已履行该义务','未履行该义务'),'ban':('命中本项禁止行为','未见本项禁止行为'),'choice':('采纳本选项','未采纳本选项'),'right':('行使本项权利','未行使本项权利')}[mode]
    return f'''-- 主体前提和行为分别按本条完整分句确认。
def check_{tag} (holder : String) (qualifies sameEvent exempt didAct : Bool) : Option String :=
  if (holder = "{org}" ∨ holder = "个人") ∧ qualifies = true ∧ sameEvent = true ∧ exempt = false then
    some (if didAct then "{positive}" else "{negative}")
  else none
theorem rule_{tag} (holder : String) (a s x d : Bool) :
    (check_{tag} holder a s x d).isSome = true ↔
    (holder = "{org}" ∨ holder = "个人") ∧ a = true ∧ s = true ∧ x = false := by
  unfold check_{tag}
  split <;> simp_all
example : check_{tag} "{org}" true true false true = some "{positive}" := by decide
example : check_{tag} "个人" true true false false = some "{negative}" := by decide
example : check_{tag} "不属列明类别" true true false true = none := by decide
example : check_{tag} "个人" false true false true = none := by decide
example : check_{tag} "{org}" true true true true = none := by decide'''

EXACT_OPS={k:'整句前提与'+v for k,v in NAMES.items()}
EXACT_KINDS=set(EXACT_OPS.values())
KINDS.update(EXACT_KINDS)
EXACT_SHAPE=re.compile(r'([^。：:;；]{1,122}?)(应当|必须|不得|可以|有权)([^。；;：:]{2,268})[。；;]')
def entire_parse(q):
    from local_referrals import basis_safe
    if not basis_safe(q) or re.search('应令|损失由|安全检查|信息基础设施安全|预警装置|防范技术|技术参数|警卫|治安防控|安保工作|警务|药品|药材|供血|生物|监控|武术|保密|麻醉|成瘾|燃放|浓度|饲养|易燃|技术防范|防护|防盗|毒性|致害|病虫|捕杀|检验检疫|防治技术|传染|防控技术|安检|侦查|禁毒|消防设施|侵入|爆|监视|技术操作|涉枪|武装|军事|检测|下列|有以下|条例所称|是指|指的是|情形之一|，但|除外|另有规定|另行规定|能够|适用本|，除|不予|免于|免除|无须|无需|不应|不必|依据.*有关规定的，|是否|处罚|罚款|处以|违法|责令|违反|追究|，并由|未按|规定应当|应当知道|应当具备|规定的其他|包括|不得已|知道或者|经由|有权机关|有权利|提出的.*可以.*的，|有下列|允许.*可以',q):return
    x=EXACT_SHAPE.fullmatch(q)
    if not x or len(re.findall('应当|必须|不得|有权|可以|禁止|严禁|鼓励',q))!=1:return
    prefix,op,action=x.groups()
    if not basis_safe(prefix) or not basis_safe(action):return
    if re.search('(?:不|无|未|所|有|可|应|是否|指|或|规定|以及|要求|包括|认为|使|须|按照|依照|根据|是|无须|，但|被|准许|有权|享|和|与|及|的其他|对|提醒|告知|保证|督促|建议|否|内|以及其他|称|有权利|按|除|其他|属|组织开展|作为|何种|提出|审查|、|确定|等|设|受|没有|需|并非|向|，为|，对|关于|属于|明确|引导|确认|说明|含)$|^（[一二三四五六七八九十\d]+）|^(?:对.*的|.*事项|.*的行为|[不无]|凡|由于|按照规定|本条例|规定|其中|除|第一项|其他|依法|有权|对于|在.{0,5})$|以及其他|符合.*的.*之一|单位或者个人在|除.*之外',prefix):return
    if re.search('^(?:不|、|等|由|和|或|指|提出的|的|包括|是|有下列|依照前|按照前|具有下列|按照下列|[，,]|采取以下)|例外|审批的，|情形|的除外|属于[，。]|另行|[，、及和与或]$|的，|，(?:.*由.*承担|并由|由|或者|对.*的|其|经批准|经同意|经.*后|按照.*的|可|其他|对于|自|其中|以及其他|有条件的|该|未|如|其他|任何|但|因|由此|则|涉及|经批准的|经.*同意|县级|各地|不|使|还需|没有|除|如有|否则)|之外|以及其他.*的|(?:按|按照|没有|确定为|其他|以下|的情形|的行为|范围内|需要|办法由|已经|违反|内的|的|以外|之内|属|属于|之一)$',action):return
    subject=prefix.split('，')[-1]
    if not subject or not re.search(r'(?:政府|单位|组织|人|机构|主管|委员会|企业|公司|部门|协会|学校|团体|机关|场所|代表|个人|办事处|经营者|主体|公民|专门委员会|社会组织|所有者|街道办|居民|委员|农民|会议|村民|人员|当事人|成员|业主|法人|平台|管理者|负责人|权利人|参与者|申请者|出租方|承租方|一方|各方|设施|管理方|户|经营户|有关方面|管理局|理事会|常委会|总工会|工会|行业|媒体|报刊|城市|规划|项目|村民小组|有关各方|企业事业单位|集体|大专院校|公安|法院|检察院|代表大会|组织者|执法人员|学生|乡镇|公用企事业单位|各级政府|工作人员|乡（镇）|村（居）民委员会|县（市、区）|管理处|管理站|医院|各界|委托方|公共场所|职工|志愿者|董事会|社团|会|办|局|中心|监管部门|人民团体|社|市民|承包方|经营单位|社区|申请人|政府及其有关部门|乡、镇|管理机关|土地使用者|所有权人|权人|教育机构|新闻媒介|相关方|组织机构|职能部门|市|本省|本区|机关团体|自治区|特区|经营主体|群众|职能机构|代表团|合作社|城市管理者|业主大会|服务者)$',subject):return
    ctx=prefix[:-(len(subject)+1)] if prefix!=subject else ''
    if ctx and not basis_safe(ctx):return
    if not basis_safe(subject):return
    match=MANNER.match(action)
    how=match[0] if match and len(action)>len(match[0])+2 else ''
    return EXACT_OPS[OPS[op]],OPS[op],ctx,subject,op,how,action[len(how):]
def entire_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall('[^。；;]+[。；;]',x):
        if not EXACT_SHAPE.fullmatch(q) or x.count(q)!=1:continue
        z=entire_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

PARTY_ROLES={'应当':'duty','必须':'duty','有义务':'duty','可以':'choice','不得':'ban','有权':'right','负责':'remit'}
PARTY_FIND={'remit':('已见履职记录','未见履职记录'),'duty':('已记载履行','缺履行记录'),'choice':('已作选择','未作选择'),'right':('已行使','未行使'),'ban':('记载受限行为','未见受限行为')}
PARTY_LABELS=dict(zip(PARTY_FIND,['明示办理主体与职责范围','明示义务主体与共同条件','行使选择权的主体范围','权利行使者与适用条件','行为限制对象与共同例外']))
PARTY_KINDS=set(PARTY_LABELS.values())
KINDS.update(PARTY_KINDS)
PARTY_INTRO='''import Std

/- 此处仅翻译明示的主体范围、规范类型及必要前提。核实身份时采用原文所列的完整称谓或并列分项。
命中一项只表明当事人在列明的主体范围内。共同办理、上下级分工、地域、时间及其他条件依归档全文核实。
recorded 以原句节选关联同一条号下的行为记录。若节选止于职责词，具体行为和限定方式仍按原句整体核对。不能据此判断法律责任。
-/
namespace LocalLaw.Supplement

'''
PARTY_RX=re.compile(r'([^，,：:。；;]{2,74}?)(应当|必须|有义务|可以|不得|有权(?!利|人|限|机关|部门|单位|属|机构|方|转让|证|益|组织|者)|负责(?!人|的|制|部门|单位))')
PARTY_END=re.compile(r'(?:机关|委员会|政府|办事处|管理处|主管部门|部门|机构|办公室|常委会|行政机关|企业|公司|协会|团体|中心|代表大会|大专院校|银行|法庭|法院|检察院|学校|单位|组织|单位和个人|公民|经营者|代表|委员|当事人|职工|个人|业主|使用人|居民|村民|所有人|管理人|委托人|代理人|申请人|用人单位|开办者|代理机构|家长|承包人|承包方|发包方|监护人|提供者|成员|工会|从业人员|管理者|组成人员|合作社|服务者|负责人|工作人员|调解员|教师|志愿者|学生|承租人|出租人|经营户|乡镇|行政相对人|义务人|权利人|董事会|理事会|幼儿园|新闻媒体|人民团体|行业协会|报刊|行政管理局|局|城镇居民|市民|消费者|建设者|法人|职能机构|开发商|物业服务人|养犬人|登记人|议案提出人|用户|人民代表|业主大会|社员|未成年人|企事业单位|投标人|招标人|采购人|受托人|建设方|销售者|生产者|自然人|学校|保护机构|经营方|乡（镇）人民政府|社区|管理委员会|社会公众)$')
def party_parse(q):
    from local_referrals import basis_safe
    m=PARTY_RX.match(q)
    if not m or not basis_safe(q):return
    who,op=m.groups()
    if not PARTY_END.search(who) or re.search(r'^(?:如|其|经|为|除|由|凡|依|在|对|向|因|使|关于|下列|有下列|进行|建立|未经|未依法|从|要求|根据|属于|按照|非|是|本条例|接受|符合|给予|涉及|有[一二三四五十]|与|并|同|将|或者|按|协助|但|、)|其中|按照|应当|规定|委托的|决定|依法|经批准|有下列|负责|涉及|设立|建立|需要|事项|取消|工作由|原则|提出|免除|有权|有义务|以外|以上的|必须|违法|其他有关的|且|未经|职责|属于|另有|同意|有责任|是指|取得|指定|办理|超过|达到|享受|违反|上报|可能|组织.*实施|的有关|申请.*由|前款|除外|本条|实行|不属于|接受|其他情形|形成|明确|指导|委托.*办理|及其[^、]*的|有关的|分工|会同|根据|设在|分级|选举|经费|予以|按照|设区的市人民政府确定|授权|是|同时',who):return
    if re.search('传染|疾病|兽医|屠宰|种群|饲养|监测|蚕种|监控|检测设备|非现场|装置|仪器|警示设备|卡口|易燃|安全防护|装备|血站|射击|联网|警|火工|公安全|安全检查|安全保卫|安防|网络|毒|警报|战时|治安|安全防范|实验|生物|畜禽|医药|医疗|预警|安全监控|生化|武装|民兵|枪|弹药|军事|国防|防空|军队|部队|战备|检测|病毒|种子|危险|危化|反恐|疫情|防疫|防治|动植物|执勤|侦察|保密|烟花|爆|防护|消防设施|警戒|公安|放射|紧急避险|病害',q):return
    groups=who.split('或者') if who.count('或者')==1 else who.split('、')
    if re.search('与|以及|和|及其|街道办事处和|蚕种|等部门|等单位',who) or len(groups)<2 or not all(PARTY_END.search(a) and basis_safe(a) for a in groups) or len(groups)>7 or any(w in who for w in '的（）') or who.startswith(('各','本','县级','省','国家','市','所有','任何')):groups=[who]
    if len(groups)==1 and who in ('任何单位和个人','单位和个人','任何组织和个人','组织和个人','单位或者个人','任何单位或者个人'):groups=[('组织' if '组织' in who else '单位'),'个人']
    action=q[m.end():]
    if not action and len(groups)==1 and not re.search('及其|以上|各级|以及|、|或者|有关部门|[和与].+(?:政府|部门|机构|组织|单位|人员)',who):return
    if action and re.search('规定$|^在.{0,46}(?:的|前|时|后|期间|基础上|范围内|节点|内)$|根据.*(?:需要|规定|要求|特点|规划|职责|标准)$|^(?:按照|依照).*?(?:规定|需要|要求|标准|办法|期限)$|^(?:结合|按照|根据|依据)[^，]*$|条件下$|^(?:依照|按|对|对于|自|按照|通过|在)[^，]*[前后的时内上]$|下列|：|时$|内$|为下|(?:之前|以后|之后|过程中|之日起|根据需要)$',action):return
    if action and (not basis_safe(action) or re.search('(?:之一|另行|除外|另有|其他.*的|情形|的，|的$|[和与及、]$|法律责任|处罚|追究|^不|^的|^人|^制|^承担的|^有下列|^或者|^者|^应当|^予以.*的|应当|不得|必须|可以|有权|，但|下列|是指)',action)):return
    role=PARTY_ROLES[op]
    return PARTY_LABELS[role],role,who,op,groups,action
def party_select(text):
    from office_remits import role_excerpt
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for seg in re.split('[。；;]',x):
        m=PARTY_RX.match(seg)
        if not m or x.count(m[0])!=1:continue
        tail=seg[m.end():]
        if len(tail)<2 or re.search('^(?:应当|必须|的|人|制|[，、]|不得|有权|权利|无须|也不|或者|不|参与的|负责的|未|已经|通过的)|的除外|的情形|，但|应当.*的，|应当履行的|；|可以.*的，|^(?:指导|实施|负责|管理|组织|注册|办理|审批|处理|执行|承担|出具|提供|批准|核准|行使)的|的(?:部门|事项|机构|人员|组织|情况|行为)[，、]|之一$|的$',tail):continue
        full=role_excerpt(seg,m[0])
        for q in dict.fromkeys([full,m[0]]):
            z=party_parse(q)
            if z:return [z[0],q,[len(z[2]),len(z[3]),len(z[4]),len(z[5])]]
def party_render(tag,kind,quote):
    typ,role,who,op,groups,action=party_parse(quote)
    assert typ==kind and who+op+action==quote
    labels='['+', '.join('"'+x+'"' for x in groups)+']'
    yes,no=PARTY_FIND[role]
    return f'''def subjects_{tag} : List String := {labels}
def check_{tag} (party : String) (sameCase termsMet exception : Bool) (recorded : String → Bool) : Option String :=
  if party ∈ subjects_{tag} ∧ sameCase ∧ termsMet ∧ ¬exception then
    some (if recorded "{quote}" then "{yes}" else "{no}")
  else none
theorem rule_{tag} (p : String) (same applicable exempt : Bool) (done : String → Bool) :
    (check_{tag} p same applicable exempt done).isSome = true ↔
      p ∈ subjects_{tag} ∧ same = true ∧ applicable = true ∧ exempt = false := by
  simp [check_{tag}]
example : check_{tag} "{groups[0]}" true true false (fun _ => true) = some "{yes}" := by decide
example : check_{tag} "{groups[-1]}" true true false (fun _ => false) = some "{no}" := by decide
example : check_{tag} "未列入" true true false (fun _ => true) = none := by decide
example : check_{tag} "{groups[0]}" true true true (fun _ => true) = none := by decide
example : check_{tag} "{groups[0]}" false true false (fun _ => true) = none := by decide'''

INTRO='''import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

'''
def render_clause(tag,kind,quote):
    if kind in PARTY_KINDS:return party_render(tag,kind,quote)
    if kind in HOLDERS_KINDS:return holder_render(tag,kind,quote)
    suffix=''
    if kind in RELATION_KINDS:return relation_render(tag,kind,quote)
    if kind in EXACT_KINDS:
        typ,mode,context,party,op,qual,act=entire_parse(quote)
    elif kind in PUBLIC_KINDS:
        typ,mode,context,party,op,qual,act=public_parse(quote)
    elif kind in REQUIREMENT_KINDS:
        typ,mode,context,party,op,qual,act,suffix=requirement_parse(quote)
    elif kind in CLAIM_KINDS:
        typ,mode,context,party,op,qual,act,suffix=claim_parse(quote)
    elif kind in DISTINCT_KINDS:
        typ,mode,context,party,op,qual,act,suffix=distinct_parse(quote)
    elif kind in ENTITLEMENT_KINDS:
        typ,mode,context,party,op,qual,act,suffix=entitlement_parse(quote)
    elif kind in INITIAL_KINDS:
        typ,mode,context,party,op,qual,act=initial_parse(quote)
    elif kind in CLAUSE_KINDS:
        typ,mode,context,party,op,qual,act=clause_parse(quote)
    elif kind in GROUP_ACT_KINDS:
        typ,mode,context,party,op,qual,act=group_act_parse(quote)
    elif kind in UNIT_KINDS:
        typ,mode,context,party,op,qual,act=unit_parse(quote)
    elif kind in LEAD_KINDS:
        typ,mode,context,party,op,qual,act=lead_parse(quote)
    elif kind in SUBJECT_KINDS:
        typ,mode,context,party,op,qual,act=topic_parse(quote)
    else:
        typ,mode,context,party,op,qual,act=admin_parse(quote) if kind in ADMIN_KINDS else parse(quote)
    assert typ==kind and quote[-1] in '。；;，'
    if kind in PUBLIC_KINDS:
        assert quote.endswith(op+qual+act+quote[-1]) and (party in quote or party=='依原条核实的行为主体或事项')
    else:
        assert (context+'，' if context else '')+party+op+qual+act+suffix+quote[-1]==quote
    if kind in LEAD_KINDS|UNIT_KINDS|CLAUSE_KINDS|INITIAL_KINDS|ENTITLEMENT_KINDS|DISTINCT_KINDS|CLAIM_KINDS|REQUIREMENT_KINDS and not (party and (ADMIN_PARTY.search(party) or TOPIC.search(party))):
        context=(context+'，' if context else '')+party
        party='本分句依上下文确定的适用主体'
    if kind in UNIT_KINDS|GROUP_ACT_KINDS|CLAUSE_KINDS|INITIAL_KINDS|ENTITLEMENT_KINDS|DISTINCT_KINDS|CLAIM_KINDS|REQUIREMENT_KINDS and not context:
        context='本条适用范围与共同条件'
    if kind in GROUP_ACT_KINDS and not party:
        context,_,party=context.rpartition('，')
        if not context:context='本条适用范围与共同条件'
    yes,no=ANS[mode]
    a,b=(no,'pending') if qual else (yes,yes)
    return f'''def check_{tag} : Rule :=
  ⟨"{context or party}", "{party or context}", "{qual}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = outcome check_{tag}.mode true ↔ e.sameEvent = true ∧
    e.applies check_{tag}.context = .yes ∧ e.party check_{tag}.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_{tag}.action = .yes ∧ qualification check_{tag} e = .yes :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .{no}, .pending, .{a}, .{b}] := by rfl'''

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

INTRO='''import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

'''
def render_clause(tag,kind,quote):
    typ,mode,context,party,op,qual,act=admin_parse(quote) if kind in ADMIN_KINDS else parse(quote)
    assert typ==kind and (context+'，' if context else '')+party+op+qual+act+'。'==quote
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

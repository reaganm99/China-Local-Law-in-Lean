"""本地用语和定义描述的一致性。按原有次序完整保留释义，不拆开定语中的列举。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

KINDS={'本法规术语与完整定义的双向比对'}
PAIR=re.compile(r'(本(?:条例|办法|实施办法|规定|规则|细则|实施细则|决定|自治条例|单行条例|法规|章|条|款)(?:中)?所称的?)([^，。；：:;,]{2,46}?)(，是指|是指|，指|,是指|,指)([^。；：;:]{3,300})。')
DROP=re.compile(r'另有规定|依照前|依照本|以下称|下列|参照|简称|前款|前项|本条第|另行|视为|不适用|除外|不包括|不属于|等情形之一|不得|不含|但|本条例所称.*是指.*是指|在本条例施行前|应当|必须|解释权|作出规定|属于本条例|按照本|另有约定|不在此限|不计入|另有解释|另作规定|为本条例|不在本|不视为|不认定|下称|以下简称|战备|民兵|战时|军事|防空|爆炸|特种设备|侦察|安检|保卫|医疗|公安|畜禽|农业技术|种植技术|动物|临床|生物|酿造|养殖|物种|病虫|病原|遗传|疫|警|枪|战斗|制毒|弹药|抢险|应急|国防|防卫|犯罪|检测|菌|治疗|消毒|反恐|武装|技术防范|突发事件|网络安全')
def parse(q):
    if re.search('机场|无线电|导航|试验技术|化学|矿井|野生|种子|辅警|警务|民警|畜禽|生物|危化|有害|安全防范|处置技术|防卫|武装|军民|卫星|作战|应急|病虫|测控|信号干扰|暴力|威胁|军人|航天|部队|通讯设备|检测设备',q):return
    m=PAIR.fullmatch(q)
    if not m or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,DROP)):return
    prefix,term,link,meaning=m.groups()
    if term==meaning or '所称' in meaning or '是指' in meaning or '是指' in term:return
    if term.startswith(('以下','的','下','各类下','有关下','，','与','包括','是指','或','和','但','指的是')) or term.endswith(('、','和','或','及','的','等','以及','与','；')):return
    if any(c in term for c in '、；／/') or any(w in term for w in ['或者','以及','是指','分别','指的','和其他','又称']):return
    if meaning.startswith(('、','前款','第二款','除','，','为下','由有关','以下情形','以及','或者','《本条例','上款')):return
    if meaning.endswith(('下列','以下','有','、','和','或','及','以及','但是','其中','，','即','，等','除外')):return
    if any(s.count(a)!=s.count(b) for s in (term,meaning) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    return '本法规术语与完整定义的双向比对',prefix,term,link,meaning
def select(text):
    if '所称' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not x.endswith('。') or len(x)>1050 or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('不包括|另有规定|除外|不适用|但不|例外|不含|不属于',x):return
    for s in x[:-1].split('。'):
        q=s+'。'
        if '所称' not in q or x.count(q)!=1:continue
        r=parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]


LOCAL_TERM='地方用语在完整释义下的个案归类'
LOCAL_TERM_KINDS={LOCAL_TERM}
KINDS.update(LOCAL_TERM_KINDS)
def local_term_parse(q):
    from duty_evidence import review_segment
    from scoped_acts import balanced
    m=PAIR.fullmatch(q)
    if not m or not review_segment(q):return
    prefix,term,link,meaning=m.groups()
    if len(term)>38 or not balanced(term) or not balanced(meaning):return
    if term==meaning or re.search(r'^(?:各|和|的|指|前|为|由|与|及)|是指|所称|、|其他称|以及|或者|指的|[的及和]$',term):return
    if re.search('所称|另有规定|但是|是指|下列|前款|包括以下|以下情形|以下各项|禁止|不得|可以|免责|也称|不适用|具体由|另行|是指|意思是|另有约定|按照本条|另作解释|适用本|药品|化学成分|枪|弹|采集|病菌|病害|致病|细菌|防治技术|防护措施|防范措施|抢救|防治方法|防暴|处置方法|应急处置|检验技术|技术操作|治安防范|动植物检|危害生物|生物安全|生产技术|功能结构|维持生命|功能原理|制作工艺|技术标准|发射装置|爆竹|技术参数|毒性|技术设备|机密|致伤|试验材料|染疫|隐蔽|防卫|工业炸|打击|专用器材|危险源|危害.*设施|检测设施|技术装置',meaning+term):return
    if re.search('^(?:或者|以及|前|除|但是|另有|其中|和|其他含义|由.*确定|[，、])|[，、及和与或]$',meaning):return
    if re.search('，(?:应当|须由|是|其|需要|但|不适用|不应|由|相关|本|包括以下|分为以下|具体|依照|按照|也指|还指|可以)',meaning):return
    return LOCAL_TERM,prefix,term,link,meaning

def local_term_select(text):
    if '所称' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for match in PAIR.finditer(x):
        q=match[0]
        if match.start() and x[match.start()-1] not in '。】〕）':continue
        if x.count(q)!=1:continue
        r=local_term_parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]


# 完整释义和非穷尽的“包括”必须区分。后者仅从已确认的列明范围推向术语适用。
EXPLANATION='条内完整释义与用语一致性'
INCLUSION='列明范围的单向归入'
DEFINITION_KINDS={EXPLANATION,INCLUSION}
KINDS.update(DEFINITION_KINDS)
TERM_HEAD=re.compile(r'(?:(本(?:地方性法规|经济特区法规|条例|办法|规则|规定|细则|实施办法|实施细则|决定|自治条例|章|条|款|法规)(?:中)?所(?:称的?|指的?))?)([^，。；：:;,]{2,58}?)(，?是指|，?系指|，?包括|，?包含|，?指的是|，指|,是指|,指|,包括)(.{3,273})[。；;]')
def description_parse(q):
    from duty_evidence import review_segment
    from conditional_routes import PROCEDURAL_AVOID
    from scoped_acts import balanced
    if not review_segment(q) or PROCEDURAL_AVOID.search(q):return
    m=TERM_HEAD.fullmatch(q)
    if not m:return
    prefix,term,link,meaning=m.groups()
    prefix=prefix or ''
    if not balanced(term) or not balanced(meaning) or term==meaning:return
    if re.search('所称|下列|是指|主要有|所指|专指|不包括|不含|是否|是指|除外|但|前项|另有|不适用|应当|属于|必须|不得|禁止|可以|实施办法|仅指|包含|包括|由.+组成|如有|依法认定|另行规定|规定如下|送交|方可|另有规定|所规定的情形|定义为|要有|共分|尚未|的情况之一|另行确定|作为.*依据|适用本条例|按规定|应予|只适用|享有|即为|应按|必须|除.*之外|本条例第|另行|设立在',term+meaning):return
    if re.search('警察|安保|装备|爆|病原|血液|种苗|病毒|军|安全技术|易燃|危险物|毒品|抢险|化学|种子|样本|监测|监视|专业设备|防护|警报|临床|人体组织|细胞|动植物|病虫|养殖|排放标准|特种设备|药品|技术规程|病害|医疗器械|处方|急救|医疗技术|母婴保健技术|实验|生物|样品|射击|有害|预警|保卫|放射|设备操作|网络攻击|检验方法|电子监控|监控|设置方法|设施构造|安全设施',q):return
    if re.search(r'^(?:该|是|由|经|对|从|为|有|所|应|如|向|以|或|并|但|根据|按照|依照|属于|采用|经过|在本|其中|涉及|除|依法|鼓励|提请|上列|通过|提交|具体是|当事人.*的|同时|监督检查.*的|前述|主要是|[（(0-9])|(?:[或的及与和、无不未而为应能须向按其]$|除.*外$|没有$|不应$|不予$|特别$|一般$|主要$|还$|可$|均$|所谓$|具体$|仅$|重点$|至少$|应当$|还应$|需$|应由$)',term):return
    if re.search(r'^(?:[、，的和及与]|本条|本款|下列|如下|以下|其中|前条|另|另行|每项|除外|同一|是指|不包括)|(?:时|后|前|的|之一|期间|除外|和|以及|、|，|或|之一的|等情形的|包括)$|，(?:其|由|经|未|其他|另|凡|分为|已|对|在此|以上|视为|依法|除|其中|是指|按照|本|属于|以下简称以外|有关部门|有效期|并按|具体|主管部门|需要|下同|与|按|参照|可以|分级|负责|依|任何|县级|市|省|应|须|所需|为其|以及其他.*的规定|分别)|的，|后，|时，|负责.*工作|监督管理部门.*职责|由.*批准|由.*确定|人民政府.*公布|由.*负责|行使.*职权|不予|依照.*办理|必须',meaning):return
    if '包' in link:
        if not re.search('所称|范围|内容|项目|资料|材料|设施|机构|规定|保障|规划|费用|条件|组织|事项|单位|活动|行为|管理|业务|区域|制度|保护|工作|服务|职责|部分|任务|经费|组成|资金|资产|来源|名录|目录|主体|类别|种类|权利|程序|措施|人员|要求|资源|系统|对象|财产|信息|领域|财物|收入|工程|产品|基金|行业|产业|标准|文件|资料|计划|设备|方式|支出|作业|方案|档案|环境|项目|建设|场所|食品|用品',prefix+term):return
        return INCLUSION,prefix,term,link,meaning
    if q[-1]!='。' or re.search('、|或者|以及|分别|下称|^在|另有|情形之一',term):return
    if link in ('，指',',指') and meaning.startswith(('导','定','挥','令','派','示','出','责','明')):return
    return EXPLANATION,prefix,term,link,meaning

def description_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[。；;]',x):
        if not re.search('指|包括|包含',q) or x.count(q)!=1:continue
        info=description_parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

def include_render(tag,term,meaning):
    return f'''-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_{tag} : Rule := ⟨"{term}", "{meaning}"⟩
def included_{tag} (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_{tag}.term = .yes ∧
  r.description check_{tag}.meaning = .yes
theorem rule_{tag} (r : Review) (h : included_{tag} r) :
    assess check_{tag} r = .conflict ↔ r.usage check_{tag}.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_{tag} ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_{tag} ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1'''

GROUP_TERM_KINDS={'范围含有明示项目','分类列举的正向归入','释义的正向归入','机构定位的正向归入'}
KINDS.update(GROUP_TERM_KINDS)
GROUP_TERM_LINK=re.compile('，?是指|，?主要包括|，?包括|，?包含|，?划分为|，?分为|是(?=[^，]*?(?:机关|机构|组织|团体|主管部门|法定代表人|工作部门|责任主体|企业法人|责任人|权力机关|执行机关|自治机关|管理部门|公共机构|自治组织|国家机关|办事机构|执行机构|工作机构)(?:，|[。；;]))')
def group_term_parse(q):
    from policy_measures import GUIDE_GUARD
    from conditional_routes import PROCEDURAL_AVOID,STEP_BLOCK
    from scoped_acts import balanced
    from duty_evidence import review_segment
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or STEP_BLOCK.search(q) or GUIDE_GUARD.search(q):return
    if re.search('或者其他.*的除外|所列除外|前提是|不得|可以|不包括|不包含|另有|另行|除外|但|下列|以下情形|不受|有下列|不是|并非|不得|不属于|不适用|至少|应当|必须|一般包括|一般分为|部分为|具体分为|主要分为|依法分为|可分为|应分为|划分为.*的，|分别为|方可|不应|是否|具体由|未列入|除.*外|不属|应包括|在内的|指的是|之日起|规定的情形|例外|未按|义务|，经批准|尚未|有权|违反|依法给予|，未经|并处',q):return
    m=GROUP_TERM_LINK.search(q)
    if not m:return
    term,link,detail=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(term)<=135 or not balanced(term) or not balanced(detail):return
    if re.search('^(?:[与或为按经从由在如因以对给和未不并将提请无有]|关于|任何|依照|依照|根据|按照|以及|其中|除|但是|在本|同时|为了|凡是|旨在|通过|以及|各级.*负责|接受|依照|凡|提交|指定|其他|鼓励|提倡|，|具体|第[一二三四五六七八九十]+条|[0-9])|(?:[的或及将可须要，、未非无不与和按为因向由应分以到并]|是|包括|至少|还|可以|工作中|以下|应当|受理|应予|关于|例如|不得|内容为|一般|必须|其|也|主要|原则上|以上|同时|分别|决定|仅|并且|依照|有关|必要时|设立|通常|需要|依法|适用|按照|凡|此外|已|以及|负责|予以|既|符合)$|有下列|，|若干|根据|规定的内容|各自|规定.*按照|实施.*时|项目所需|已经|负责.*工作|涉及|不予|保证|事宜|要求|担任|开展|程序中|视为|按照|依照|提请|申请|负责|具有|使用.*时|遵守|履行|实施.*的行为|认定|认为|属于|设立|符合|提供|执行|按.*规定|提交|需要.*的|主管部门.*负责|纳入|涉及|同意|约定',term):return
    if link=='是':
        detail=detail.split('，')[0]
        if not balanced(detail) or re.search('不是|其一|也是|依据.*规定|之一|认为|属于',detail):return
        kind='机构定位的正向归入'
    elif '指' in link:kind='释义的正向归入'
    elif '分为' in link:kind='分类列举的正向归入'
    else:kind='范围含有明示项目'
    if len(detail)<2 or re.search('^(?:[的或、和及且，]|下列|以下|如下|其中|上述|本条|本款|前条|前款|等|之一|其他|指|是指|依前款|亦称)|(?:[，、及和的前后时或与]|期间|工作中|之一|以后|过程|情况下|范围内|程序后|之内|以前|情形|包括|规定的|年龄以上|期限内|之后|除外|下列|以下简称|之前)$|，(?:其|由|有权|负责|并按|不|设区|采取|涉及|按照|依法|其中|主管|负责|对|除|有关部门|在.*内|并由|称为|具体|上述|需要|依照|凡|适用|分别|以及.*由|另|组织|包括|承担|所需|依本|经营者|政府|实行|县级|本条|本市|本省|本条例|市|区|省|指|实施|公布|申请|制定|执行|使用|应|属于|经批准|根据|前款|享受|本级|在此|其他|后者|分为)|的，|制定.*规定|负责.*工作|由.*(?:承担|负责|组织|核定|确定|实施|规定|处理|办理)|，并.*行使|有权|必须|另行规定|备案后|本条例.*执行|承担.*责任|禁止|计算方法|应予|时，|后，|前，|为准|处以|给予|罚款|行使.*职权|负有|有义务|不予|处罚|认定为|予以|向.*报送|承担.*职责|本办法.*办理',detail):return
    if ('分为' in link or '包' in link) and '，' in detail:return
    if '分为' in link and not re.search('、|和|与|或|及',detail):return
    return kind,term,link,detail

def group_term_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if not GROUP_TERM_LINK.search(q) or x.count(q)!=1:continue
        z=group_term_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

GLOSS_TERM='地方文件明列术语与完整释义'
GLOSS_KINDS={GLOSS_TERM}
KINDS.update(GLOSS_KINDS)
GLOSS=re.compile(r'(本(?:条例|规定|实施办法|决定|办法|规则|实施细则|细则|规程|章|条)(?:中)?所称(?:的)?|（[一二三四五六七八九十百]+）)([^：，；。]{1,55}?)(，是指|是指|，指|,是指|,指)([^：。；;]{3,320})[。；;]')
def gloss_parse(q):
    from consequence_checks import SKIP,EXTRA,FILTER
    from scoped_acts import balanced
    if any(r.search(q) for r in (SKIP,EXTRA,FILTER)) or re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|武器|枪|炮|生物|消毒|化学|剧毒|病原|致病|血液|药品|医疗技术|军用|侦测|武装|恐怖|防空|技防|安防|安全防范|实验|生化|病虫|遗传|育种|培育|疫病|传播|品种|种质|危险物|操作|检测技术|DNA|转基因|种源|成分|试剂|急救技术|生殖|组织培养|繁殖|投放|毒品|网络安全|爆|安检|技术方法|有害物|袭击|排爆|麻醉|军工|防护措施|本条第|，但|除外|下列|有下列|作出解释|依照前|其他规定|另有规定|必须|不得|可以不|不包括|不含|不属于|应当|是指.*是指|不适用|，其中|但不|本条所称.*本条所称|除.*外',q):return
    m=GLOSS.fullmatch(q)
    if not m:return
    pre,term,link,meaning=m.groups()
    if link in ('，指',',指') and meaning.startswith(('导','定','挥','示','出','标','派','令','认','引','向','控')):return
    if re.search('安死术|涉密|技术防范|接种|射线|安防|情报|武警|攻击|核事故|保卫|生物|艾滋|生化|防盗|疫苗|检测原理|遗传|安乐死|处置方法',q):return
    if not balanced(term) or not balanced(meaning) or re.search('所称|对.*的规定|含义|以下简称|[^、]及|、|关于|^的|法律规定|规定的|规定是|^：|^，|[与和或及，]$',term):return
    if re.search('^(?:是指|和|、|在本条例中规定|按照本条例规定的|下列)|[，、：及和与或]$|[：:]|本条例另|有以下',meaning):return
    return GLOSS_TERM,pre,term,link,meaning
def gloss_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;：]+[。；;]',x):
        if '指' not in q or x.count(q)!=1:continue
        if q.startswith('（') and not re.search('用语|词语|术语|含义|释义|名词|解释|下列.*指|所称',x[:x.index(q)]):continue
        z=gloss_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

TERM_LIST='本地术语明示范围的正向核对'
TERM_LIST_KINDS={TERM_LIST}
KINDS.update(TERM_LIST_KINDS)
TERM_LIST_RX=re.compile(r'(本(?:条例|办法|规定|规则|实施办法|细则|章|条)所称(?:的)?)([^，,:：。；;]{1,49}?)(，?(?:是指|系指|均指|主要包括|包括|包含|是|指))(?:([^。；;]{3,355}))[。；;]')
def term_list_parse(q):
    from local_referrals import basis_safe
    m=TERM_LIST_RX.fullmatch(q)
    if not m or not all(basis_safe(s) for s in [q,m[2],m[4]]):return
    if re.search('（一）|五日|十日|畜禽|种苗|繁殖|下列|主要是|，但|但不|除外|除.*外|不包括|不包含|未列|不属|不含|除去|限于|以下简称|所谓|不适用|另有|由.+确定|按照|根据|以下术语|下述|另行|其他情形|应当|可以|不得|必须|禁止|还应|烟花|毒|爆|武|军|防空|防治|疾病|血|植物|药|生物|化学|执法设备|实验|射击|管制|化验|实验室|危险|种子|种质|放射|检疫|安防|治安|网络安全|监控|传染|公安|警|疫病|菌|遗传|育种|饲养|育苗|制品|病害|传播途径|物种|捕杀|有害|害虫|动物|剂量|兽医|医学|检验|侵入|配方|操作|血液|动员|武器|安检|燃气|燃放|枪|秘密|侦查|技术防范|监测|人防',q):return
    pre,term,op,scope=m.groups()
    if re.search('^(?:的|以下|其他|各种|上述|有关)|是|所指|主要|指的|又称|是指|包括|是指|各项|具体|另|分为|所称|管理的|[与和及或的]$',term):return
    if re.search('^(?:的|向|为指|以下|指|具体|有下列)|是指|另指|特指|所称|另定|；|主要是|不应|禁止|^由.*规定|另有|除.*外',scope):return
    return TERM_LIST,pre,term,op,scope
def term_list_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall('[^。；;]+[。；;]',x):
        if not q.startswith('本') or not q.endswith('。') or x.count(q)!=1:continue
        z=term_list_parse(q)
        if z:return [z[0],q,list(map(len,z[1:]))]

INTRO='''import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

'''

def render_clause(tag,kind,quote):
    if kind in TERM_LIST_KINDS:
        typ,pre,term,op,scope=term_list_parse(quote)
        assert typ==kind and pre+term+op+scope+quote[-1]==quote
        return include_render(tag,term,scope)
    if kind in GROUP_TERM_KINDS:
        typ,term,link,meaning=group_term_parse(quote)
        assert typ==kind and quote.startswith(term+link+meaning)
        if link=='是':term,meaning=meaning,term
        return include_render(tag,term,meaning)
    if kind in DEFINITION_KINDS:
        typ,prefix,term,link,meaning=description_parse(quote)
        assert typ==kind and prefix+term+link+meaning+quote[-1]==quote
        if kind==INCLUSION:return include_render(tag,term,meaning)
    typ,prefix,term,link,meaning=gloss_parse(quote) if kind in GLOSS_KINDS else description_parse(quote) if kind in DEFINITION_KINDS else local_term_parse(quote) if kind in LOCAL_TERM_KINDS else parse(quote)
    assert kind==typ and prefix+term+link+meaning+quote[-1]==quote
    return f'''def check_{tag} : Rule :=
  ⟨"{term}", "{meaning}"⟩
theorem rule_{tag} (e : Review) :
    assess check_{tag} e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_{tag}.term = .yes ∧
      ((e.description check_{tag}.meaning = .yes ∧ e.usage check_{tag}.term = .no) ∨
       (e.description check_{tag}.meaning = .no ∧ e.usage check_{tag}.term = .yes)) :=
  conflict_iff check_{tag} e
example : tests check_{tag} =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl'''

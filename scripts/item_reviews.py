"""同一份列举中按项核对。区分职责、要求、事由、禁止、权利、可选方式及政策支持。"""
import re
from alternatives import SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP
from disciplinary_roles import UNSAFE
from index import cn

LABELS={'legislation':'按项核对地方立法事项','agenda':'按项核对审议与决定事项','task':'按项核对列明工作','duty':'按项核对办理要求','role':'按项核对明列职责','trigger':'按项核对择一事由','ban':'按项核对明列禁止','right':'按项核对权利行使','option':'按项核对可选方式','support':'按项核对政策支持','include':'按项核对列明范围','standard':'按项核对办理规定'}
KINDS=set(LABELS.values())
MARK=re.compile(r'（([一二三四五六七八九十百]+)）|\(([一二三四五六七八九十百]+)\)')
LABEL=re.compile(r'下列|以下')
BAD=re.compile(r'生物|灭火|警用|警察|武装|军事|警卫|军人|保密|涉密|安防|治安|防爆|攻击|技术防范|反恐|防空|爆|菌|基因|毒|样品|疫|鉴定技术|反间谍|药|危险|操作规程|病原|检测设备|动物|感染|医疗|消防|检验|检疫|医学|病毒|遗传|辐射|防卫|手术|血液|诊断|创伤|救护|安检|监控|情报|公安|火器|枪支|弹药|军队|刑事|武器|安全防范|强制措施|安全设施|逃生|警示标志|监测|刑罚|侦查|警报|管制|驱逐|治病|隔离|防治技术|灾害|传染|防护|爆破|化学品|检查站|警戒|安全检查|涉案物品|原料配比|反窃密|应急|击发|武力|射击|爆炸|防盗|生化|养殖技术|技术侦察|军事|炮弹|犯罪|查封|羁押|拘留|罚金|处罚|收缴|没收|罚款|处以|赔偿|非法所得|追究|吊销|行政处分|损害后果|捕杀|炮制|查缉|侦察|自杀|伤害|狩猎|发射|作战|打击|窃取|武警|强制性措施|攻击|信息安全|抢险|交通事故|实验室|药品|生产安全|防范措施|安全生产|地质灾害|火灾|受伤|刀具|器械|案件侦办|违禁品|[{}\\#*<>\[\]]')
EXCEPT=re.compile('不具有|免于|不适用|不得依照|除外|免予|除非|不列入|不符合|不纳入|不包含|不包括|不属|不予|无下列|没有下列|没有以下|不得不|以外的|不具备|不再|不受|未按下列|没有以下|免除|下列情形除外|但书|但有|前款|前项|在下列.*除|另有|不应当|或者下列|仅有|下列.*规定的除外|二者|不得规定|禁止的下列|未在|违反下列|违反以下|违反本|所称|解释|批评教育|赔偿|情节|责令|严禁下列.*之一|未履行|不同意')
def role(head):
    if EXCEPT.search(head) or head.startswith(('除','但','或','有权机关','违反','未','凡未','对违反','无','不','非法','严禁的')):return
    if '之一' in head:
        if re.search('禁止|不得|严禁|不应|缺少|未有|不能|没有|选择|任选|选取|满足下列条件之一的除外|均须|不得出现|可以采取|采取下列措施|未发生|应当具备|至少|不得实施|任意一项',head):return
        if re.search('(?:有|具有|出现|存在|属于|发生|符合|发现|遇有)(?:下列|以下)(?:情况|情形|事由|行为|事实|条件|事项|情节|问题)之一(?:的|时|，|：|:)',head):return 'trigger'
        return
    if re.search('禁止|不得|严禁',head):
        if re.search('可以|应当|支持|有权|可以不|必须|倡导|鼓励|违法|责令|应予|必须采取',head):return
        if re.search('(?:不得|禁止|严禁)[^，：。；]{0,18}(下列|以下)[^：；。]{1,40}',head):return 'ban'
        return
    if not LABEL.search(head):return
    if not re.search('不得|禁止|严禁|违反|不应当|以外|除外|另有|不得不|对下列事项不|不可以|不属于|不包括|但|不予|非下列|以下除',head):
        if re.search('(?:下列|以下)事项.{0,28}制定地方性法规[：:]$',head):
            return 'legislation'
        if re.search('(?:表决|决定|审议|讨论|研究|批准|审查|监督|检查|听取|听取和审议|审议和批准|审议批准|审查和批准|审查批准|审议决定|讨论决定|审议通过|讨论通过|审查通过)(?:下列|以下).{0,18}(?:报告|工作|内容|事项|意见|问题|议案|决议|情况|草案|文件|建议)[：:]$',head):
            return 'agenda'
        if re.search('(?:遵守|遵循|执行|依据|按照|依照)(?:下列|以下)(?:规定|要求|规则|情形|顺序|原则|办法|程序|方式|文明行为规范|行为规范|规范|标准|权限|方法)[：:]$',head):
            if not re.search('可以|有权|应当|须|应遵|支持|鼓励|倡导',head):return 'standard'
        if re.search('(?:进行|做好|完成|开展)(?:下列|以下)(?:各项|有关|准备)?工作[：:]$',head) and not re.search('可以|有权|鼓励|倡导|支持',head):return 'task'
    if re.search('(?:享有|有权|依法享有|依法行使)(?:以下|下列).{0,15}权利|(?:以下|下列)权利[：:]',head):return 'right'
    if re.search('(?:履行|行使|承担|负责|行使本级|主要有)(?:下列|以下)(?:主要|工作|管理)?(?:职责|职能|职权)|(?:主要职责|职责|职权|职能)(?:是|为|包括)(?:下列|以下)',head):return 'role'
    if re.search('应当|必须|应遵守|应当遵循|应具备|须遵守|应提交|应符合|应履行|应按照|应提供|应当做到|应当按照|应包括|应执行|须具备|须符合|须提交|须提供|须按照',head):
        if re.search('可以|享有|鼓励|支持|倡导|不要求|有权|不得|依法取得|应当由下列|以下部门|下列机关|下列机构|下列情形，|下列情形的|应当对下列.*作出|下列人员|下列单位|下列组织',head):return
        return 'duty'
    if re.search('可以',head):
        if re.search('可以[^，。:：]{0,36}(下列|以下)[^；。：]{0,45}',head) and not re.search('可以不|可以由下列|下列.*不得|可以决定是否|不可以|可以向下列|不得|违反|任意|免予|需要',head):return 'option'
        return
    if re.search('鼓励|支持|倡导|提倡|引导',head) and not re.search('不鼓励|不支持|禁止|必须|依法处理|违法',head):return 'support'
    if re.search('(?:按|按照|依照|依|根据)(?:下列|以下)(?:标准|方式|规定|原则|程序|要求|办法|情形|顺序|方法|规则|权限|条件)',head):return 'standard'
    if re.search('包括(?:下列|以下)|(?:范围|事项|内容|项目|对象|区域|人员|行业|单位|活动)(?:为|是|指)(?:以下|下列)',head):return 'include'

def parse(q):
    if '"' in q or not q.endswith('。') or STOP.search(q) or BAD.search(q) or UNSAFE.search(q):return
    if q.count('：')+q.count(':')!=1:return
    marks=list(MARK.finditer(q))
    if not 2<=len(marks)<=18:return
    head=q[:marks[0].start()]
    if len(head)<5 or len(head)>179 or not head.endswith(('：',':')) or re.search('[。；;]',head):return
    if not LABEL.search(head):return
    code=role(head)
    if not code or head.count('下列')+head.count('以下')!=1:return
    items=[]
    punctuation=[]
    for i,m in enumerate(marks):
        if (m[1] or m[2])!=cn(i+1):return
        seg=q[m.end():(marks[i+1].start() if i+1<len(marks) else len(q))]
        if not 3<=len(seg)<=185 or seg[-1] not in '。;；' or re.search(r'[。；;：:]',seg[:-1]):return
        name=seg[:-1]
        if any(name.count(a)!=name.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
        if re.search('^(?:除外|但|至|或|和|依据前|前项|其他的除外)|除外|本款|免予|另有|不存在下列|前款|下列|应予|没有以下|不适用|除非|免除|不得依照|[、，]$',name):return
        if name in items:return
        items.append(name)
        punctuation.append(seg[-1])
    return LABELS[code],code,head,items,''.join(punctuation)
def select(text):
    if '下列' not in text and '以下' not in text:return
    if '（二）' not in text and '(二)' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    ms=list(MARK.finditer(x))
    if not ms or (ms[0][1] or ms[0][2])!='一':return
    start=x.rfind('。',0,ms[0].start())+1
    end=x.find('。',ms[-1].end())
    if end==-1:return
    q=x[start:end+1]
    r=parse(q)
    if not r or x.count(q)!=1:return
    typ,code,head,items,punct=r
    return [typ,q,[len(head),len(items),*map(len,items)]]

POS={'legislation':'legislativeMatter','agenda':'agendaMatter','task':'taskMatch','duty':'dutyMatch','role':'roleMatch','trigger':'reasonMatch','ban':'banMatch',
     'right':'rightMatch','option':'optionMatch','support':'supportMatch','include':'included','standard':'standardMatch'}


FIRST_LABEL={k:'首项'+v.replace('按项','') for k,v in LABELS.items()}
FIRST_KINDS=set(FIRST_LABEL.values())
KINDS.update(FIRST_KINDS)
def first_item_parse(q):
    from duty_evidence import REVIEW_ONLY
    from scoped_acts import balanced
    from consequence_checks import SKIP,FILTER,EXTRA
    m=re.fullmatch(r'([^。：:]{5,248}[：:])(?:（一）|\(一\))([^。；;:：]{2,300})[；;。]',q)
    if not m:return
    head,item=m.groups()
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA)):return
    if not all(balanced(x) for x in (head,item)):return
    if REVIEW_ONLY.search(re.sub(r'[；;]','，',head[:-1])) or REVIEW_ONLY.search(item):return
    if re.search('属于.*下列.*除外|不属于|未按下列|不得不|下列.*除外|前款|前条|前项|本条第|上款|但书|本款|前两款|以下情形除外|上述|下述各项|医疗救治|有毒物质|驾驶.*危险|检验技术|破坏.*设施|防御设施|预警|紧急处置|危害.*飞行安全|威胁|危害.*安全|毒物|毒气|易燃易爆|动物防|动物诊疗|医学检验|易爆物品|弹|特种器械|消防器材|防控措施|有毒有害物质|农药|繁育|猎杀|喷洒|捕获|采集|施药|监测设备|检验检测|处方|尸体|备战|破坏|警务|情报|防火设备|设备操作|装备器材|投放危险|操作流程|强制措施|生物防|高危|潜入|射程|试验操作|防暴|防疫技术|防治措施|检验规程|执勤|培养|药物剂量|治疗方法|捕捉|外来物种|通信设施|试验动物|威慑|隐蔽|隐匿|传输设备|猎物|保安|预防控制|抢救|生物医学|警示装置|试验场',q):return
    if re.search(r'^(?:另有|但|其他|前述|或|及|其中|和|以上|以及|其余|其他情形)|[，、和与或及]$|下列|如下|[（(][一二三四五六七八九十0-9]+[)）]',item):return
    if head.startswith(('前述','另有','其中','除','但','并且','或者','上述','其他情形','以下称','以上','未按下列')):return
    mode=role(head)
    if not mode or re.search(r'另有|除外|适用下列|其他规定|情节严重|或者有下列|不具有|不适用|有下列.*之一|按照下列.*处理|下列.*予以|违反本|不符合下列|在下列.*时|下列.*分工|之一的|较大损失|有下列.*情形|下列.*列入|下列单位|下列部门|下列人员|下列情形|下列事项.*应当|下列行为.*应当|下列.*必须|下列.*不得',head):
        if not re.search(r'下列|如下|以下|职责|权利|项目|分为|规定|情形|含义|行为|用语|措施|范围|包括|分别|分类|工作|事项|条件|类型|职能|内容|方式|程序|任务|标准|原则',head):return
        mode='include'
    if mode in ('duty','task') and re.search('不得|禁止|可以|不应当|拒绝|不履行|不按照|违反|尚未|应当.*的$|未能|未按',item):mode='include'
    if mode=='ban' and re.search('应当|不得|禁止|不应|可以|不予|必须',item):mode='include'
    return FIRST_LABEL[mode],mode,head[:-1],[item],''

def first_item_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in re.finditer(r'[：:](?:（一）|\(一\))[^。；;:：]+[；;。](?=(?:（二）|\(二\)))',x):
        q=x[x.rfind('。',0,m.start())+1:m.end()].lstrip('\\\ue004')
        if x.count(q)!=1:continue
        r=first_item_parse(q)
        if r:return [r[0],q,[len(r[2]),1,len(r[3][0])]]


def first_item_render(tag,code,head,item):
    mode='includeItem' if code=='include' else code
    ok=POS[code]
    return f'''-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_{tag} : Rule :=
  ⟨"{head}", .{mode}, ["{item}"]⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} 1 e = positive check_{tag}.mode ↔
    e.scope check_{tag}.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_{tag} 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_{tag} 1 e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [.badIndex, .badIndex, .{ok}, .{ok}, .{ok}, .{ok}, .{ok}, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_{tag} 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl'''


# 复核原列第一项所在的具体类别，不由单项推断整张清单或法律后果。
PART_LABEL={m:'列举首项与共同条件之'+v for m,v in LABELS.items()}
PART_KINDS=set(PART_LABEL.values())
KINDS.update(PART_KINDS)
def part_parse(q):
    from duty_evidence import REVIEW_ONLY
    from scoped_acts import balanced
    from conditional_routes import PROCEDURAL_AVOID
    marks=list(MARK.finditer(q))
    if len(marks)!=1 or (marks[0][1] or marks[0][2])!='一':return
    m=marks[0]
    head=q[:m.start()].rstrip('\\\ue004')
    body=q[m.end():].rstrip('\\\ue004')
    if not 4<=len(head)<=215 or not 3<=len(body)<=205:return
    if head[-1] not in '：:。' or body[-1] not in '。;；':return
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA,PROCEDURAL_AVOID)):return
    if any(REVIEW_ONLY.search(y[:-1]) or not balanced(y) for y in [head,body]):return
    if not re.search('下列|如下|以下|包括|条件|范围|措施|内容|划分|原则|情形|职责|职权|义务|权利|分工|主要是|工作|项目|分别|对象|事项|要求|规定|标准|办法|行为|办法|制度|监督|程序|活动|方式|种类|作出|含义|区域|责任|情节|属于|指|分为',head):return
    if re.search('弹|枪|暴力|强制措施|伤害|安全技术|剧毒|破坏|警察|治安防范|检查技术|设施配置|防护|防御|部署|抢救|安保|军|危险物品|火灾|灭火|侦察|反恐|暴恐|易爆|威胁|治安保卫|危险化学|现场处置|设施安装|警报|实战|安全保卫|发射|设置.*装置|药用|生物制|药品|疾病诊断|施药|禁毒|毒品|种苗|繁殖|胚胎|生物防|病虫|兽药|取样|防治操作|养殖技术|动物疫|安全防范|设备操作|设备使用|警务|病原|消毒|病毒|防疫|处置规程|技术规程|安检|射击|安防|烟花|消防器材|监测技术|合成|抢险|动物病|医疗技术|转基因|疾病防|医疗救护|捕杀|实验|培养|医疗机构.*诊疗|救治|采血|样本|手术|甄别手段|疫情|生物安全|制备|保密|易燃',q):return
    if re.search('下列|以下情形|如下|其中之一|另有规定|前一项|前项|^（|[，、和及与或]$',body[:-1]):return
    if head.endswith('。') and '下列' not in head and '以下' not in head:return
    code=role(head)
    if code not in ('ban','trigger','agenda','legislation','role','duty','support','right','task','option','standard','include'):code='include'
    if re.search('之一|违反|责令|赔偿|未履行|罚款|处罚|未依|未按|在下列|下列.*(?:范围内|的除外|情形的|可以|由|应当|不得|禁止)|不具有|除外|没有|不适用|不符合|免于|例外|下列.*人员|之一|以下.*条件的',head):code='include'
    if code=='duty' and re.search('有权|可以|不[得应]|应当.*(?:处以|鼓励|支持)|选择|行为之一',head+body):code='include'
    return PART_LABEL[code],code,head,body

def part_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    marks=list(MARK.finditer(x))
    for i,m in enumerate(marks[:-1]):
        if (m[1] or m[2])!='一' or (marks[i+1][1] or marks[i+1][2])!='二':continue
        prefix=x[:m.start()].rstrip('\\\ue004')
        if not prefix:continue
        start=prefix[:-1].rfind('。')+1
        q=x[start:marks[i+1].start()].strip('\\\ue004')
        if x.count(q)!=1:continue
        r=part_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

SPECIFIC_LABEL={code:'原列首项的适用要件与'+title for code,title in LABELS.items()}
SPECIFIC_KINDS=set(SPECIFIC_LABEL.values())
KINDS.update(SPECIFIC_KINDS)
def specific_parse(q):
    from scoped_acts import claim_safe,balanced
    from consequence_checks import SKIP,FILTER,EXTRA
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA)):return
    m=re.fullmatch(r'([^。：:；;]{3,194})[：:](?:（一）|\(一\))([^。；;：:]{2,258})[。；;]',q)
    if not m:return
    prefix,body=m.groups()
    if not balanced(prefix) or not balanced(body):return
    if not all(claim_safe(s+'。') if len(s)>=7 else claim_safe(s+'共同限定。') for s in (prefix,body)):return
    if re.search(r'^(?:[及和或与，、]|但|以上|下同|前款所指|或者|以及)|[、或和及与]$|(?:另有|之一的除外|本项除外|上款除外|原则上|不适用|除.*外|不能|对下列.*不予|不包括|不包含|有下列.*可以不|不再|不必|免于|免予|下列.*禁止.*除外|前款.*除外|依法给予|不应当|无需|涉及下列|方可|无下列|否定|不承担|有以下.*免|之一的.*除外)',prefix):return
    if re.search('^([，、及和或]|以下|下列|其中|其余|以上|以及|或者|前款|前项|前者|本项|其他|另有)|[，、或和与及]$|另有规定|除外|不适用|有下列|（二）|下列|处罚决定|构成犯罪|不得不|另行规定|法律责任的',body):return
    if '之一' in prefix or re.search('情形|条件|有下列|违反|处罚|未按|有以下|具有|具备|不符合|未履行|未取得|赔偿|罚款|义务人|责令|资质|未办理|给予|严重|以下.*的，|未依|未在|追究|有权|支持|鼓励|可以|术语|用语|含义|是指|分别|分类|对象|范围|权利',prefix):code='include'
    elif re.search('禁止(?:从事|实施|有|进行)?(?:下列|以下)|不得(?:从事|有|实施|进行|采取)?(?:下列|以下)',prefix) and not re.search('可以|应当|必须|不得|禁止',body):code='ban'
    elif re.search('下列职责|以下职责|下列职权|下列工作|履行.*职责|负责.*工作',prefix):code='role'
    elif re.search('应当|必须|应遵守|应提交|应提供|应符合|应载明|应具备|应履行|应加盖|应采取|应写明|应做到',prefix) and not re.search('可以|有权|以下人员|下列人员|应当.*给予|应当.*作为|应当.*符合.*条件|不得|鼓励|支持|禁止|其中一项|任选|自主选择|有条件|参照|对下列|下列.*应当|以下.*应当|应当.*之一|下列.*情形|以下.*情形|出现|视为|不予|下列.*的，|未按照|未取得',prefix+body):code='duty'
    else:code='include'
    return SPECIFIC_LABEL[code],code,prefix,body
def specific_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    marks=list(MARK.finditer(x))
    for i,m in enumerate(marks[:-1]):
        if (m[1] or m[2])!='一' or (marks[i+1][1] or marks[i+1][2])!='二':continue
        start=x.rfind('。',0,m.start())+1
        q=x[start:marks[i+1].start()].strip('\\\ue004')
        if x.count(q)!=1:continue
        z=specific_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

INTRO='''import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    if kind in SPECIFIC_KINDS:
        label,code,head,item=specific_parse(quote)
        assert label==kind
        return first_item_render(tag,code,head,item)
    if kind in PART_KINDS:
        label,code,head,item=part_parse(quote)
        assert label==kind
        return first_item_render(tag,code,head,item)
    label,code,head,items,_=first_item_parse(quote) if kind in FIRST_KINDS else parse(quote)
    if kind in FIRST_KINDS:
        assert label==kind and len(items)==1
        return first_item_render(tag,code,head,items[0])
    assert label==kind and '"' not in quote
    mode='includeItem' if code=='include' else code
    names=', '.join(f'"{s}"' for s in items)
    ok=POS[code]
    # 长分项的首尾文字等值测试会逐字归约，仅为该例提高递归深度。
    option='set_option maxRecDepth 2048 in\n' if len(items[0])>=140 else ""
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", .{mode}, [{names}]⟩
theorem rule_{tag} (i : Nat) (e : Evidence) :
    review check_{tag} i e = positive check_{tag}.mode ↔
    e.scope check_{tag}.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_{tag} i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_{tag} i e
{option}example : tests check_{tag} =
    [.badIndex, .badIndex, .{ok}, .{ok}, .notMatched, .notMatched, .{ok}, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl'''

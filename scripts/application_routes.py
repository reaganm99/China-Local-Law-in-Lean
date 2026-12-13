"""根据地方条款区分直接适用、排除适用、参照、可选择参照及其范围。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP
from occasion_rules import RISK
UNSAFE=re.compile(BAD.pattern.replace('|不适用|','|'))
DOC=r'(本(?:条例|规定|办法|实施办法|细则|实施细则|规则|决定|实施意见))'
FRONT=re.compile(DOC+r'(不适用于|适用于)([^；：。]{4,132})[。；]')
BACK=re.compile(r'([^。；：]{3,129}?)(，?)(可以|可|应当|均|一律|也|亦|应)?(不适用|适用|参照)'+DOC+r'(的有关规定|有关规定|的相关规定|相关规定|的规定|规定)?(执行|办理|实施|施行|进行管理|进行保护|进行|管理)?[。；]')
LABELS={'direct':'直接适用与事项核对','exclude':'排除适用与事项核对','byReference':'参照执行与事项核对','optional':'可选参照与事项核对'}
KINDS=set(LABELS.values())
BAD_SUBJECT=re.compile('适用于|不适用|参照|适用|按照|应当|应由|禁止|可以|除外|除非|不予|免予|必须|不得|另有|依照|仍然|另行|前款|前条|下列|上述|是指|所称|但|不包括|不含|不在|作出规定|本条例|本办法|本规定|有关规定|属下|或者说|除.{1,50}外|以及其他规定|[：;:！？]|批准的除外|例外|依其|视为|可根据|可结合|经批准|经同意|本条第|第[一二三四五六七八九十百0-9]+[条项款]|与之相衔接|不一致|暂不|无需|原则上|一般不|也可|另按|按规定|作为|尚未|部分适用|建议|不受|违反|根据实际情况|结合.{0,8}实际')
PLACE=re.compile(r'^(在|凡在)?((?:本省|本自治区|本自治州|本市|本县|本区|本州|全市|全省|全区|全州|自治区|自治州)(?:行政区域内|行政区域范围内|辖区内|区域内|中心城区内|市区范围内|市区内|城区范围内|城区内|中心城区范围内|城市规划区内|城市建成区内|行政区域内的城镇范围内))')
def parse(q):
    f=FRONT.fullmatch(q)
    b=BACK.fullmatch(q)
    if not (f or b) or STOP.search(q) or RISK.search(q):return
    if f:
        doc,rel,subject=f.groups()
        modal=sep=extent=act=''
        code='exclude' if rel=='不适用于' else 'direct'
    else:
        subject,sep,modal,rel,doc,extent,act=b.groups('')
        if rel=='参照':
            if not act or modal in ('一律','均','也','亦') or act=='进行':return
            code='optional' if modal in ('可','可以') else 'byReference'
        else:
            if act or modal in ('可','可以','应','应当') or (rel=='不适用' and modal in ('均','一律')):return
            code='exclude' if rel=='不适用' else 'direct'
    if re.search('，由|负责|，不|不可|不予|不再|，可|不直接|，应|，但|，经|自行选择|需经|，也|酌情|凡有|除去|经批准|准用|选择|不宜|应予|报经|提请|另定|暂停|暂缓|可否|依据|由其|没有|规定的除外|时可|提出申请|经审核|，则|事项除外|选择性|无需|与本|在此期间',subject):return
    if BAD_SUBJECT.search(subject) or subject.count('，')>2:return
    if re.search('^(?:，|、|或|和|其中|以及|除|但|并|其他法律|对照|由|当|同时|经|法律|法规|根据|按照|依照|这|其余|（[一二三四五六七八九十]+）)|[和、，或及应不得可也仍另由以就均才按暂向确需将须再并但照宜为]$|(?:或者|不再|不予|分别|例外|仍然|直接|一律|方可|除非|暂时|原则上|同样|比照|情形之一|尚可|除去|对照|也可|确需|选择|未作规定|规定的范围|可以按|不宜|不再|应予|不应|还应|有权|其他规定|不应当|另行|法律法规|执行|规定|有规定|从其规定|监督检查的)$',subject):return
    if subject.endswith('的') and not (sep or code in ('byReference','optional')):return
    if re.search('暂不|不再|不应|不予|不宜|不必|不直接|不需|不能|不可|是否|暂时|时可|选择|应予|依其|未制定|未规定|没有规定|依.*规定|根据.*规定|使用本|遇有|无法|建议|具体办法|不符合|本法|一并|仅限于|视情况|也可以|原则上|按照|规范性文件|按有关|认为|适当|必要时|依法处理|依法设立的除外',subject):return
    if any(subject.count(a)!=subject.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”'),('〈','〉')]):return
    if '《' in q or re.search('制定|免除|另行|另有|适用其他|情形下|可以不|追究|参照本条规定',q):return
    loc=PLACE.match(subject)
    area=loc[0] if loc else ''
    matter=subject[len(area):]
    if len(matter)<3 or (area and (matter.startswith(('和','及','与','以及','，及','、','或者','外','不','而','但','或','除','，除')) or '区域外' in matter)):return
    if not re.search('[\\u4e00-\\u9fff]',matter):return
    if not area and code=='direct' and len(subject)<5:return
    return LABELS[code],code,area,matter,sep,modal,rel,doc,extent,act

def select(text):
    if not ('适用' in text or '参照本' in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,UNSAFE)):return
    found=[]
    for q in re.findall('[^。；]+[。；]',x):
        info=parse(q)
        if info and x.count(q)==1:
            found.append((info[1]=='direct',[info[0],q,list(map(len,info[2:]))]))
    if found:return min(found,key=lambda x:x[0])[1]

# 整句的直接适用、排除及参照分支。其余各款的例外和限制由外部核实。
ROUTE_LABEL={k:'独立分句的'+v for k,v in LABELS.items()}
ROUTE_KINDS=set(ROUTE_LABEL.values())
KINDS.update(ROUTE_KINDS)
def route_parse(q):
    from scoped_acts import balanced
    if not balanced(q) or any(p.search(q) for p in (SKIP,EXTRA,FILTER)):return
    if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff“”]|\.mark|PAGE|http|�|[：:；;。]|应急处置|技术防范|警戒|安全检查|防空|实验|检疫|核酸|采集|标本|检测技术|生产工艺|养殖技术|技术操作|安防|军|武装|射击|枪|弹药|武器|爆炸|爆破|病原|基因|生物制品|传染|疫苗|感染|防控技术|有害生物|有害微生物|危险物质|血液|化验|诊疗|毒品|动物防疫|疫情|预警|监控|安检|设施防护|袭击|侦查|警用|警卫|暴力|军事|网络安全|除外|另有|所有权人除|参照适用|具体.*另行',q[:-1]):return
    f,b=FRONT.fullmatch(q),BACK.fullmatch(q)
    if f:
        doc,rel,subject=f.groups()
        modal=sep=extent=act=''
        code='exclude' if rel=='不适用于' else 'direct'
    elif b:
        subject,sep,modal,rel,doc,extent,act=b.groups('')
        if rel=='参照':
            if not act or act=='进行':return
            code='optional' if modal in ('可','可以') else 'byReference'
        else:
            if act or modal in ('可','可以','应','应当'):return
            code='exclude' if rel=='不适用' else 'direct'
    else:return
    if len(subject)<4 or BAD_SUBJECT.search(subject) or re.search(r'先行|只有|暂缓|按照|，由|，不|，应|，则|是否|可否|，但|依照|认为|上款|有关规定|下述|^(?:除|但|其中|其他依照|如|若|关于|经|由|并|本条|本款|法律|法规|以上|上述|其余)|(?:[、，和或与不未非及]|暂不|可以|符合|同时|尚未|只能|另行|仍然|暂时|仅|无需|也可|原则上|优先|直接|不再|不得|建议|批复|允许|另|推荐|一并|不能|选择|免于|不予|准予|必须|依照|按照|应予)$',subject):return
    loc=PLACE.match(subject)
    area=loc[0] if loc else ''
    matter=subject[len(area):]
    if len(matter)<4 or not balanced(matter) or not balanced(area):return
    if matter.startswith(('和','及','与','以及','，及','、','或者','外','不','而','但','或','除','，除','内外','范围外')):return
    if area and re.search('区域外|区域以外|辖区外|境外|以外的|或者在|，在|以及在|和在|及在',matter):return
    return ROUTE_LABEL[code],code,area,matter,sep,modal,rel,doc,extent,act

def route_select(text):
    if '适用' not in text and '参照' not in text:return
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^；;。]+[。；]',body):
        if body.count(q)!=1:continue
        r=route_parse(q)
        if r:return [r[0],q,list(map(len,r[2:]))]

SCOPE_LINK={k:'文内指定范围与'+name for k,name in zip(['direct','exclude','byReference','optional'],['直接适用','排除适用','参照适用','可选参照适用'])}
SCOPE_KINDS=set(SCOPE_LINK.values())
KINDS.update(SCOPE_KINDS)
def scope_parse(q):
    from policy_measures import GUIDE_GUARD
    from conditional_routes import PROCEDURAL_AVOID,STEP_BLOCK
    from scoped_acts import balanced
    from duty_evidence import review_segment
    if not review_segment(q) or PROCEDURAL_AVOID.search(q) or STEP_BLOCK.search(q) or GUIDE_GUARD.search(q):return
    if re.search('除外|但|另有|是否|可否|未按|本条所称|所指|除.*外|优先|不再|不受|不符合|应按|不予|下列|暂不|不得|不应|可以不|选择适用|参照执行.*除外|应当按照|依照.*规定办理|原则上|另行|尚未|尚不|不宜|暂时|暂缓|也可以|可以选择|不参照|限制适用|不依|不应当|并不|，若|，如|，否则|所称|不包括|不参|禁止|适用性|适用范围|适用时|适用的|适用条件|发生冲突|按照|依据|根据|同时适用|更有利|不直接|从其|从新|应否',q):return
    m=re.fullmatch(r'(.{3,224}?)(，?)(可以参照适用|可参照适用|参照适用|不适用|适用)(本条例|本规定|本办法|本决定|本细则|《[^《》]{3,73}》|本条例第[一二三四五六七八九十百零千〇0-9]+条(?:第[一二三四五六七八九十百零千〇0-9]+款)?)(的有关规定|相关规定|的相关规定|有关规定|的规定|关于[^，。；;]{2,56}的规定)?[。；;]',q)
    if not m:return
    matter,sep,rel,doc,ext=m.groups('')
    if not all(balanced(x) for x in [matter,doc,ext]) or re.search('^(?:但|如|若|当事人认为|可以|由|并|应当|按照|前款所称|是指|，)|(?:[、，和与及未不无将非且或得仅]|另行|依据|依照|可以|需要|有权|也|一般|应当|禁止|暂时|另行|不能|直接|一并|仍然|可|应|须|必须|规定为|选择|除|参照|原则上|区别|比照|不得|拟|尚|属于|不再|负责|得以|暂|方可|比照|依照|视情况|不予|一律|继续|有关规定|同样|准予|是|一并|暂缓)$|若干规定|适用|是否|是指|涉及.*法律|另作|可以|应当|必须|参照|禁止|决定.*是否|认为|依照|未规定|没有规定|无规定|或者由|有关规定的',matter):return
    code={'不适用':'exclude','适用':'direct','参照适用':'byReference','可以参照适用':'optional','可参照适用':'optional'}[rel]
    return SCOPE_LINK[code],code,'',matter,sep,'',rel,doc,ext,''

def scope_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if '适用' not in q or x.count(q)!=1:continue
        z=scope_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

DIRECT_FIELD={'direct':'本地文件明列的适用事项或地域','exclude':'本地文件明列的不适用事项','byReference':'本地文件明列的参照事项','optional':'本地文件明列的可选参照事项'}
DIRECT_KINDS=set(DIRECT_FIELD.values())
KINDS.update(DIRECT_KINDS)
FIELD_DOC=r'本(?:条例|实施办法|实施细则|细则|规定|规则|办法|自治条例|规程|决定|议事规则)(?:关于[^：。；]{1,92}的规定|第[一二三四五六七八九十百零千〇0-9条款项、和及第至]{1,90}条(?:第[一二三四五六七八九十百零千〇0-9]+款)?(?:的规定)?)?'
def direct_parse(q):
    from consequence_checks import SKIP,EXTRA,FILTER
    from scoped_acts import balanced
    if any(r.search(q) for r in (SKIP,EXTRA,FILTER)) or re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|国防|军|雷管|侦查|防空|枪|实验|反恐|安防|制备|处置技术|毒物|毒品|爆|技术防范|微生物|犯罪侦查|遗传|计划免疫|生物技术|生物安全|武装|爆破|检测技术|化学品|危险物品|检疫|防疫|药物|病原|恐怖|技术规程|侵入|射击|，但|但是|除外|另有|从其|按其|外，|不再|原则上|一般|另行|是否|另作|以及其他有关|法律法规规定|可不|部分适用|法律、法规有|其他规定|特殊规定|所称|可以不|不予|下列|：|未作规定|未规定|没有规定|以外另有|其他法律|另有规定|不得|应当|有权|仅限于|规定的除外|与.*不一致|另有安排|不包括|不含|可以.*不适用|未明确|优先适用|实施前|发生冲突',q):return
    if q.count('适用')!=1:return
    forward=re.fullmatch('('+FIELD_DOC+')(，?)(不适用于|适用于|适用)(.{3,226})[。；;]',q)
    if forward:
        doc,sep,rel,matter=forward.groups()
        code='exclude' if rel.startswith('不') else 'direct'
        if re.search('(?:规定|办法|条例|规则|标准|要求|情形|条件|除外|规定执行|法律|活动的|条款|情形的|适用的|依法办理|的)$|^于|《|除.*之外，|参照|实施本|执行本|实施日期',matter):return
    else:
        reverse=re.fullmatch('(.{2,198}?)(，?)(可以参照适用|可参照适用|参照适用|不适用|适用)('+FIELD_DOC+')[。；;]',q)
        if not reverse:return
        matter,sep,rel,doc=reverse.groups()
        if re.search('(?:，|在|可|不能|未|该|将|应|须|选|均不|尚|除|免于|依法|不|并非|不宜|或者|参照|必须|禁止|可以|暂不|暂|比照|一般不|暂时|其他|已|统一|不再|以外|直接|原则上|选择|属于|一并|也|需|可以不|包括|另行|仍然|同样|均|亦)$|^在.*规定的|^但|^凡.*规定|^参照|若|如果|^依照|^按照|前款|未|不适|根据|另行|实行|以.*为准|^规定|^适宜|同意|可以|决定是否|^(?:关于|是指)|除.*外',matter):return
        code={'不适用':'exclude','适用':'direct','参照适用':'byReference','可以参照适用':'optional','可参照适用':'optional'}[rel]
    if not balanced(doc) or not balanced(matter) or '适用于本' in matter or len(matter)<3:return
    m=re.match('((?:在)?(?:本省|本州|本市|本自治区|本区|本县|自治州|自治区|自治县|本自治州|本自治县)(?:行政区域|范围|辖区)内)(.{4,})$',matter)
    area=''
    if m and not re.match('[，、及和与的]|或者|以及|除|，',m[2]):area,matter=m.groups()
    return DIRECT_FIELD[code],code,area,matter,sep,'',rel,doc,'',''
def direct_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if '适用' not in q or x.count(q)!=1:continue
        z=direct_parse(q)
        if z:return [z[0],q,list(map(len,z[2:]))]

DISTRICT_RULES={
    '本市法规与规章的效力位阶':r'市地方性法规的效力高于市(?:人民)?政府规章。',
    '本市两类规范的地域范围':r'市地方性法规和市人民政府规章，在本市行政区域内适用。',
    '指定示范区按设区市参照执行':r'(?:济源产城融合示范区|郑州航空港经济综合实验区)(?:、(?:济源产城融合示范区|郑州航空港经济综合实验区))?参照设区的市(?:执行|适用)(?:本条例|本办法)?。',
    '非家庭成员共同生活关系的参照条件':r'家庭成员以外，?(?:具有[监护抚养扶助寄同居照料、等关系且的]{2,44})?共同生活(?:关系)?的人员?之间实施的?暴力行为的?，参照本(?:条例|办法)(?:的有关|有关|的)?规定执行。',
    '两类旅游客运的分别管理':r'定线旅游客运按照班车客运管理，非定线旅游客运按照包车客运管理。'}
DISTRICT_KINDS=set(DISTRICT_RULES)
KINDS.update(DISTRICT_KINDS)
DISTRICT_INTRO='''import Std

/- 限于原文明示的位阶比较、地域适用或分类分支。输入须对应同一地方、版本、主体及事项。
   参照执行仅指此处列明的入口。共同生活和相应关系均按原文认定，不能从未命中推出其他条款不适用。
   位阶比较不直接裁决具体争议，旅游客运分类不替代许可判断。 -/
namespace LocalLaw.Supplement

'''
def district_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+。',x):
        for kind,rx in DISTRICT_RULES.items():
            if re.fullmatch(rx,q) and x.count(q)==1:return [kind,q,[len(q)]]
def district_render(tag,kind,q):
    assert re.fullmatch(DISTRICT_RULES[kind],q)
    if kind=='本市法规与规章的效力位阶':
        return f'''inductive Rank_{tag} where
  | cityRegulation | governmentRule
  deriving DecidableEq
def higher_{tag} (sameCity : Bool) (x y : Rank_{tag}) : Bool :=
  sameCity && x == .cityRegulation && y == .governmentRule
theorem rule_{tag} (c : Bool) (x y : Rank_{tag}) :
    higher_{tag} c x y = true ↔ c = true ∧ x = .cityRegulation ∧ y = .governmentRule := by
  simp [higher_{tag}, and_assoc]
example : higher_{tag} true .cityRegulation .governmentRule = true := rfl
example : higher_{tag} true .governmentRule .cityRegulation = false := rfl
example : higher_{tag} false .cityRegulation .governmentRule = false := rfl'''
    if kind=='非家庭成员共同生活关系的参照条件':
        return f'''def reference_{tag} (member sharedLife relationshipConfirmed violentAct : Bool) : Bool :=
  !member && sharedLife && relationshipConfirmed && violentAct
theorem rule_{tag} (m s r v : Bool) :
    reference_{tag} m s r v = true ↔ m = false ∧ s = true ∧ r = true ∧ v = true := by
  simp [reference_{tag}, and_assoc]
example : reference_{tag} false true true true = true := rfl
example : reference_{tag} true true true true = false := rfl
example : reference_{tag} false false true true = false := rfl
example : reference_{tag} false true false true = false := rfl
example : reference_{tag} false true true false = false := rfl'''
    if kind=='两类旅游客运的分别管理':
        return f'''def manage_{tag} (tourism fixedRoute : Bool) : Option String :=
  if tourism then some (if fixedRoute then "班车客运" else "包车客运") else none
theorem rule_{tag} (tourism fixedRoute : Bool) :
    manage_{tag} tourism fixedRoute = some "班车客运" ↔ tourism = true ∧ fixedRoute = true := by
  cases tourism <;> cases fixedRoute <;> decide
example : manage_{tag} true true = some "班车客运" := rfl
example : manage_{tag} true false = some "包车客运" := rfl
example : manage_{tag} false false = none := rfl'''
    local=kind=='本市两类规范的地域范围'
    names=['市地方性法规','市人民政府规章'] if local else q.split('参照')[0].split('、')
    choices='['+', '.join('"'+v+'"' for v in names)+']'
    answer='在本市行政区域内适用' if local else '参照设区的市执行'
    var='localSource' if local else 'district'
    condition='insideCity' if local else 'matterCovered'
    return f'''def route_{tag} ({var} : String) ({condition} : Bool) : Option String :=
  if {var} ∈ {choices} ∧ {condition} = true then some "{answer}" else none
theorem rule_{tag} (s : String) (ok : Bool) :
    route_{tag} s ok = some "{answer}" ↔ s ∈ {choices} ∧ ok = true := by
  simp [route_{tag}]
example : route_{tag} "{names[0]}" true = some "{answer}" := by decide
example : route_{tag} "{names[-1]}" false = none := by decide
example : route_{tag} "未列举对象" true = none := by decide'''

BOUNDARY_REGIONS='本省行政区域 本市行政区域 本自治区行政区域 自治区行政区域 本州行政区域 本自治州行政区域 本县行政区域 本自治县行政区域 本行政区域 本行政区 本市辖区 本辖区 本省境 本市境 本县境 自治区境 本自治区境 本自治州境 本州境 本区行政区域 本地区 本区域'.split()
BOUNDARY_ZONES='风景名胜区 自然保护区 森林公园 湿地公园 城市规划区 开发区 试验区 自由贸易试验区 综合保税区 市区 城区 建成区 城市建成区 引水工程保护范围 物业管理区域 水利工程保护范围 水工程保护范围 水利工程管理范围 水工程管理范围 河道管理范围 河道保护范围 湖泊保护范围 文物保护单位的保护范围 文物保护单位保护范围 饮用水水源一级保护区 饮用水水源二级保护区 饮用水水源保护区 一级保护区 二级保护区 三级保护区 管理范围 保护范围 保护区 规划区 建设控制地带'.split()
BOUNDARY_MARK=re.compile('('+'|'.join(sorted(BOUNDARY_REGIONS+BOUNDARY_ZONES,key=len,reverse=True))+')(以外|以内|内|外)')
BOUNDARY_KINDS={'行政区域与归属范围','特定区域内外与界线核定'}
KINDS.update(BOUNDARY_KINDS)
BOUNDARY_INTRO='''import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

'''
def boundary_select(text):
    from consequence_checks import SKIP,FILTER,EXTRA
    src=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for m in BOUNDARY_MARK.finditer(src):
        name,rel=m.groups()
        q=m[0];left=src[:m.start()];right=src[m.end():]
        if any(rx.search(q) for rx in (SKIP,FILTER,EXTRA)):continue
        if src.count(q)!=1 or re.match('沿|缘|部|容|外|侧|的其他地区|延|地和|延伸|面|边缘|围|国|县|省|自治区|市|来|出|流',right):continue
        if left.rfind('《')>left.rfind('》') or re.search('不在|不属于|除|不得进入|不包括|以外的|未进入|[0-9一二三四五六七八九十百千万]米|半径|距离|以上|以下|防空|军事|国防|爆破|作战|防护|兵器|武装|安防|隔离|病原|防疫|疫病|防控|检疫|安检|实验|传染|生物|病毒|禁区|弹药|电力设施|防范|边境|警戒|保护设施|监控|射击|安全检查',re.split('[。；，：]',left)[-1]):continue
        if rel in ('外','以外') and re.search('除|不在|不属于|不包括|未在',left[-12:]):continue
        if name in ('本地区','本区域','开发区','市区','城区','管理范围','保护范围','保护区','规划区','一级保护区','二级保护区','三级保护区','建成区','试验区') and not re.search(r'(?:^|[，。；：、]|进入|适用于|位于|居住在|在|对|本|该|于|划入|划定的|设置的|从|划定|纳入|列入|划设的|确定的|公布的|批准的|生态|自然|市人民政府划定的|[一-龥]的)$',left):continue
        if name.endswith('境') and rel=='外':continue
        if name in BOUNDARY_ZONES and re.search('职权|职责|权限|业务|文物|事项|工作|职能|监督|职责分工|经费|资质|资产',left[-4:]) and not name.startswith('文物'):continue
        if rel=='外' and name in BOUNDARY_REGIONS and not re.match('(?:的|从事|经营|[，；。])',right):continue
        return ['行政区域与归属范围' if name in BOUNDARY_REGIONS else '特定区域内外与界线核定',q,[len(name),int(rel.endswith('内'))]]
def boundary_render(tag,kind,quote):
    name,rel=BOUNDARY_MARK.fullmatch(quote).groups()
    yes,no=('true','false') if rel.endswith('内') else ('false','true')
    prop=f'area "{name}" day = some zone ∧ within point zone day = some {yes}'
    return f'''def areaMatch_{tag} (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide ({prop})
theorem rule_{tag} (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_{tag} point zone day area within = true ↔ {prop} := by
  simp [areaMatch_{tag}]
example : areaMatch_{tag} 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some {yes}) = true := by decide
example : areaMatch_{tag} 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some {yes}) = false := by decide
example : areaMatch_{tag} 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some {no}) = false := by decide
example : areaMatch_{tag} 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide'''

INTRO='''import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

'''

def render_clause(tag,kind,quote):
    if kind in BOUNDARY_KINDS:return boundary_render(tag,kind,quote)
    if kind in DISTRICT_KINDS:return district_render(tag,kind,quote)
    label,code,area,matter,_,_,_,doc,extent,act=direct_parse(quote) if kind in DIRECT_KINDS else scope_parse(quote) if kind in SCOPE_KINDS else route_parse(quote) if kind in ROUTE_KINDS else parse(quote)
    assert kind==label
    region='some "'+area+'"' if area else 'none'
    relevant=extent in ('的有关规定','有关规定','的相关规定','相关规定')
    chosen={'direct':'apply','exclude':'excluded','byReference':'refer','optional':'refer'}[code]
    outcomes=['.'+chosen,'.outside','.pending','.notMatched','.pending']
    for x in (area,relevant):outcomes+=(['.notMatched','.pending'] if x else ['.'+chosen]*2)
    outcomes+=(['.unused','.pending'] if code=='optional' else ['.'+chosen]*2)
    return f'''def check_{tag} : Rule :=
  ⟨{region}, "{matter}", .{code}, "{doc+extent+act}", {str(relevant).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = expected check_{tag} ↔ applies check_{tag} e :=
  conclusion_iff check_{tag} e
example : tests check_{tag} =
    [{', '.join(outcomes)}] := by rfl'''

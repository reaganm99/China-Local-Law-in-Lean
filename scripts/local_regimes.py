"""按明文动作区分建立、健全和实行等制度性安排。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP

KINDS={'制度建立和完善分项核对','制度运行与推行核对','制度建设动作核对'}
ACTIONS={'建立健全':['establish','strengthen'],'建立和健全':['establish','strengthen'],
         '建立、健全':['establish','strengthen'],'建立完善':['establish','improve'],
         '建立和完善':['establish','improve'],'建立、完善':['establish','improve'],
         '健全完善':['strengthen','improve'],'健全和完善':['strengthen','improve'],
         '建立':['establish'],'完善':['improve'],'健全':['strengthen'],
         '实行':['operate'],'实施':['implement'],'推行':['promote']}
TYPES={'应当':'duty','必须':'duty','可以':'option','':'stated'}
PATTERN=re.compile(r'([^。；：，]{0,54}?)(应当|必须|可以)?(依法|逐步|全面|严格|统一|共同|积极|加快|进一步|组织|及时|分别|协同|牵头|统筹|按照规定|按规定)?('+'|'.join(ACTIONS)+r')([^。；：，]{1,65}?(?:制度|责任制|许可制|管理制|机制|体系|管理))[。，；]')
BAD_HEAD=re.compile('不|未|不得|可以|必须|应当|禁止|严禁|尚未|不得|鼓励|倡导|支持|引导|对其|有权|要求|为了|的$|如果|一律|需要|遵照|有下列|已经|不再|只有|应有|应予|是否|贯彻|力争|有义务|按照|另有|其中|建议|监督|推动|授权|报经|本条|审查|督促|宣布|检查|国家规定|应由|保证|推进|协调|遵守|下列|共同负责|应结合|拟定|负责|不得|向其|同意|允许|无需|适合|纳入|如有|依照|惩处|将其|\u3000|^[但并或且为经由如]|[也应可需有要将拟均则其已和与及或按由以并再、]$|^本条例所称')
BAD_ITEM=re.compile('实施细则|对象为|是指|下列|有关规定|国家规定|行政处罚|责任追究|是否|申请|罚款|认证|不予|不再|免于|继续实行|建立|完善|健全|实行|推行|应当|不得|必须|可以|或者|以前|纳入|责令|违反|予以|委托|实施办法|依照|统一领导|负责|未按|设立|^的|^和|^及|^与|^或者|^但|^由|^对|^是|^并|^或者|^时|^前|^后|^依法|^按照|^根据|^以外|^人员|^有关部门|^其他|^、|^中|^工作中|^本条例|^有权|^能力|^不|^不到位|^过程中')

def parse(q):
    m=PATTERN.fullmatch(q)
    if not m or STOP.search(q):return
    lead,mode,qual,word,item=m.groups('')
    if re.search('探索|协助|指导|促进|研究|配合|督导|计划|予以|倡议|建议|决定|协商|保障.*实行|着力|试行|采用|用于|依托|帮助|扶持|组织开展|共同推进|筹备|经费|依照|授权|推开|筹建|组织实施|通知|争取|实施方案|支持|要求|鼓励|建立工作机制|推动|开展|养殖|免疫|试验|病原|防疫|医疗|生物|检疫|病毒|病菌|动物疫情|网络攻击|监视|医药|精神病|边防|防卫|医疗机构|执法装备|安全防范|出入境管理',q):return
    if not lead or BAD_HEAD.search(lead) or BAD_ITEM.search(item) or '实施' in item:return
    if re.search('实行|实施|推行|建立|完善|健全|依据|经批准|有下列|应于|有关法律|后$|时$|同意|对于|涉及|规定|需要|按照|明确|以便|督查|法律法规|不含|接受|检查|情况|除外|又|职责|有下列|需要|未按|其余|参照|有条件的|生效|适用|不能|前款|并将|有计划|履行|^[（(]|[：:；;,.、]$',lead):return
    if len(lead)>30 and not mode:return
    if len(item)<4 and word not in ('实行','推行'):return
    if item.endswith('管理') and word not in ('实行','实施','推行'):return
    if item.startswith(('人员','本办法','本规定','本细则','行政部门','的','本市人民政府','时','后','前','应','情况','免予','依法','有关规定','在','中','之日起','前款','未经','自','过程中','其他','属于')):return
    if len(item)>50 and not mode:return
    if any(t.count(a)!=t.count(b) for t in (lead,item) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    label=('制度建立和完善分项核对' if len(ACTIONS[word])==2 else '制度运行与推行核对' if word in ('实行','实施','推行') else '制度建设动作核对')
    return label,lead,mode,qual,word,item

def select(text):
    if not any(k in text for k in ACTIONS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1100 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=PATTERN.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

'''

def render_clause(tag,kind,quote):
    label,lead,mode,qual,word,item=parse(quote)
    assert label==kind
    steps=ACTIONS[word]
    other='(some .'+steps[1]+')' if len(steps)>1 else 'none'
    neg={'duty':'missing','option':'unused','stated':'notMatched'}[TYPES[mode]]
    rest=[neg,'pending',neg] if len(steps)>1 else ['matched','matched','pending']
    rest.extend(neg if action in steps else 'matched' for action in ('establish','strengthen','improve','operate','implement','promote'))
    probes=', '.join('.'+s for s in rest)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", .{TYPES[mode]}, "{qual}", .{steps[0]}, {other}, "{item}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .{neg}, .pending,
     {probes}] := by rfl'''

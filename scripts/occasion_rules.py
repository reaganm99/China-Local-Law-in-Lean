"""核对明示的行为条件及其与参照事件的先后关系。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from action_basis import SKIP_WORDS

WHEN={'的':'condition','前':'before','后':'after','时':'during'}
MODE={'可以':'option','应当':'duty','必须':'duty','不得':'ban'}
KINDS={'条件与行为同案核对','参照事件与行动次序核对'}
FIRST=re.compile(r'([^；。：]{3,108}?)(的|前|后|时)，(应当|可以|必须|不得)([^，。；：]{3,113})[，。；]')
RISK=re.compile(r'生物|医学|医疗|器官|部队|警戒|病毒|医院|急救|疫情|染病|毒品|生化|药物|武器|国防|疾病|接兵|监控|公安|治安|隐患|射击|安全防范|安防|报警|枪支|消防设施|施救|侦察|病原|爆炸|保卫|癌|军队|血液|事故|警报|军事|防护措施|动物防疫|强制执行|鉴定技术|抢救|突发事件|防盗|危险化学|注射|防范措施|检测技术|病害|有害物质|放射性|战时|管制刀具|保密|技术防范|传染|细菌|有毒|警察|检疫|检验|查缉|制剂|卫生健康|安保|救援|罚金|赔偿责任|没收|罚款|警告|处罚|违法所得|犯罪|追究|以下|以上|元以|责令|代履行|拘留|停业|查封|扣押|行政强制')
BLOCK=re.compile('可以|应当|必须|禁止|严禁|不得|责令|所称|是指|应予|允许|下列|有权|另有|经办|书面答复的|除外|[“”《》]|或者由|免于|视为|前项|前条|前款|承担责任|第[一二三四五六七八九十百0-9]+[条款项]|\\([一二三四五六七八九十0-9]+\\)|违反|由于|原告|违法|法定期限届满之日')
def parse(q):
    m=FIRST.fullmatch(q)
    if not m or STOP.search(q) or RISK.search(q):return
    premise,marker,modal,action=m.groups()
    if SKIP_WORDS.search(premise+action) or BLOCK.search(premise+action):return
    if re.search(r'^(?:除|但|或者|其中|并|以及|法律|法规|本条|依照|否则|此外|根据|为此|其他|第[一二三四五六七八九十]|\(|（)|[或而在和及却向按与将由应还须、，为并]$|另行|负责|建议|主张|明确|要求|承诺|是否|引导|提倡|同意其|督促|确保|保证|鼓励|报请|有关规定|设立的|上述|规定的情形|按照.+规定，|但是|接受委托|发现问题后，',premise):return
    if marker in ('前','后','时'):
        if re.search('期间|以前|以后|当时|届时|平时|及时|小时|暂时|之后|之前|一时|提前|限时|临时|有时|目前|必要|同时|随时|因时|适时|平常|适当|届满之日|之日起|立刻|立即|按时|暂缓|事先|[，、]$|(?:之|以|即|时|同|有|如|当|暂|适|届|小|日|月|年|周|天|分钟|小时|期限|工作日|个工作日|以前|或|未|特殊情况|紧急情况)$',premise):return
    if re.search(r'^(?:按照下列|遵守下列|符合下列|依照下列|具备下列|并|通过下列|有以下|在下列|不受|经下列|是|另有|予以|按其规定|同意后|作为依据|参照前|按规定$|依法$|同时$|及时$|作出下列|提交下列|由其$|经其$|采取下列)|[的时后前由按以并与在及和或向从经、]$|上述|之后|按照规定$|期限内$|职责范围内$|依照规定$|按照有关规定$|部门同意$|期限届满$|提出申请后|之一|否则|另行规定|上述|日起|规定时间内|内$|批准后|原则上|经.*同意后|且经|申请时|结束时|另行制定|期间$|相同$|下述|规定期限$|除非',action):return
    if action.endswith(('实际需要','实际情况','进行','提出','作出','通过','其他','按照','说明的','提供','情况','予以','等形式','时限','依据','原则','相关','方法','意见后','情形','必要','根据','采取','进一步','开标时','按照规定','事项的','采取措施','规定办理','前提下','协商一致后','的要求','实际','基础上','的基础','的条件','的标准','的需要','时段','的办法','的原则','为依据','的程序','为条件')):return
    if re.search('^可以|决定是否|作出如下|在.*(?:期间|范围内|当日)$|^(根据|按照|依照|结合|参照|通过|以).{2,48}(?:规定|办法|标准|程序|方式|实际|需要|要求|条件|原则|条例|情形|情况|形式|方法|顺序|分工|程序|权责)$',action):return
    if marker=='时' and re.search('未|不能|无法|没有|不符|不成|异议|产生争议|不一致|不足|不明|特殊|不合|无效|发生困难|不便|难以',premise):return
    if q[-1]=='，' and re.search('^(?:根据|按照|依照|遵循|通过|依托|结合|从|按|由|依据|为了|为增加|经|在|以|对|就|根据|因|参照|会同|将|于|采取)|约定$|中$|条件下$|保护下$|指导下$|场所$|途径$|分工$|例外$|为基础$|情况下$|部门$|机关$|单位$|机构$|基础$|政府$|意见并|后$|职权$|为主$|工作日$|时间$|如下$|履行下列|择一|程序$|之日起|相结合$',action):return
    if marker=='的' and premise.endswith(('其他','下述','任意一项','确有必要的','原有','逾期','存在','下列情形','受到','有关','作出','的')):return
    if marker!='的' and re.search('者|紧急|情形|情况下|不具备|必要|不便|困难|及时|有需要|确需|确有|情况|条件|限期|同一|可行|要求|临近|强制|不得|不宜',premise):return
    if len(action)<4 and not action.startswith(('申请','报告','登记','备案','办理','公布','公开','拒绝','同意','缴纳','撤销','通知','告知','答复','参加','延期','说明')):return
    if marker!='的' and re.search('出发|届满|以前|以后|之日|之前|之后|之时|期满|在.*前|在.*后|同时|当场|事前|事先|提前|及时|立即|起算|首个|改为|事后|届时|限期|期限|每年|天内|日内|月内|年内|小时内|向前|将来',action):return
    if re.search('提出的|退回的|等方式$|应由|须经|(?<!经)批准$|(?<!经)同意$|情形$|以下|下列|规定$|方式$|权限$|基础上$|按照.*程序$|程序办理的|为准$|另有|有下列|有以下|通过.*形式$|采用.*方式$',action):return
    return ('条件与行为同案核对' if marker=='的' else '参照事件与行动次序核对'),premise,marker,modal,action

def select(text):
    if not re.search('[的前后时]，(应当|必须|可以|不得)',text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=FIRST.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

'''

def render_clause(tag,kind,quote):
    label,premise,key,modal,action=parse(quote)
    assert label==kind
    mode=MODE[modal]
    link=WHEN[key]
    hit,miss={'duty':('fulfilled','missing'),'option':('exercised','unused'),'ban':('prohibited','clear')}[mode]
    unknown=hit if link=='condition' else 'pending'
    tests=', '.join('.'+(hit if link in ('condition',t) else 'wrongOccasion') for t in ('before','during','after'))
    return f'''def check_{tag} : Rule :=
  ⟨"{premise}", .{link}, .{mode}, "{action}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = present check_{tag}.mode ↔ matched check_{tag} e :=
  present_iff check_{tag} e
example : tests check_{tag} =
    [.{hit}, .outside, .pending, .notTriggered, .pending, .{miss}, .pending, .{unknown}, .{unknown},
     {tests}] := by rfl'''

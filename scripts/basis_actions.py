"""办理记录所据事项、授权或明列规则的适配。保持原文中的依据和动作分开。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK,MODAL
from mandate_checks import VERBS
NAMES={'authorization':'授权范围和办理记录','standard':'明示办理依据和办理记录','circumstance':'所据情况和办理记录'}
KINDS=set(NAMES.values())
WORD=re.compile('依据|根据|按照|依照')
SKIP_CLAUSE=re.compile('；|：|本[条款]第|履行其他|前条|具体办法另|特别规定|合同另|[参准]照|除.*外|另.*约定|应当|必须|可以|不应|不予|禁止|违反|严禁|禁止|处罚|拟订本条例|制定本|本规定自|为了|特制定|免于|依据是|依据为|依据的|为依据|追究|构成|不适用|执行本|不再|本条例所指|有权|未取得|从其规定|规定的，依|规定的，按|按本|；|：|，经|，对其|，否则|，或|，并由|，可|，应|，需|，其他|，其|，其中|，免|，视|，则|，如|，但|，以下|，以上|，再|，另|，除|，不得|，尚|方可|不准|视为|批准后|审议后|之日起|强制|依前|处以|未经|罚|限期|处分|责令|警告|纪律|无权|保密|公安|刑事|治安|军|武器|安防|射击|动植物|生物|检疫|疫|医学|监控|警|防火|防范|安全生产|技术防范|防治技术|爆炸|安全检查|火器|公共安全|救援|实验|军|菌|武装|恐怖|饲养|侦查|盗窃|机密|治病|强行|违法|暂扣|消毒|药品|防控|枪|救治|伤残|保安|罪|救护|火灾|战争|信息安全|防御')
ACTION=tuple(sorted(set(VERBS)|set('承担 遵循 实施 开展 负责 办理 执行 划定 编制 按期 依法 组织 及时 建立 编报 作出 公开 设置 落实 设立 确定 管理 支持 对 予以 提交 统筹 享受 保障 处理 调整 规定 制定 认定 支付 缴纳 计收 收取 申报 履行 行使 编写 确认 确立 计入 审查 报送 发放 给予 安排 做好 进行 加强 指导 评定 对外 核定 核发 公布 拟订 编制 适用 协助 选举 提名 制作 召集 召开 承办 实行 检查 审核 做好 推进 加大 采取 优先 配合 组织实施 选派 签订 制订 参加 经办 建设 提出'.split()),key=lambda x:(-len(x),x)))
END=re.compile('有关规定|规定|条件|权限|程序|标准|规则|意见|计划|要求|办法|方式|原则|比例|方案|协议|约定|决定|授权|委托|法律|职责|规划|需要|情况|实际|特点|安排|结果|需求|建议|任务|分工|职权|范围|职能|职能分工|章程|决议|目录|名单|清单|政策|条例|标准和程序|限额|制度|规范|时限|期限|合同|顺序|规则|职责分工|》')
def parse(q):
    if not 9<=len(q)<=220 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,SKIP_CLAUSE,MODAL)):return
    ops=WORD.findall(q)
    if len(ops)!=1:return
    op=ops[0]
    lead,s=q[:-1].split(op)
    if len(lead)>99 or lead.count('，')>2 or s.count('，')>4:return
    if lead.startswith(('未','或','但','以及','不','非','除','第','为','关于','上述','其中','还','在前','与前','所谓','凡','如','无','当事人不','有权','该','如果','另','是','若')):return
    if lead.endswith(('为','是','须','要','可','应','需','不','原','的','和','，并','按','当','而','根据','已经','即','并','，其','能','要求','必须','，对','作','尽','就','提出','，需','由','其他','各','，其余','，如','还','及','或','以及','可以','也','则','应当','执行','未','其','、')):return
    if re.search('是.*的|未履行|所列|无.*规定|有.*规定|要求.*的|已经|当事人提出|报请.*的|经.*后|本条规定|接受.*后|除本|有下列|，未|需要.*的|规定以外',lead):return
    choices=[]
    for end in END.finditer(s):
        left=s[:end.end()]
        right=s[end.end():]
        if not 2<=len(left)<=98 or not 2<=len(right)<=114:continue
        if '、将' in left or '，' in left or left.startswith(('其他','前','其','本条第','法律另有','相关法律法规规定的','国家另有','规定的','公司所','本款','其余','下','所称','实际情况确需')):continue
        if right.startswith('，'):delim,action='，',right[1:]
        else:delim,action='',right
        if not action.startswith(ACTION) or action.startswith(('规定','执行的','有','对本条例','提出的','确定的','作出的','对前','制定的','给予的','安排的','设置的','实施的','组织的','管理的','编制的','建立的','进行的','划定的','按照','负责的','审查的','申请的','处理的','报送的','开展的','收取的','办理的','参加的','核发的','享受的','支付的','限制的','实施办法','采取的','给予其他','履行的','执行有关规定')):continue
        if not delim and not lead:continue
        if not delim and not (len(action)>2 or action in ('办理','管理','执行','确定','核定','收取','缴纳','实施','处理','申报','负责','选举','调整','发放','审批','支付','实行','审核','审查')):continue
        if re.search('的，|后，|时，|前，|，由|，在.*时|依.*办理|向.*申请的|负责.*的工作，|，有关|，且|或者由|的规定|有关规定|，按|，结合|同意后|委员会决定后|，本|，并经|，由|，市|，县|，省|，乡|决定的事项|，有关部门|，依|批准后|，其|，各|，对其|，未|应予|，其他|，同时|，没有|，分别',action):continue
        if action.endswith(('期间','及','或者','和','、','以后','之前','之后','的','情况下','除外','后','时','前','之日','期限内','由','机关的','规定','情形','条件','权限','之一','，','在')):continue
        if any(a.count('（')!=a.count('）') or a.count('《')!=a.count('》') for a in (lead,left,action)):continue
        mode='authorization' if left.endswith(('授权','委托','权限','职权','职能','职责','分工','职能分工')) else 'circumstance' if left.endswith(('情况','需要','实际','特点','需求','结果','建议','意见')) else 'standard'
        choices.append((NAMES[mode],mode,lead,op,left,delim,action))
    if len(choices)==1:return choices[0]

def select(text):
    if not WORD.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not WORD.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

ENACT_LABEL={'standard':'地方制定条款所引依据','circumstance':'地方制定条款中的本地实际'}
ENACT_KINDS=set(ENACT_LABEL.values())
KINDS.update(ENACT_KINDS)
def enact_parse(q):
    from scoped_acts import balanced
    from consequence_checks import SKIP,FILTER,EXTRA
    if not q.endswith('。') or q.count('。')!=1 or len(q)>475:return
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA)):return
    if re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff\[\]{}]|\.mark|PAGE|http|�|[：:;；]|审批流程|医疗技术|生物技术|疫苗|实验|标本|消毒|安检|弹药|恐怖|发射装置|设施装备|化验|试验室|军事|武力|武器|装备|操作|培养|种质|临床|应当|可以|必须|不得|另有|前款|下列|是指|所称|定义为|具体方式|作战|血液|安全防范|防治技术|病虫|微生物|传染|疫情|炸药|药品生产|成分|制作工艺|防御设施|毒剂|种苗|化学品|技术规范|战时|安防|警务|攻击|菌种|检测技术|枪|病原|危险物品|配备|预警技术|预防技术|技术参数',q):return
    m=re.fullmatch(r'(.+)[，,]((?:特)?(?:制定|制订|修订)本(?:条例|规定|规则|办法|细则|实施细则|实施办法|决定|守则|议事规则|自治条例|规程|准则))。',q)
    if not m:return
    scope,action=m.groups()
    delim=q[m.end(1)]
    local=re.fullmatch(r'(.+?[，,])(结合|联系|根据)([^，,]{1,60}(?:实际|实际情况|实际需要|具体情况|具体实际|实际和需要|具体实际情况))',scope)
    source=re.fullmatch(r'((?:为了?.{4,250}[，,])?)(根据|依照|依据|按照|遵照)(.{3,265})',scope)
    if local:
        lead,op,left=local.groups()
        if not re.search('法规|《|条例|法律|依据|制定|为了|^为|有关规定|根据|按照|依照',lead):return
        mode='circumstance'
    elif source:
        lead,op,left=source.groups()
        if not re.search('法|条例|《|规则|决定|办法|规定|规章',left) or re.search('结合|本地实际|实际情况|联系|本省实际|本市实际|本自治区实际|，为',left):return
        mode='standard'
    else:return
    if not all(balanced(s) for s in (lead,left,action)):return
    return ENACT_LABEL[mode],mode,lead,op,left,delim,action

def enact_select(text):
    if not text.startswith('第一条　'):return
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if '。' not in q:return
    q=q.partition('。')[0]+'。'
    r=enact_parse(q)
    if r:return [r[0],q,list(map(len,r[2:]))]


INTRO='''import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,lead,op,left,delim,action=enact_parse(quote) if kind in ENACT_KINDS else parse(quote)
    if kind in ENACT_KINDS:
        assert lead+op+left+delim+action+'。'==quote
        lead=lead or '本法规的制定背景与适用版本'
    assert kind==typ
    a,b=('beyondRemit','pending') if mode=='authorization' else ('recorded','recorded')
    c,d=('differentFacts','pending') if mode=='circumstance' else ('recorded','recorded')
    x,y=('sourceDoesNotApply','pending') if mode=='standard' else ('recorded','recorded')
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", .{mode}, "{op}{left}", "{action}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .recorded ↔ e.scope check_{tag}.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_{tag} e = .yes ∧ e.record check_{tag}.action = .yes ∧
      e.follows check_{tag}.basis check_{tag}.action = .yes :=
  recorded_iff check_{tag} e
example : tests check_{tag} =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .{a}, .{b}, .{c}, .{d}, .{x}, .{y}, .notRecorded, .pending, .wrongBasis, .pending] := by rfl'''

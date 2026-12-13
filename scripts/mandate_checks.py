"""明列承办主体、权限与办事记录的分别核对。只判定指定环节。"""
import re
from item_reviews import SKIP, FILTER, EXTRA, HAZARDS, STOP, BAD, UNSAFE
from assigned_offices import STEPS,ROLES
from concordance import BLOCK
from record_sets import ENDINGS
KINDS={'办理事项与权限核对','会同办理事项与权限核对','可选办理事项与权限核对'}
ACTORS=tuple(sorted(set(ENDINGS)|set(ROLES)|set('理事会 村民小组 居民小组 常务会议 人民政府办公厅 成员大会 村民代表会议 代表会议 大会 董事会 立法机构 秘书处 管委会 主任会议 主任委员 主任 副主任 秘书长 会议主席团 主席 代表小组 人民政府常务会议 全体成员 起草单位 工作委员会 法制委员会 持有人 当事人 责任方 管理委员会 原登记机关 原批准机关 原决定机关 原发证机关'.split()),key=lambda x:(-len(x),x)))
EXTRA_STEP='执行 受理 处理 审议 进行 编报 牵头 及时 依照 按照 组织实施 组织制定 决定 制定 负责 监督管理 予以 研究 行使 调整 履行 召集 主持 聘请 选举 推选 选任 任命 确认 安排 建设 收取 缴纳 批复 编制 承办 分配 统一管理 建立 审核 表决 提交 提供 作 总结 解决 报送 报经 记录 审理 设立 报 解释 给予 实行 公布 批准 管理 颁布 发布 答复 协商 签发 委托 委派 确定 依法 组织 办理 相关 负责组织 向 共同 分别 另行 具体 统一 直接 指导 负担 代为 指定 授权 审定 依其 根据 负责实施 审查 提出 补偿 委托 转交 明确 委任 编写 起草 依职权 就 代表 领导'.split()
VERBS=tuple(sorted(set(STEPS)|set(EXTRA_STEP),key=lambda x:(-len(x),x)))
INVALID=re.compile('未由|非由|自由|事由|理由|缘由|改由|一律由|不得|严禁|必须|应当|依法查处|罚|责令|不由|处罚|违反|损害|补缴|代缴|代为履行|未按|未履|拒不|禁止|职务犯罪|后果|限期|不服|行政处分|承担责任|义务人|未能|情节|滞纳|刑|责任追究|追究|处以|依法给予|撤职|免职|造成损失|处理的|无效|未经|不予|不能|不同意|不再|不得|无正当理由|不具备|未提出|不履行|不属于|不符合|不给予|不按照|不接受|不准|不按|以外|决定是否|不成|可以不|按照本条|先由|各自由|予以查处|不适用|有权|另有|除外|个人承担|从其|下列|是否|不得以|前条|本条|依照前|未作|未能|没有|另由|授权的由|不按照|不予受理')
BADACTOR=re.compile('组织的|程序|提出|批准|审议|审查|确认|依据|依法|按照|根据|审批|研究|通过|授权|责令|召开|主管的|审核|委托|履行|或者|还是|组成|选举|规定的|认定|申请的|确定|选择|指定|决定|选派|牵头|主持|调查|提请|作出|办理|颁发|监督|有关规定|[，：；]|交由|交给|征得|收取|汇总|报送|设立|报请|需要|报经|属于|按照|会同|参加|提交|发放|召集|推选|给予|备案|报批|负责|同意|管理的|分管|担任|主要负责人')
def actor(s):
    return 2<=len(s)<=51 and s.endswith(ACTORS) and not BADACTOR.search(s) and not s.startswith(('对','其在','或者','和','就','将','在','分别','按照','依照','通过','由','向','从','等','为','按照','未','以及','依据','经过','经','负责','下列','属于','可以'))
def parse(q):
    if not q.endswith('。') or not 9<=len(q)<=178 or q.count('由')!=1 or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,INVALID)):return
    lead,tail=q[:-1].split('由')
    if not 2<=len(lead)<=94 or lead.startswith(('除','未','凡未','无','非','不','如','若','但','并','当事人不','否','没有')):return
    if lead.endswith(('理由','事','理','自','交','转','提请','报请','后再','再','分别','可不','另','或','按照','按','并','委托','提议','需','要','有权','要求','已','均不','不','应','须','只有')):return
    if '可以' in q and (not lead.endswith('可以') or q.count('可以')!=1):return
    if '会同' in tail:
        if tail.count('会同')!=1 or '可以' in lead:return
        first,after=tail.split('会同')
        if not actor(first):return
    else:first,after='',tail
    pairs=[]
    for i in range(2,min(52,len(after)-1)):
        unit,step=after[:i],after[i:]
        if not step.startswith(VERBS) or not actor(unit):continue
        if step.startswith(('负责人','负责的','代表团','代表大会','作出决定的','组织者','组织的','组织机构','委员会','相关','代表','会议','审查的','发布的','批准的','选举的','的','监督的','授权的','监督管理机构','管理部门','分管','召集人','公告的','机关','管理的','进行的','办理的','组织成员','工作人员','领导人员','提出的','管理局','主持的','管理机构','负责同志','发生的','指定的','制定的','设立的','委托的','工作机构','给予处分','负责人员','依据的')):continue
        if step.endswith(('的','前','后','时','之后','，','、','及','并','或者','为','之日起','以上','以下','除外','事项的','期限内','依据','自行')) or re.search('的，|后，|时，|前，|并由|，其|，如|，可|，应|，由|，还|，其他|，有关|，对|，根据|，向|，按照|，各|等负责|报经|再由|未经|以下|除非|后方可|可以|应予|，经|方可|通过后|批准后|审核后|审议后|确定后|批准前|审查后|后再|意见后|同意后|决定后|审定后|，报|，交|，提交|，提请|，县|，市|，省|与其|交给|组成|担任|代理|产生|交由|不再|委托|代为|报请|报批|并报|办理的|同时由',step):continue
        if len(step)>90 or step.count('，')>1 or step.startswith(('会同','且','按规定报')):continue
        if '，' in step and not re.search('，(?:并|同时|并且|并将|组织|负责|汇总|提出|依法|及时|制定|作出|会同|予以|进行|提供|认真|做好|决定|监督|向社会公布|征求|统一|分送|指导|审查|报送|明确)',step):continue
        if any(s.count('《')!=s.count('》') for s in [lead,unit,step]):continue
        pairs.append((unit,step))
    if len(pairs)!=1:return
    unit,step=pairs[0]
    typ='会同办理事项与权限核对' if first else '可选办理事项与权限核对' if lead.endswith('可以') else '办理事项与权限核对'
    return typ,lead,first,unit,step
def select(text):
    if '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '由' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,lead,first,unit,step=parse(quote)
    assert typ==kind
    actor=first or unit
    partner=f'some "{unit}"' if first else 'none'
    opt=lead.endswith('可以')
    seen,missing=('optionUsed','optionNotUsed') if opt else ('recorded','notRecorded')
    a,b=('partnerMissing','pending') if first else (seen,seen)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", "{actor}", {partner}, "{step}", {str(opt).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = seen check_{tag} ↔
    e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
    e.actor check_{tag}.principal = .yes ∧ e.competent check_{tag}.principal check_{tag}.act = .yes ∧
    partnerStatus check_{tag} e = .yes ∧ e.recorded check_{tag}.act = .yes :=
  seen_iff check_{tag} e
example : tests check_{tag} =
    [.{seen}, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .{a}, .{b}, .{missing}, .pending] := by rfl'''

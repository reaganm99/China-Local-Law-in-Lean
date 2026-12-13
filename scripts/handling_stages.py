"""按“事项或前提，由…办理”的完整分句核对前提、办理时序、实际承办人和行为。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK
from mandate_checks import ACTORS
from assigned_offices import STEPS
MODES={'when':'所列场合的承办核对','after':'所列节点之后的承办核对','before':'所列节点之前的承办核对',
       'ifCase':'明示前提的承办核对','matter':'明列事项的承办核对'}
KINDS=set(MODES.values())
BODY=re.compile('(?:'+'|'.join(sorted(set(ACTORS)|set('大会 会议 主席团 主管机关 主席团常务主席 办事机构 提案人 审议机关 预算部门 有关方面 召集人 使用者 受理部门 组织者 承办单位 提交机关 决定机关 管理单位 责任人 主管单位 责任单位 管护人 所有人 经营者 候选人 乡镇 居民小组 村民小组 主任 负责人 专人'.split()),key=lambda s:(-len(s),s)))+')')
ACTIONS=re.compile('(?:'+'|'.join(sorted(set(STEPS)|set('采取 依法 评定 核查 予以 执行 组成 主持 承担 宣布 报告 修复 限制 组织 负责 报 建立 依照 按照 代为 指导 处置 划分 编写 确认 确定 设立 给付 列入 通报 推荐 选举 选定 选派 共同 统计 受理 承办 履行 负担 作 说明 召集 提交 参加 办结 保管 列席 裁决 支付 缴纳 移交 公告 转交 统一 指定 调整 研究 指派 补选 主任 授权 担任 推选 签订 委托 聘任 审议 协商 限期 告知 接受 配备 维持 拍卖 收取 解释 邀请 进行 答复 保障 协助 享有 决定 另行 牵头 主管 代行 同意 负责 认定 具体 给予 办理 解答 收回 参与 协调 直接 处理 施工 修建 重新 指引 统一 执掌'.split()),key=lambda s:(-len(s),s)))+')')
EXCL=re.compile('决定是否|列举|不是|非由|并由|交由|另由|再由|需要由|依法由|自由|理由|事由|原因由|从其|除外|以外|非经|不得|可以|应当|必须|有权|不予|不适用|不受|已有|所称|禁止|批准后方可|批准后再|不符合|未经|未能|列明|另有|前条|所列|以下|，如|分为|适用于|本条规定的|适用前|，则|未按|未履行|处罚|处分|行政强制|犯罪|追究|责令|赔偿|违反|应予|例外|，但|，再由|特殊情况|经批准后方|除本|，交|，并由|另行规定的|事先批准|同意后方|不得由|由此|其他规定|由下|构成|；|：|强制|前款|前项|应由|投票结果公布后|未依法|具体由|依法查处|需要时|如果|有关规定的|(?:或|和|及|、|需要|及其|或是)，由')
def parse(q):
    if not q.endswith('。') or not 9<=len(q)<=228 or q.count('。')!=1 or q.count('，由')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,EXCL)):return
    ctx,act=q[:-1].split('，由')
    if not 3<=len(ctx)<=111 or not 4<=len(act)<=123:return
    if ctx.startswith(('除','但','未','本条所','无','由','以及','并','还','非','不','或者','所称','上述','前述','又','其余','而','有权','此外','其中','与前','关于前','包括','对前','此前')):return
    if ctx.endswith(('的除外','由','不得','原则上','一致','，','以及','、','不','如','或者','其他','和','规定','如有','未','不负责','从其规定','，经','由其')):return
    if '由' in ctx or '由' in act or ctx.count('，')>3 or act.count('，')>3:return
    if any(s.count('《')!=s.count('》') or s.count('（')!=s.count('）') for s in (ctx,act)):return
    if act.endswith(('时','的','后','前','及','、','为','和','期满','除外','之后','手续的','之日起','或者','期限内','以内','之内','情形')):return
    if re.search('时，|前，|的，|后，|，应|，其|，另|，依照|，各|，本|，市|，县|，省|，对|，人民政府|，有关|，其他|，若|，可|，如|，必须|，方|，则|另行处理|方可|批准后|审查后|审核后|通过后|同意后|讨论后|确定后|决定后|审议后|或由|任命后|出具后|后再|主持下|，由|之日起|依照前|，交|，经|方能|设立的|划定的|成立的|组成的|负责的|召集的|任命的|组成|按照本项',act):return
    main=act.split('，',1)[0]
    if not any(ACTIONS.search(main[t.end():]) for t in BODY.finditer(main)):return
    if ctx.endswith(('之后','以后','后')):mode='after'
    elif ctx.endswith(('以前','之前','前')):mode='before'
    elif ctx.endswith(('时','期间')):mode='when'
    elif ctx.endswith('的'):mode='ifCase'
    else:mode='matter'
    return MODES[mode],mode,ctx,act
def select(text):
    if '，由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '，由' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[2]),2,len(r[3])]]
INTRO='''import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,ctx,act=parse(quote)
    assert kind==typ
    stage={'when':'atOccasion','before':'earlier','after':'later'}.get(mode,mode)
    a,b=('differentStage','pending') if mode=='ifCase' else ('recorded','recorded')
    times=['before','when','after','unknown']
    c,d,e,f=['recorded' if mode in ('matter','ifCase',t) else
             'pending' if t=='unknown' else 'differentStage' for t in times]
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", .{stage}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .recorded ↔ e.scope check_{tag}.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_{tag} e = .yes ∧ e.office check_{tag}.handling = .yes ∧
      e.action check_{tag}.handling = .yes :=
  recorded_iff check_{tag} e
example : tests check_{tag} =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .{a}, .{b}, .{c}, .{d}, .{e}, .{f}] := by rfl'''

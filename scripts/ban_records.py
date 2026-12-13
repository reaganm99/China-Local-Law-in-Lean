"""按禁令中每次出现的规范词分段，逐项判断，保留各项完整措辞。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD as BASE_BAD,UNSAFE
from concordance import BLOCK
KINDS={'单项禁止记录核对','并列禁止记录核对'}
BAN=re.compile('不得|禁止|严禁')
EXCLUDE=re.compile(BLOCK.pattern.replace('禁止|','').replace('严禁|','')+r'|可以|应当|必须|有权|责令|无权|不准|不应|无须|不得不|未按|未依法|以外|无需|尚未|反对|前款|其他规定|除非|未履行|不予|不再|不适用|处罚|追偿|处分|逾期|赔偿|违反|构成|或者不|另有|，由|，可|，应|，否则|，从其|违禁品|设禁|依法查处|法律责任|不允许|非法持有|经查|处罚|经济损失|其他禁止|法律禁止|法规禁止|明令|禁止性|禁止的|禁止区|禁令|公安|防爆|对抗|爆|烟花|焰火|爆竹|爆破|安防|监控|监测|防护|诊疗|动物|剧毒|犬|病害|杀虫|携带|器械|刀|军|枪|狩猎|收缴|捕杀|毒|攻击|武|防疫|接种|血|威胁|胁迫|暴力|捏造|防空|火源|危险|应急|作战|投放物|侵入|轨道交通安全|救护|消防|窃取|侦察|防范|防御|斗殴|化学|不法分子|恐吓|药|犯罪|遗传|妨害|破坏|伤害|管制|传染|野生|坠落|违法|遗体|有害|污染物排放|工艺流程')
BAD=re.compile(BASE_BAD.pattern+'|[；;：:“”"!?！？（）()]')
def parse(q):
    if not q.endswith('。') or q.count('。')!=1 or not 9<=len(q)<=191:return
    if any(p.search(q) for p in (BAD,UNSAFE,STOP,EXCLUDE)):return
    ms=list(BAN.finditer(q))
    if not 1<=len(ms)<=6:return
    ctx=q[:ms[0].start()]
    if not 2<=len(ctx)<=97 or ctx.startswith(('未','不','无','除','但','违反','并','且','或者','以及','是指','前述','上述','还','其中','本条','其他','下列','被','指出')):return
    if ctx.endswith(('明令','法规','规定的','决定','属于','没有','未','不','与','以及','和','或者','依法作出','可以','明确','提出','认为','是','、','仍','其他','所','予以')):return
    if ctx.count('，')>3 or ctx.count('《')!=ctx.count('》'):return
    items=[]
    for i,m in enumerate(ms):
        e=ms[i+1].start() if i+1<len(ms) else len(q)-1
        act=q[m.end():e]
        if i+1<len(ms):
            if not act.endswith('，'):return
            act=act[:-1]
        if not 2<=len(act)<=94 or act.startswith(('的','和','前','除','不','，','、','以及','另','后','在规定外','同时','设定下列','包括','如下','以下','生效','出台','属于','亦','超过','高于','低于','少于','大于','小于','长于','晚于','早于','迟于','多于','低于','高出','减至','小于','超出','超越规定的期限','擅自的')):return
        if act.endswith(('的','前','后','时','，','、','以及','或者','除外','有下列行为','范围','情形','情形之一','以内','以上','以下','标志','区域')):return
        if act.count('，')>2 or re.search('的，|后，|时，|前，|，未经|，另|，并由|，由|，否则|，任何|，县|，市|，其|，省|，有|，本|，经|，在|，但|，对|，责|，应|，可|，依法|，还|，属于|，并|[0-9]|超过|低于|高于|长于|少于|迟于|多于|早于|晚于|不得|审批后|除.*以外|超过|构成',act):return
        if act.count('《')!=act.count('》') or act in items:return
        items.append(act)
    return ('并列禁止记录核对' if len(items)>1 else '单项禁止记录核对'),ctx,[m[0] for m in ms],items
def select(text):
    if not BAN.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not BAN.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[1]),len(r[3]),*map(len,r[3])]]

INTRO='''import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,ctx,terms,items=parse(quote)
    assert typ==kind
    names=', '.join(f'"{a+b}"' for a,b in zip(terms,items))
    a,b,c=('noneOccurred','pending','noneOccurred') if len(items)==1 else ('prohibitedSeen','prohibitedSeen','pending')
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", [{names}]⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .noneOccurred ↔
      check_{tag}.prohibitions ≠ [] ∧ e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_{tag}.prohibitions, e.occurred s = .no) ∧
    (review check_{tag} e = .prohibitedSeen ↔
      check_{tag}.prohibitions ≠ [] ∧ e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_{tag}.prohibitions, e.occurred s = .yes) :=
  outcomes check_{tag} e
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .{a}, .{b}, .{c}, .noItems] := by rfl'''

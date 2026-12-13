"""核对同一地方性法规中“违反本条例第…条…”所引版本、条款项及前提，不推断处罚。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP
from index import cn
from check_amounts import number

KINDS={'同版引条前件','同版引款前件','同版引项前件'}
D=r'([零一二三四五六七八九十百]+)'
OPEN=re.compile(r'违反本(条例|办法|规定|规则|实施办法|实施细则|细则)第'+D+r'条(?:第'+D+r'款)?(?:第（'+D+r'）项)?(的?规定的?)，(.+)。')
OMIT=re.compile(r'["\\/{}#*<>]|前款|前项|本条前|另有|下列|除外|另行规定|适用前|[：:；;]|下述|以下情形|、第|本条例第.*本条例第|造成.*死亡|伤害|杀|犯罪|刑事|拘留|公安|破坏|斗殴|监视|扣押|逮捕|袭击|反间谍|逃避|管制|治安|武|爆|刀|射击|弓弩|炸|警|枪|弹药|安防|安全技术|动员|军|战|暴力|危险|消防|毒|急救|药|传染|基因|细菌|有害|病|虫害|生物|微生物|动物|感染|生化|血液|药物|火灾|病原|遗传|生殖|辐射|检疫|实验|饲养|检验|核酸|防空|医学|医疗|隔离|防疫|化学|手术|疫情|监控|防护|应急|刑罚|武器|执法装备|爆破|检材|医疗|化工|医疗器械|养殖|伤亡|生产安全|查缉|制毒|非法入侵|攻击|密码|防范|盗窃')
def parse(q):
    if len(q)>240 or any(p.search(q) for p in (STOP,OMIT)):return
    r=OPEN.fullmatch(q)
    if not r:return
    doc,k,p,i,suffix,rest=r.groups()
    if not 5<=len(rest)<=188 or '违反' in rest or re.search(r'本(?:条例|规定|办法|规则)第|^第|依法不予',rest):return
    if q.count('《')!=q.count('》') or q.count('（')!=q.count('）'):return
    nums=[]
    for part in (k,p,i):
        n=number(part) if part else 0
        if part and (n<=0 or n>999 or cn(n)!=part):return
        nums.append(n)
    kind='同版引项前件' if i else '同版引款前件' if p else '同版引条前件'
    return kind,*nums,rest
def select(text):
    if '违反本' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,OMIT)):return
    for s in x[:-1].split('。'):
        if not s.startswith('违反本'):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[*r[1:4],len(r[4])]]

BRANCH_KINDS={'同一地方版本的明示违条条件','同一地方版本的明示违款条件','同一地方版本的明示违项条件'}
KINDS.update(BRANCH_KINDS)
BRANCH_OPEN=re.compile(r'违反本(?:条例|办法|规定|规则|实施办法|实施细则|细则)第'+D+r'条(?:第'+D+r'款)?(?:第(?:（'+D+r'）|'+D+r')项)?(?:的?规定)?(?:的)?[，：]')
def branch_parse(q):
    match=BRANCH_OPEN.fullmatch(q)
    if not match:return
    article,paragraph,item,plain=match.groups()
    ns=[]
    for s in (article,paragraph,item or plain):
        n=number(s) if s else 0
        if s and (not 0<n<1000 or cn(n)!=s):return
        ns.append(n)
    label='同一地方版本的明示违项条件' if ns[2] else '同一地方版本的明示违款条件' if ns[1] else '同一地方版本的明示违条条件'
    return label,*ns,'同条后文中与本项引用对应的全部附加条件'
def branch_select(text):
    body=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    header=re.fullmatch('第'+D+'条',text.split('　',1)[0].strip())
    if not header:return
    for sentence in re.split('[。；;]',body):
        m=BRANCH_OPEN.match(sentence)
        if not m or m.end()==len(sentence) or body.count(m[0])!=1:continue
        info=branch_parse(m[0])
        if info and info[1]<number(header[1]):return [info[0],m[0],list(info[1:4])]

INTRO='''import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,a,b,c,rest=branch_parse(quote) if kind in BRANCH_KINDS else parse(quote)
    version,k=tag.split('_')
    assert kind==label and 0<a<int(k) and re.fullmatch('[0-9a-f]{12}',version)
    return f'''def check_{tag} : Rule :=
  ⟨⟨"{version}", {a}, {b}, {c}⟩, "{rest}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .triggerMatched ↔
      e.basis = check_{tag}.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_{tag}.remainder = .yes :=
  trigger_iff check_{tag} e
example : tests check_{tag} =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl'''

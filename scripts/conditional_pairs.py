"""分号两侧各自有明示条件的规定。分别保留两段条件和对应后文，避免错配。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABEL={'later':'后续条件和初始情形分开核对','level':'程度条件与前段情形分开核对','other':'两处明示条件及对应事项核对'}
KINDS=set(LABEL.values())
FORBID=re.compile('：|:|[（(][一二三四五六七八九十0-9]+[）)]|下列|前款|前项|前条|上述|本条第|但|除.*外|另有|不适用|视为|否则|是否|其中|同时符合|优先适用|之一|从其|按照下列|“|”|军|安检|监视|袭击|暴力|安防|防范|动物|战时|射击|枪|监控|技术秘密|武器|泄密|易燃|武装|生产安全|公安|危险|警察|警戒|侦查|武警|安全检查|治安|消防|防护|爆|应急|医疗|医师|药|检验|养殖|疫|病|传染|菌|生物|实验|血|临床|遗传|毒|技术操作|诊疗|防空|病毒|刑事|犯罪|死亡|伤害|暴力|防火|监测设施|紧急|破坏|毁损|毁坏')
BAD_HEAD=re.compile('应当|严禁|不得|必须|禁止|可以|是否|，对其|，处以|，给予|，并处|，由.{1,37}(?:执行|办理|组织|负责|责令|处罚)|依法追究|，按照.*处理|前提是|后果是')
def one(s):
    if not 5<=len(s)<=158 or s.count('的，')!=1 or ',' in s:return
    a,b=s.split('的，')
    if not 2<=len(a)<=106 or not 2<=len(b)<=123 or a.count('，')>3 or b.count('，')>3:return
    if BAD_HEAD.search(a) or a.startswith(('下列','另','但','或者','上述','并','其中','除','以及','本条','前述','所称','由','依前')):return
    if a.endswith(('或者','、','以及','，','和','应予','与','起算','的规定','有关规定','范围内的')):return
    if b.startswith(('的','但','下列','，','或者','及','、','和','是指','包括','以外','并且，','前款','则以')) or b.endswith(('的','时','之前','之后','以后','期间','期限内','除外','之前','和','等','及','以下的','为','之日起','范围内')):return
    if re.search('，如|，若|，但|，另|，其他|，当|，其|，则|，有|，该|，本条|，前款|视为|的，应|自.*起计算的',b):return
    if any(v.count('（')!=v.count('）') or v.count('《')!=v.count('》') for v in [a,b]):return
    return a+'的',b

def parse(q):
    if q.count('；')!=1 or q.count('。')!=1 or not q.endswith('。') or not 16<=len(q)<=236:return
    if any(p.search(q) for p in (STOP,UNSAFE,BAD,FORBID)):return
    first,second=q[:-1].split('；')
    x,y=one(first),one(second)
    if not x or not y or x[0]==y[0] or x[1]==y[1]:return
    mode='later' if y[0].startswith(('逾期','拒不','经责令','限期内','到期仍','经催告','超过期限','经通知仍')) else 'level' if y[0].startswith(('情节严重','情节特别严重','情节较重','情节较轻','情节轻微','情节恶劣')) else 'other'
    return LABEL[mode],mode,*x,*y

def select(text):
    if '；' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if s.count('；')!=1:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.ConditionalPairs

/- 仅核对两个条件与相应后文的对应关系。外部先核实同一事项、主体、共同前提、例外及各段继承的条件。
“逾期”“拒不”等须另核相关程序阶段，情节轻重另行核实。只有所需事实已确认才指向相应原文，
不能从前段推出后段，也不预设两段必定互斥或累加。金额、裁量及最终法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalPairs
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,a,b,c,d=parse(quote)
    assert typ==kind and a!=c and b!=d
    rel={'level':'degree','other':'independent','later':'later'}[mode]
    vals=', '.join(str(rel==k).lower() for k in ('later','degree','independent'))
    return f'''def check_{tag} : Rule :=
  ⟨"{a}", "{b}", "{c}", "{d}", .{rel}⟩
theorem rule_{tag} (e : Evidence) :
    ((review check_{tag} e).1 = .refer check_{tag}.firstText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_{tag}.first = .yes) ∧
    ((review check_{tag} e).2 = .refer check_{tag}.secondText ↔ e.commonScope = .yes ∧
      e.sameMatter = .yes ∧ e.condition check_{tag}.second = .yes ∧ additional check_{tag} e = .yes) :=
  review_iff check_{tag} e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [true, true, true, true, true, true, true, true, {vals}, false] := by rfl'''

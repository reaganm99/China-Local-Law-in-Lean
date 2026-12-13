"""区分可选途径是否适用、是否选用和记录是否符合选用途径。"""
import re
from item_reviews import SKIP, FILTER, EXTRA, HAZARDS, STOP, BAD, UNSAFE
from concordance import BLOCK

MODES={'ordinary':'可选行为记录','defer':'暂缓表决记录','delegate':'可选委托记录','joint':'可选会同行为记录'}
KINDS=set(MODES.values())
INVALID=re.compile(r'应当|必须|有权|禁止|不得|不可以|除非|除了|除.*外|但有|非法|违反|未按|不受|不能|任意|无权|是否|可能|没有|免除|同等|每人不得|之一|属于|未能|罚|处理决定|不服|不执行|已作|撤销|不予|规定的除外|作出裁定|可不|另行|不适宜|例外|视为|除外|无效|，应|，可(?!以)|，须|并应|，另|，但|，其|，有权|前项|本项|方可|尚未|依照前款|适用前|有下|整改|查处|刑事|依法给予|处分|吊销|行政强制|扣押|调查取证|使其|因为|无正当理由')
def parse(q):
    if not q.endswith('。') or q.count('。')!=1 or not 10<=len(q)<=244 or q.count('可以')!=1:return
    if any(p.search(q) for p in (BLOCK,STOP,BAD,UNSAFE,INVALID)):return
    ctx,act=q[:-1].split('可以')
    if not 3<=len(ctx)<=118 or not 3<=len(act)<=125:return
    if ctx.startswith(('除','不','未','无','并','但','或者','还','也','以及','经上述','在前','有下列','前款','其中','仅','尚未','上述','其余','包括','对前')):return
    if ctx.endswith(('不能','不','未','是否','仅','需','是','不应','有无','无法','不得','并','视为','认为','、','或者','及','和','规定','建议','要求','告知','即可','通知','及其','以','指出','认定','承诺','依法不')):return
    if act.startswith(('不','另外','但','为','属于','免','的','除','将其视','和','及','也','或','，','、','如','以外','没有','有权','有条件','是指')):return
    if act.endswith(('的','时','前','后','后再','，','、','除外','以及','所称','为','方式','条款的','情形','的情形')):return
    if re.search('的，|时，|前，|后，|之日起|经.+后|采用以下|下列|或者不|不适用|；|，未经|，则|，县|，市|，省|，其他|，由|，在|，有关|，经|，并由|即可|还应|须经|，如|另有|进行处理的|不得|，向.*提出申请的',act):return
    if any(s.count('《')!=s.count('》') for s in (ctx,act)):return
    if act.startswith('暂不付表决'):kind='defer'
    elif act.startswith('委托') and len(act)>5:kind='delegate'
    elif act.startswith('会同') and len(act)>5:kind='joint'
    else:
        if act.startswith(('暂不','会同','委托')):return
        kind='ordinary'
    if act.count('，')>3 or ctx.count('，')>5:return
    return MODES[kind],kind,ctx,act
def select(text):
    if '可以' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '可以' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[2]),len('可以'),len(r[3])]]

INTRO='''import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,code,ctx,act=parse(quote)
    assert label==kind
    mode='deferVote' if code=='defer' else code
    ok={'defer':'voteDeferred','delegate':'delegated','joint':'jointRecord','ordinary':'recorded'}[code]
    a,b,c=('wrongRoute' if code==t else ok for t in ('defer','delegate','joint'))
    d=ok if code=='ordinary' else 'pending'
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = success check_{tag}.mode ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_{tag} e = .yes ∧ e.actionRecord check_{tag}.action = .yes) ∧
    (review check_{tag} e = .unused ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_{tag} e, unused_iff check_{tag} e⟩
example : tests check_{tag} =
    [.{ok}, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .{a}, .{b}, .{c}, .{d}] := by rfl'''

"""同一句中标有“或者”的两个分支。保留可能共用的主体、谓词、对象、条件及限定。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK
NAMES={'应当':'duty','必须':'duty','禁止':'ban','不得':'ban','严禁':'ban','可以':'option'}
LABEL={'duty':'义务中的两个备选分支','ban':'禁令中的两个并列分支','option':'可选行为中的两个分支'}
KINDS=set(LABEL.values())
MOD=re.compile('|'.join(NAMES)+'|应由|须经|应予|有权|应在|有义务|不应|应于')
AVOID=re.compile(r'燃气|电路|防护|损坏|破坏|毁坏|毁损|日常监测|安全管理|罚款|给予处分|公安|军事|警戒|消防|治安|技术防范|保安|鉴定|风险|监控|安防|安全检查|检疫|攻击|武器|警|枪|爆|疫|毒|药|临床|医|生物|血液|养殖|检测|检验|手术|救援|危险|暴力|枪|军|动物|作战|应急|战时|处罚|负责追究|追究|吊销|责令|行政强制|没收|处以|不履行|未|无须|不必|无需|违法|视为|但是|免于|不得不|既不|除.*外|免除|若有|不予|不符合|另有规定|情形之一|下列|前款|本条|第二款|前项|前条|；|：|;|:|，但|如有|否则|不属于|不适用|无权|不具备|没有|拒绝|严禁的|禁止的')
def parse(q):
    if q.count('或者')!=1 or q.count('或')!=1 or not q.endswith('。') or q.count('。')!=1 or not 10<=len(q)<=169:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,AVOID)):return
    marks=list(MOD.finditer(q))
    if len(marks)!=1:return
    z=marks[0];op=z.group()
    if op not in NAMES or z.end()>=q.index('或者'):return
    head=q[:z.start()]
    a,b=q[z.end():-1].split('或者')
    if head.endswith(('是否','不','无','未','非','、','的规定','不再','由','仅限','明令','违反','依照','告诉','有无','认为','并非','以上','之日起','关于','要求','告知','规定','不应','按照','说明','注明','张贴','设置','已经','示意')):return
    if op in ('应当','必须','可以','不得') and len(head)<2:return
    if not (2<=len(a)<=72 and 2<=len(b)<=72 and a!=b):return
    if any(re.search('，|,|。|；|：|、$|以及|并且|之一|的除外|另行|并向|同意后|分别|同时|或者|共同|同一|、.*等|相结合|之日|期限|以上|以下|少于|多于|不超过|超过|任一|每人|为准|依法依规|造成|后果|视为|之内|之前|之后|按其|决定是否|有下列|要求.*的|并报|可以|责任|以上|以下|而不|的规定|方可|经.*后|规定的其他',s) or s.startswith(('不','有','为','无','其','是','应','之一','于','和','的','或','及','而','并','、','被','也','再','所','要求','令','责成','必须','经','由','因','委托其','取得其','具有')) or s.endswith(('的','时','其','并','后','前','之','期间','、','内','条件','以外','除外','情形','情况','另','除','除去','如下','以下','等','为','和')) for s in (a,b)):return
    if any(s.count('（')!=s.count('）') or s.count('《')!=s.count('》') for s in (head,a,b)):return
    return LABEL[NAMES[op]],NAMES[op],head,op,a,b
def select(text):
    if '或者' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '或者' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,head,op,a,b=parse(quote)
    assert kind==typ and a!=b
    good,other={'duty':('dutyBranch','dutyGap'),'ban':('prohibitedAct','noProhibitedAct'),'option':('optionUsed','optionUnused')}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", .{mode}, "{a}", "{b}"⟩
theorem rule_{tag} (e : Evidence)
    (hs : e.scope check_{tag}.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_{tag} e = .{good} ↔
      e.branch check_{tag}.left = .yes ∨ e.branch check_{tag}.right = .yes :=
  match_iff check_{tag} e hs hm ht
example : tests check_{tag} =
    [.{good}, .{good}, .{good}, .{good}, .{good}, .{other}, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl'''

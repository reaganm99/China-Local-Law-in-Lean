"""列出“坚持……的原则”等短语中的并列项，分别核实所选分句。"""
import re,json
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
VERBS=['坚持','遵循','遵守','按照','实行','本着','贯彻','遵照']
KINDS={'并列原则分项复核','多项原则分项复核'}
RULE=re.compile(r'([^。；：]{1,172}?)('+'|'.join(VERBS)+r')([^。；，：]{4,132}?)(的?原则)[，。；]')
REJECT=re.compile(r'不应|不再|不得|违反|不能|有违|不符合|未按|未经|以外|另行|没有|不以|无需|排除|拒绝|从其|但|否定|下列|前述|前项|[;:!?]|国防|保密|危险|监控|安全技术|警务|毒|刑事|[（(][一二三四五六七八九十0-9]+[)）]')
UNSPLIT=re.compile('或者|下述|并且|为主.*为辅|相结合|相配合|协同配合的|相统一|相协调|相适应|相衔接|相一致|相融合|等的|、等|并重|有机结合|[《》()（）]|坚持|遵循|遵守|实行|本着|按照|贯彻|遵照|原则|应当|必须|可以|有权|下列|为基础|为前提|为条件|与其|包括')
BAD_ITEM=re.compile(r'^([而的与及并和或、]|以及|又要|等|其他|以及其他)|[的、与和或为等]$|^以$')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q):return
    context,verb,body,tail=m.groups()
    if '、' not in body or UNSPLIT.search(body):return
    if context.endswith(('不','未','不予','又不','有违','不得','如不','应否','是否','为')):return
    if context.count('，')>5 or any(context.count(a)!=context.count(b) for a,b in [('（','）'),('《','》'),('(',')')]):return
    items=body.split('、')
    if not 2<=len(items)<=14 or len(set(items))!=len(items):return
    if not all(2<=len(t)<=24 and not BAD_ITEM.search(t) for t in items):return
    if any(re.search(r'以[一二三四五六七八九十百]|下设|或是|、|^以及|为[其准]|[0-9]',t) for t in items):return
    return ('并列原则分项复核' if len(items)==2 else '多项原则分项复核'),context,verb,tail,items

def select(text):
    if '原则' not in text or '、' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:-1]))+list(map(len,info[-1]))]

INTRO='''import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

'''

def render_clause(tag,kind,quote):
    label,pre,op,end,items=parse(quote)
    assert label==kind
    first,second,*more=items
    rest=json.dumps(more,ensure_ascii=False)
    probe='.unmet, .pending' if more else '.met, .met'
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", "{op}", "{first}", "{second}", {rest}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ confirmed check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, {probe},
     .outside, .pending, .pending, .pending] := by rfl'''

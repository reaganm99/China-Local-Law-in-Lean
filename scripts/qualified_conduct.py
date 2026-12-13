"""按义务词之后的引导词核对限定，保留后文完整语境，不从逗号直接推定并列义务。"""
import re
from item_reviews import SKIP, FILTER, EXTRA, HAZARDS, STOP, BAD, UNSAFE
from concordance import BLOCK
QUALIFIERS={
    'basis':'按照 依照 依据 根据 依法 遵守 符合 依照有关 比照 参照 遵循',
    'principle':'坚持 秉持 贯彻 遵照 践行 落实',
    'means':'通过 采取 采用 运用 利用 以书面 以公开',
    'occasion':'在 于',
    'recipient':'向',
    'target':'对 针对 就 围绕',
    'executor':'由',
    'subjectMatter':'将 把',
    'purpose':'用于 专项用于 专门用于 作为',
    'timing':'及时 立即 按期 按时 定期 每年 事先 提前',
    'joint':'会同 联合 协同 配合 协助',
}
CLASS={t:k for k,v in QUALIFIERS.items() for t in v.split()}
TERMS=tuple(sorted(CLASS,key=lambda s:(-len(s),s)))
NAMES={'basis':'依据或标准','principle':'原则要求','means':'行为方式','occasion':'时间地点或场合',
       'recipient':'接收方','target':'所涉对象','executor':'实施方','subjectMatter':'处置对象',
       'purpose':'用途限定','timing':'时机与频次','joint':'共同参与'}
LABEL={k:'义务限定核对·'+v for k,v in NAMES.items()}
KINDS=set(LABEL.values())
INVALID=re.compile(r'不得|有权|未经|可以|应否|不应|不须|无须|无需|无权|除外|免予|免除|无需|未按|未依|不按|不予|不再|不适用|不履行|另依|由其|跟踪调查|法律责任|责令|追究|以外|正在|未能|如不|尚未|依法处置|须经|必须由其|以上的，可以|是否|按照前项|经查|处罚|诉讼|违法|刑事|处分|调查取证|未明确|从其|本项|对前款|之后再|，应|，并由|，也|，若|，则|，否则|，或者|，分别由|，有关部门|，由|，未经|，不予|，县级|，其他|，各|，本条例|，对其|，而|，又|，市人民|，省人民|另有|前条|继而|，可|方能|方可|即可|还应|并应|未作|未履行|依法认定为|解释为|从其规定|取缔|管制|临床|防疫|病原|操作规程|风控|安保|抗灾|战备|军|动物|杀虫|养殖|饲养|疾病|医疗|免疫|致病|有害生物|安全生产|刑法|治安|案件|监视|毒|医师|监察机关|鉴定|接种|配制|武警|血液|隔离')
WORD=re.compile('应当|必须')
def parse(q):
    if not q.endswith('。') or q.count('。')!=1 or not 10<=len(q)<=228:return
    if any(p.search(q) for p in (BLOCK,STOP,BAD,UNSAFE,INVALID)):return
    ms=list(WORD.finditer(q))
    if len(ms)!=1:return
    m=ms[0];ctx,op,act=q[:m.start()],m[0],q[m.end():-1]
    if not 3<=len(ctx)<=105 or not 4<=len(act)<=128:return
    if ctx.startswith(('除','未','不','无','引用','附','前款','上述','非','由其','而','其余','其中','或者','以及','且','也','并','还','但','若非','所谓','属于','仅','违反','以下','下列','前述','是指')):return
    if ctx.endswith(('不','无','未','没有','尚未','以及','及','或','是否','和','或者','包括','无法','不应','有无','，如','建议','应当','仅','需要','决定','认为','规定的','说明','提出','要求','能否','是','认为其','称','告知','、')):return
    if re.search('时，|后，|前，|的，|，由|之日，|条件下，|情况下，|适用前|另行规定|之一|必要时|需要时|视为|按照规定的，',act):return
    if act.endswith(('的','前','后','时','的情形','之日起','以内','以上','以下','、','，','为','以及','作为','之内','时候','条件下')):return
    if act.count('，')>4 or ctx.count('，')>4 or any(s.count('《')!=s.count('》') for s in [ctx,act]):return
    if act.startswith(('对于','对此','正在','将要','对照','对接','对外','对内','对口','对待','对其进行的','把握','把好','在于','对等','对症','通过的','由此','由于','在册','在职','在校','在岗','在编','及时性','就地','就近','就医','就是','就学','就业','就此','每年度的','采取的','立即性','坚持的','由下','向上发展','向下延伸','依照其规定','根据前','根据上','按照上','按照本条前','作为本条例','坚持不')):return
    term=next((t for t in TERMS if act.startswith(t)),None)
    if not term or len(act)-len(term)<2:return
    mode=CLASS[term]
    if mode=='occasion' and not re.search(r'内|前|后|时|中|期间|范围|上|场所|地|日|年|月|区|会议|网站|平台|处|位置|区域|地方|所在|报刊|本市|县|乡|人民政府',act):return
    if mode=='executor' and '由' in act[1:]:return
    if mode=='recipient' and act[1:2] in '性外内':return
    if mode in ('target','recipient','executor','subjectMatter') and len(act)<6:return
    return LABEL[mode],mode,ctx,op,term,act[len(term):]
def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not WORD.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]

INTRO='''import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,mode,ctx,op,term,tail=parse(quote)
    assert label==kind
    probes=', '.join('.matched' if t==mode else '.pending' for t in QUALIFIERS)
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx+op}", .{mode}, "{term+tail}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .matched ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      e.action check_{tag}.conduct = .yes ∧ e.qualification check_{tag}.aspect check_{tag}.conduct = .yes) ∧
    (review check_{tag} e = .wrongQualification ↔
      e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      e.action check_{tag}.conduct = .yes ∧ e.qualification check_{tag}.aspect check_{tag}.conduct = .no) :=
  outcomes check_{tag} e
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     {probes}] := by rfl'''

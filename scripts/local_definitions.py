"""本地用语和定义描述的一致性。按原有次序完整保留释义，不拆开定语中的列举。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

KINDS={'本法规术语与完整定义的双向比对'}
PAIR=re.compile(r'(本(?:条例|办法|实施办法|规定|规则|细则|实施细则|决定|自治条例|单行条例|法规|章|条|款)(?:中)?所称的?)([^，。；：:;,]{2,46}?)(，是指|是指|，指|,是指|,指)([^。；：;:]{3,300})。')
DROP=re.compile(r'另有规定|依照前|依照本|以下称|下列|参照|简称|前款|前项|本条第|另行|视为|不适用|除外|不包括|不属于|等情形之一|不得|不含|但|本条例所称.*是指.*是指|在本条例施行前|应当|必须|解释权|作出规定|属于本条例|按照本|另有约定|不在此限|不计入|另有解释|另作规定|为本条例|不在本|不视为|不认定|下称|以下简称|战备|民兵|战时|军事|防空|爆炸|特种设备|侦察|安检|保卫|医疗|公安|畜禽|农业技术|种植技术|动物|临床|生物|酿造|养殖|物种|病虫|病原|遗传|疫|警|枪|战斗|制毒|弹药|抢险|应急|国防|防卫|犯罪|检测|菌|治疗|消毒|反恐|武装|技术防范|突发事件|网络安全')
def parse(q):
    if re.search('机场|无线电|导航|试验技术|化学|矿井|野生|种子|辅警|警务|民警|畜禽|生物|危化|有害|安全防范|处置技术|防卫|武装|军民|卫星|作战|应急|病虫|测控|信号干扰|暴力|威胁|军人|航天|部队|通讯设备|检测设备',q):return
    m=PAIR.fullmatch(q)
    if not m or any(p.search(q) for p in (SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE,DROP)):return
    prefix,term,link,meaning=m.groups()
    if term==meaning or '所称' in meaning or '是指' in meaning or '是指' in term:return
    if term.startswith(('以下','的','下','各类下','有关下','，','与','包括','是指','或','和','但','指的是')) or term.endswith(('、','和','或','及','的','等','以及','与','；')):return
    if any(c in term for c in '、；／/') or any(w in term for w in ['或者','以及','是指','分别','指的','和其他','又称']):return
    if meaning.startswith(('、','前款','第二款','除','，','为下','由有关','以下情形','以及','或者','《本条例','上款')):return
    if meaning.endswith(('下列','以下','有','、','和','或','及','以及','但是','其中','，','即','，等','除外')):return
    if any(s.count(a)!=s.count(b) for s in (term,meaning) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    return '本法规术语与完整定义的双向比对',prefix,term,link,meaning
def select(text):
    if '所称' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not x.endswith('。') or len(x)>1050 or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    if re.search('不包括|另有规定|除外|不适用|但不|例外|不含|不属于',x):return
    for s in x[:-1].split('。'):
        q=s+'。'
        if '所称' not in q or x.count(q)!=1:continue
        r=parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

'''

def render_clause(tag,kind,quote):
    typ,prefix,term,link,meaning=parse(quote)
    assert kind==typ and prefix+term+link+meaning+'。'==quote
    return f'''def check_{tag} : Rule :=
  ⟨"{term}", "{meaning}"⟩
theorem rule_{tag} (e : Review) :
    assess check_{tag} e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_{tag}.term = .yes ∧
      ((e.description check_{tag}.meaning = .yes ∧ e.usage check_{tag}.term = .no) ∨
       (e.description check_{tag}.meaning = .no ∧ e.usage check_{tag}.term = .yes)) :=
  conflict_iff check_{tag} e
example : tests check_{tag} =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl'''

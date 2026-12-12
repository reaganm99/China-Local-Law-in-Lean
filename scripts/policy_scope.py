"""核对鼓励、支持、引导、倡导的组合及所涉事项和条件。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID
from branches import EXTRA
from restrictions import BLOCK
from directions import POLICY,GUARD,BAD,BAD_START

KIND={'none':'政策表述与事项','qualification':'政策表述与资格','method':'政策表述与方式'}
KINDS=set(KIND.values())
TERMS={'鼓励':'encourage','支持':'support','引导':'guide','倡导':'advocate'}
TERM='(?:'+'|'.join(TERMS)+')'
RULE=re.compile(r'('+POLICY+r')?('+TERM+r'(?:(?:和|、|并)?'+TERM+r'){0,2})([^。；：！？]{6,140})[。；]')
HARM=re.compile('另有|涉及国家秘密|警务|安保|防范设施|治安防控|军事|国防|病媒|农作物新品种|细胞|保密|有害生物|病原|药物|消毒|防疫|防治技术|培育品种|技术防范|安防|改良品种|安检|网络攻击|培养技术|保卫设施|爆破|防范系统|安全防护|反恐|遗传资源|国境|种子生产')
METHOD=re.compile(r'^((?:通过|以)[^，；。]{2,50}(?:方式|途径|形式|渠道|手段))，')
ODD=re.compile(r'有权|无须|经批准|予以|享受|应予|补贴标准|给予奖励|给予补助|获得奖励|应由|免收|免征|自愿的|上述|前述|不得|下列|可以|不予|另行|申请人应|必须|有下列|例外|但[是，]|方可|前款|不受|按照前|规定的其他|本款|本条|^由|^和|^向其|^通过其|^为其|^直接|^并|^，|^的|^基金|^对象|^方式|^力度|^资金|^范围|^，|，$|、$|的$|和$|，并由|，由其|，否则|需要的|审批的|为主的|情形之一|依照本|可予|具有下列')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q) or HARM.search(q):
        return
    lead,words,body=m.groups('')
    terms=re.findall(TERM,words)
    if len(set(terms))!=len(terms) or any(t in body for t in TERMS):
        return
    if BAD_START.match(body) or BAD.search(body) or STOP.search(body) or ODD.search(body):
        return
    if body.count('，')>4 or '，，' in body or '、，' in body:
        return
    guard=GUARD.match(body)
    method=METHOD.match(body)
    form='qualification' if guard else 'method' if method else 'none'
    marker=guard[0] if guard else method[1] if method else ''
    matter=body[len(marker)+(form=='method'):]
    if re.search('(?:的方式|等方式|的形式|等形式|等渠道|的途径|等途径).{2,}',marker) or len(matter)<5 or matter.startswith(('、','，','或者','以及','和','及','帮助其','等')) or re.search('符合条件的|有条件的|具备条件的',matter):
        return
    if any(s.count(i)!=s.count(j) for s in (marker,matter) for i,j in [('（','）'),('《','》'),('(',')')]):
        return
    return KIND[form],lead,words,terms,form,marker,matter

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not any(t in x for t in TERMS) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,BLOCK,HARM)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        data=parse(q)
        if data and x.count(q)==1:
            label,lead,words,terms,form,marker,matter=data
            return [label,q,[len(lead),len(words),len(terms),len(marker),len(matter)]]

INTRO = '''import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

'''


def render_clause(tag,kind,quote):
    label,lead,words,terms,form,marker,matter=parse(quote)
    mentions=', '.join('.'+TERMS[t] for t in terms)
    limit='.'+form+(f' "{marker}"' if marker else '')
    flags=', '.join('.matchesText' if t in terms else '.notStated' for t in TERMS)
    extra=', '.join('.outside' if form==f else '.matchesText' for f in ('qualification','method'))
    last='.matchesText' if form=='none' else '.pending'
    return f'''def check_{tag} : Rule := ⟨"{lead}", [{mentions}], {limit}, "{matter}"⟩
theorem rule_{tag} (e : Evidence) (cs : List Claim) :
    review check_{tag} e cs = .matchesText ↔ applies check_{tag} e cs :=
  matches_iff check_{tag} e cs
example : tests check_{tag} =
    [{flags}, .matchesText, .notStated, .notStated,
     {extra}, {last}, .pending, .outside, .outside] := by rfl'''

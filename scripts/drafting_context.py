"""分开核对目的、具名依据、概括依据与地方实际，不判断法规效力。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP,LOCAL
from occasion_rules import RISK

KINDS={'制定目的与具名依据核对','制定目的与概括依据核对','制定目的与混合依据核对'}
FIRST=re.compile(r'(为了|为)([^。；：]{4,220}?)，(根据|依照|依据|按照)([^，。；：]{2,255})，(结合[^，。；]{1,20}实际(?:情况)?)，制定本(条例|办法|规定|规则|细则|实施办法|实施细则)。')
NAMES=re.compile('《([^《》]+)》')
def parse(q):
    m=FIRST.fullmatch(q)
    if not m or STOP.search(q) or RISK.search(q):return
    intro,aim,word,ground,local,doc=m.groups()
    if not LOCAL.fullmatch(local) or not re.search('市|区|省|县|州|本地|本地[区方]|当地|特区|本行政区域',local):return
    if re.search('根据|依据|为此|结合|为了|下列|制定本|按照|有关规定|不得|应当|《|》|落实.*规定|依照|必须|禁止|本条例|本办法|；|[的、，和或及将与]$',aim):return
    if any(aim.count(a)!=aim.count(b) for a,b in [('（','）'),('(',')'),('〈','〉')]):return
    if re.search('根据|依据|结合|参照|按照|依照|除外|另有|应当|除非|或者|本条例|制定|第[一二三四五六七八九十0-9]+条',ground):return
    names=NAMES.findall(ground)
    if len(names)!=len(set(names)) or len(names)>7 or any(len(name)<4 or not name.endswith(('法','条例','办法','规定','决定','规则','法典','意见','细则','决议','解释','章程','通则','准则')) for name in names):return
    fragments=NAMES.split(ground)[::2]
    if not names and not re.fullmatch('(?:国家|相关|有关|国家有关|有关的|国家和省有关|国家相关|有关的国家|国家和自治区有关|现行|有关地方性|国家及省有关|我国|我国有关)?(?:法律|行政法规|法律法规|法规|法律和法规|法律、法规|法律、行政法规|法律和行政法规|法律、法规、规章|法律、行政法规和地方性法规|法律、法规和规章)(?:的规定|等规定|的有关规定|有关规定|规定)?',ground):return
    if names and (fragments[0] or any(s not in ('','、','和','以及','及','与','等和') for s in fragments[1:-1])):return
    suffix=fragments[-1]
    if names and not re.fullmatch('(?:等|以及|及|和|与|、|等有关|和其他|以及其他|等相关|及其他|和有关|及有关|及相关|以及有关)?(?:法律、法规|法律法规|法律、行政法规|法律、法规、规章|法律、行政法规和地方性法规|法律和行政法规|法律和法规|法律、法规和规章|法律|法规|行政法规|有关法律、法规|其他法律、法规|相关法律、法规)?(?:的规定|等规定|的有关规定|有关规定|规定)?',suffix):return
    if names and suffix in ('以及','及','与','和','、'):return
    extra=not names or suffix not in ('','的规定','的有关规定','规定','有关规定')
    kind='制定目的与'+('混合' if names and extra else '具名' if names else '概括')+'依据核对'
    return kind,intro,aim,word,ground,local,doc,names,suffix if extra else ''

def select(text):
    if not text.startswith('第一条　') or '制定本' not in text:return
    q=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if any(p.search(q) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    info=parse(q)
    if not info:return
    kind,*fields,names,extra=info
    return [kind,q,[*map(len,fields),len(names),*map(len,names),len(extra)]]

INTRO='''import LocalLaw.DraftingContext

/- 按地方性法规的制定条款核对目的、各具名依据、概括引述和地方实际。
同一名称的版本、地方范围及目的是否得到说明须另行核实。引述不表示效力判断。
此处仅核对本条的制定背景，不对引述的其他法律建模。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DraftingContext
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,_,aim,_,_,local,_,names,extra=parse(quote)
    assert label==kind
    titles=', '.join('"'+x+'"' for x in names)
    general='some "'+extra+'"' if extra else 'none'
    by_name='.mismatch, .pending' if names else '.consistent, .consistent'
    by_extra='.mismatch, .pending' if extra else '.consistent, .consistent'
    return f'''def check_{tag} : Rule :=
  ⟨"{aim}", [{titles}], {general}, "{local}"⟩
theorem rule_{tag} (e : Point → Fact) :
    review check_{tag} e = .consistent ↔
    e (.aim check_{tag}.purpose) = .yes ∧ e (.localFacts check_{tag}.locality) = .yes ∧
    (∀ s ∈ check_{tag}.named, e (.title s) = .yes) ∧
    (∀ s ∈ check_{tag}.general, e (.general s) = .yes) :=
  consistent_iff check_{tag} e
example : tests check_{tag} =
    [.consistent, .pending, .mismatch, .mismatch, .pending, .mismatch,
     {by_name}, {by_extra}] := by rfl'''

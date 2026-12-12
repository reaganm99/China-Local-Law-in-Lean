"""识别明确转致用语及构成犯罪时的责任分支。只记录本地条文写明的指向。"""
import re
from conditional import FILTER,SKIP
from branches import EXTRA

KINDS={'刑事责任分支','司法机关追究分支','法律法规转致','法律行政法规转致','法律转致'}
CRIME=re.compile(r'((?:违反本(?:条例|规定|办法)规定(?:的行为)?，)?)(构成犯罪的)，(由司法机关)?依法追究(?:其)?刑事责任[。；]')
OTHER=re.compile(r'((?:对?违反本(?:条例|规定|办法)(?:规定)?的(?:其他)?行为，|违反本(?:条例|规定|办法)规定，)?)(法律、行政法规|法律、法规|法律)((?:已经有|已有|另有|有)(?:法律责任|行政处罚|处罚|责任|具体|相应处罚|相应)?规定的)，从其规定[。；]')
BLOCK=re.compile(r'另有约定|除外|不适用|另有明确|特殊规定|除非|但书|但是|有下列情形之一的除外|认定为不|依照前|本款除|[“”"\\#*<>…]|除本|免于追究|免予追究|除法律|危险操作|兵役|警械|安防|侦查|强制传唤')
def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('构成犯罪' in x or '从其规定' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,BLOCK)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1:
            continue
        c=CRIME.fullmatch(q)
        if c:
            return ['司法机关追究分支' if c[3] else '刑事责任分支',q,[len(c[1]),len(c[2]),len(c[3] or '')]]
        m=OTHER.fullmatch(q)
        if m:
            return [{'法律':'法律转致','法律、法规':'法律法规转致','法律、行政法规':'法律行政法规转致'}[m[2]],q,[len(t) for t in m.groups()]]

INTRO = '''import LocalLaw.Referrals

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

'''
TARGETS={'刑事责任分支':('criminal','criminal'), '司法机关追究分支':('judicial','judicial'),
         '法律转致':('statutes','follow'), '法律行政法规转致':('administrative','follow'),
         '法律法规转致':('regulations','follow')}


def render_clause(tag,kind,quote):
    target,result=TARGETS[kind]
    premise=quote.rsplit('，',1)[0]
    outcomes=['outside']*4
    if result=='follow':
        n={'statutes':1,'administrative':2,'regulations':3}[target]
        outcomes[1:1+n]=['follow']*n
    else:
        outcomes[0]=result
    cases=', '.join('.'+t for t in outcomes)
    return f'''def check_{tag} : Rule := ⟨"{tag}", .{target}, "{premise}"⟩
theorem rule_{tag} (x : Evidence) :
    review check_{tag} x = .{result} ↔ supported check_{tag} x :=
  supported_iff check_{tag} x
example : tests check_{tag} =
    [{cases}, .pending, .pending, .outside, .outside] := by rfl'''

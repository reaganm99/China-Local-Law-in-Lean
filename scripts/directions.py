"""对照鼓励、支持和同时明示两者的原句，核对引文能支持哪一种表述。"""
import re
from conditional import (SKIP, FILTER, STOP, AVOID)
from branches import EXTRA
from restrictions import BLOCK

KINDS={'鼓励事项','支持事项','鼓励与支持事项'}
JOINT=('鼓励和支持','鼓励、支持','鼓励并支持','支持和鼓励','支持、鼓励','鼓励支持')
POLICY=r'本(?:市|省|自治区|州|县|自治州|行政区域|特区)|自治州|自治区|各级人民政府|县级以上(?:地方)?人民政府|市人民政府|省人民政府'
RULE=re.compile(r'('+POLICY+r')?('+'|'.join(JOINT)+r'|鼓励|支持)([^。；：，！？]{6,96})[。；]')
GUARD=re.compile(r'^(有条件的|符合条件的|具备条件的|符合规定条件的|具备相应条件的)')
BAD=re.compile(r'支持|鼓励|有权|按照前|情形之一|予以奖励|不得|应予|应由|必须|可按|免予|根据需要|从其规定|加强对|前述|规定的除外|补助标准|视情|另行规定|例外|方可|本款|其他情形|以外|当事人同意|前款|下列|其中|不予|是否|本条|公民有|规定的其他|[“”"\\#*<>]|基因|菌|药品|医疗技术|细胞|中药材|农药|种质|农作物品种|繁殖|检验技术|医疗器械|动物实验|生物|疫苗|安全防范|技术防范|军事|网络安全|涉密|化学品|种植技术|育种|培育新品种|病原')
BAD_START=re.compile('^(?:和|、|与|的|等|及|或|并|以外|还有|予以|另|政策|力度|方式|对象|措施|经费|体系|机制|范围|上级|指导和|引导和|引导、|协助、|倡导和|保障和|对其|其|上述|该|有条件下|有条件但|有条件时|有条件和|符合条件且|通过其|其余)')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or BLOCK.search(q):
        return
    source,verb,body=m.groups('')
    if BAD.search(body) or STOP.search(body) or BAD_START.search(body):
        return
    if any(body.count(a)!=body.count(b) for a,b in [('（','）'),('《','》'),('(',')')]):
        return
    cond=GUARD.match(body)
    marker=cond[0] if cond else ''
    matter=body[len(marker):]
    if len(matter)<6 or '符合条件的' in matter or '有条件的' in matter or matter.endswith(('的','和','以及','为','或','期间')):
        return
    category={'鼓励':'鼓励事项','支持':'支持事项'}.get(verb,'鼓励与支持事项')
    return category,source,verb,marker,matter

def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if not ('鼓励' in x or '支持' in x) or len(x)>1050 or not x.endswith('。'):
        return
    if any(w in x for w in ('/-','-/','http','```','\ufffd')) or any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,BLOCK)):
        return
    for q in re.findall(r'[^。；]+[。；]',x):
        data=parse(q)
        if data and x.count(q)==1:
            label,source,verb,cond,matter=data
            return [label,q,[len(source),len(verb),len(cond),len(matter)]]

INTRO = '''import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

'''
TYPES={'鼓励事项':('encourage','encouraged'), '支持事项':('support','supported'),
       '鼓励与支持事项':('both','both')}


def render_clause(tag,kind,quote):
    label,source,verb,cond,matter=parse(quote)
    mode,claim=TYPES[label]
    marker=f'some "{cond}"' if cond else 'none'
    first=', '.join('.matchesText' if mode=='both' or claim==x else '.notStated'
                    for x in ('encouraged','supported','both'))
    mid='.outside, .pending' if cond else '.matchesText, .matchesText'
    return f'''def check_{tag} : Rule := ⟨.{mode}, "{source}", {marker}, "{matter}"⟩
theorem rule_{tag} (e : Evidence) (c : Claim) :
    review check_{tag} e c = .matchesText ↔ applies check_{tag} e c :=
  matches_iff check_{tag} e c
example : tests check_{tag} .{claim} =
    [{first}, .notStated, .notStated, {mid},
     .pending, .pending, .outside, .outside] := by rfl'''

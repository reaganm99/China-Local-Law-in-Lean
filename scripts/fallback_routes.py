"""对于违反地方规定的行为，区分已有其他责任规定、明文补充适用及未明列的情形。"""
import re
from cited_triggers import SKIP,FILTER,EXTRA,HAZARDS,STOP,OMIT
BLOCK=re.compile(OMIT.pattern.replace('；;','')+'|未构成|不承担|优先|但|免除|视为|从重|从轻|其他处理|涉嫌|违反本法|违法所得|另行规定|不再|行政强制|不适用|追究刑事|刑事|治安|药品|行政处分|强制隔离|不予|未满|前款|前项|生物|安防|技术防范|消防|暴力|军事|防空|公共安全')
KINDS={'有外部责任规定时转引','转引和本地补充规定'}
PAT=re.compile(r'(违反本(?:条例|办法|规定|规则|细则)(?:规定的其他行为|规定的其它行为|规定的行为|其他规定的|其他规定|规定的|规定|的行为|的其他行为|的|有关规定的行为|有关规定的)?)，([^，；。]{2,132}?)(另有[^，；。]{0,17}|已经[^，；。]{0,20}|已有[^，；。]{0,19}|已作[^，；。]{0,19}|已规定[^，；。]{0,16}|有(?!关|效)[^，；。]{0,15}规定|作出[^，；。]{0,15}规定)(的)，([^，；。]{3,55})(?:；([^，；。]{2,50}未[^，；。]{1,22}的)，([^，；。]{3,41}))?。')
LEGAL=re.compile('法律|法规|规章|规定|条例|办法|《')
ROUTE=re.compile(r'^(?:从其规定|适用其规定|依其规定|按照|依据|按|依照|从其|依其|执行|适用|按其)')
END=re.compile('规定|规定执行|规定处理|执行|处理|规定处罚|处罚|罚则|追究法律责任|规定办理|办理|为准|适用|规定适用|规定予以处罚|予以行政处罚|追究其法律责任|予以处理|规定实施处罚|规定进行处罚')
def parse(q):
    if not q.endswith('。') or not 16<=len(q)<=235 or any(p.search(q) for p in (STOP,BLOCK)):return
    z=PAT.fullmatch(q)
    if not z:return
    pre,authority,condition,d,route,absent,local=z.groups()
    if not LEGAL.search(authority) or not LEGAL.search(authority+condition):return
    if re.search('已|违反|予以|造成|未|没有|罚款|主管部门|责令|机构|责任人|后果|主管机关|应当|依法|确需|必须|不予|尚|仍|行政部门|执行|没有规定|依法办理',authority):return
    if not re.search('法律|法规|规章|》|国家|地方性法规',authority):return
    if not re.search('规定|责任|处罚|罚则',condition) or authority.endswith(('和','、','以及','等其他','以及其他','及其他','与')):return
    if not ROUTE.match(route) or not END.search(route) or re.search('可以|不得|另|没有|未|不予|本条例|尚未|责令|主管部门|严重|造成|构成|从轻',route):return
    if any(s.count('《')!=s.count('》') for s in [authority,condition,route]):return
    if absent:
        if not (absent.startswith(authority) or absent.startswith('尚未') or absent.startswith('未')):return
        if not re.search('未.*(?:规定|处罚|责任)',absent):return
        if not re.fullmatch('(?:依照|适用|按照|按|依据|依|执行)本(?:条例|办法|规定|细则)(?:的)?(?:有关)?(?:规定)?(?:执行|处理|处罚|予以处罚|追究法律责任|予以处理|办理)?',local):return
    return ('转引和本地补充规定' if absent else '有外部责任规定时转引'),pre,authority,condition+d,route,absent or '',local or ''
def select(text):
    if '违反本' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not s.startswith('违反本'):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.FallbackRoutes

/- 原文如有转引，先核对行为与适用范围，再查所指依据是否已为同一行为规定相应责任。
依据待核时不能转入补充分支。仅在原文明列且额外前提成立时，才选用本地补充规定。
此处不判断当前效力，不认定违法或计算处罚。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FallbackRoutes
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,pre,src,cond,route,missing,local=parse(quote)
    assert kind==typ
    alt=f'some ("{missing}", "{local}")' if missing else 'none'
    a,b,c=('localApplied','notMet','pending') if missing else ('unspecified',)*3
    return f'''def check_{tag} : Rule :=
  ⟨"{pre}", "{src}", "{cond}", "{route}", {alt}⟩
theorem rule_{tag} (e : Evidence) (action : String) :
    (review check_{tag} e = .refer check_{tag}.referral ↔
      ready check_{tag} e ∧ e.provision check_{tag}.sources check_{tag}.criterion = .yes) ∧
    (review check_{tag} e = .applyLocal action ↔ ready check_{tag} e ∧
      e.provision check_{tag}.sources check_{tag}.criterion = .no ∧
      ∃ c, check_{tag}.fallback = some (c, action) ∧ e.localCondition c = .yes) :=
  outcomes check_{tag} e action
example : tests check_{tag} =
    [.outside, .pending, .noBreach, .pending, .different, .pending,
     .referred, .referred, .pending, .{a}, .{b}, .{c}] := by rfl'''

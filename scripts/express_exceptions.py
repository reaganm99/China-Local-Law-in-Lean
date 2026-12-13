"""只核对带有明示除外分句的义务、禁止与选择。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from stated_aims import STOP
from occasion_rules import RISK

LEXICAL=re.compile(BAD.pattern.replace('除外|另有|','').replace('|但是|','|'))
MODE={'不得':'ban','禁止':'ban','严禁':'ban','应当':'duty','必须':'duty','可以':'option'}
SUFFIX=re.compile('([^；。：]{0,89}?)(不得|禁止|严禁|应当|必须|可以)([^；。：]{2,139}?)([，。；](?:但是，?|但，?)?)([^；。:：]{2,83})除外[。；]')
PREFIX=re.compile('(除)([^，。；：]{3,63}?)(以外|之外|外)，([^；。:：]{0,86}?)(不得|禁止|严禁|应当|必须|可以)([^；。:：]{2,117})[。；]')
LABEL={'ban':'禁止事项明示除外核对','duty':'义务事项明示除外核对','option':'可选事项明示除外核对'}
KINDS=set(LABEL.values())
AVOID=re.compile('应当|不得|禁止|严禁|有权|可以|必须|否则|除外|尚未|所称|下列|规定如下|另行|另有规定的除外|但是|例外|除非|之一|无须|未经|不属于|免除|不予|不适用|免予|除.+外|不受|不可以|鼓励|建议|保证|确保|督促|督办|是否|允许|违反|执法|不再|不必|有义务|责成|要求其|上述|不宜|免于|现有|本款|上一款|前款|本项|以下|第[一二三四五六七八九十百0-9]+款|不另|以外的|按照下列|下述|此限|限于|参照|批复|从其|有下列')
def parse(q):
    m=PREFIX.fullmatch(q)
    if m:
        intro,exc,suffix,lead,mode,act=m.groups()
        position='front'
        if exc.startswith(('了','去','因','本','有关','按照','依照','在')) and '另有' not in exc:return
        if not exc.endswith(('的','另有规定','另有约定','情形','情况','事项','单位','人员','车辆','需求','需要','要求','条件','规定','约定','范围','场所','活动','用途','目的','项目')):return
    else:
        m=SUFFIX.fullmatch(q)
        if not m:return
        lead,mode,act,intro,exc=m.groups()
        suffix='除外'
        position='back'
        if intro=='，' or '，' in exc or '但' in exc or exc.startswith(('和','以及','或者','或','并','，','的')):return
        if '，' in act and not '但' in intro:return
        if intro in ('。','；') and re.search('^(还有|尽管|即使|凡|对|可|其|而|其他|因而|并且|且|本款|本条|特殊规定|同时|其他情形)',exc):return
    if any(p.search(q) for p in (STOP,RISK)):return
    if any(AVOID.search(v) for v in (lead,act,exc)):return
    if re.search(r'^(?:但|或者|关于|其中|另|除|释义|本条例规定|有|对违反|依照上款|以及|前项|按照本款|（[一二三四五六七八九十]+）)|[和及、或须应向对与可以未不为由按依将并争是]$|规定的|责令|提出|审批|通知|知道|告知|指导|认为|要求|批准后|有以下|除.*外',lead):return
    if re.search('^(?:不受|不再|违反|和|或者|除|、|以下|之一|有以下|按照下列|依法追究|其它|其他|未经|无权)|[，、则的按须并向与和或及为]$|另有|他人要求|经同意|后方可|此外|除|但是|不宜|应由|不得|不应|作出如下|另行规定|有下列',act):return
    if '但' in act or '，' in act or '除' in exc or '以外' in exc or '其他条件' in exc:return
    if len(act)<4 or len(exc)<3:return
    if any(v.count(a)!=v.count(b) for v in (lead,act,exc) for a,b in [('（','）'),('(',')'),('《','》')]):return
    return LABEL[MODE[mode]],position,lead,mode,act,intro,exc,suffix

def select(text):
    if '除' not in text or '外' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS,LEXICAL)):return
    parts=re.findall('[^；。]+[；。]',x)
    for j,first in enumerate(parts):
        for q in [first]+([first+parts[j+1]] if j+1<len(parts) else []):
            info=parse(q)
            if info and x.count(q)==1:return [info[0],q,[int(info[1]=='front'),*map(len,info[2:])]]

INTRO='''import LocalLaw.ExpressExceptions

/- 明列例外优先于本分句通常结论。外部须先核准主体、前提、其余分句和完整行为。
例外的适用须独立取证。未能排除例外时保留待核，命中例外不推出相反义务。
仅核对一次具体行为。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressExceptions

'''

def render_clause(tag,kind,quote):
    label,_,lead,modal,act,_,exc,_=parse(quote)
    assert label==kind
    mode=MODE[modal]
    a,b={'ban':('prohibited','clear'),'duty':('fulfilled','missing'),'option':('chosen','unused')}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", .{mode}, "{act}", "{exc}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .exceptionApplies ↔
     e.scope = .yes ∧ e.excepted check_{tag}.exception = .yes) ∧
    (review check_{tag} e = ordinary check_{tag}.mode .yes ↔
     e.scope = .yes ∧ e.excepted check_{tag}.exception = .no ∧ e.happened check_{tag}.action = .yes) :=
  ⟨exception_iff check_{tag} e, main_iff check_{tag} e⟩
example : tests check_{tag} =
    [.outside, .pending, .exceptionApplies, .exceptionApplies, .exceptionApplies,
     .pending, .pending, .pending, .{a}, .{b}, .pending] := by rfl'''

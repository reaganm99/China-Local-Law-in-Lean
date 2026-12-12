"""区分表彰奖励的适用对象、所需成绩与明列的形式。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID

WORDS={'表彰':'praise','奖励':'reward','表彰和奖励':'both','表彰并奖励':'both','表彰及奖励':'both',
       '表彰或者奖励':'either','表彰或奖励':'either','表彰、奖励':'listed','表彰奖励':'combined'}
KINDS={k+'适用对象核对' for k in WORDS}
RULE=re.compile(r'([^。；：]{0,74}?对)([^。；：]{2,98}?(?:贡献|成绩|成效|成果|表现|业绩|事迹|成就|贡献突出|成绩突出|成效显著|成绩显著|表现突出|表现优秀|成绩优异)的)(单位和个人|个人和单位|单位、个人|单位或者个人|单位或个人|单位及个人|单位|个人)([^。；：]{0,80}?)(给予|予以)('+'|'.join(WORDS)+r')[。；]')
REJECT=re.compile('不予|不再|没有|未能|未作|不应|不得|应否|不对|拒绝|不符合|未予|撤销|禁止|下列|取消|认定为|授予|处分|徇私|违法|虚假|犯罪|前述|第.+条|处罚|未取得|酌情|的除外|未获得|不得以|但|另有|[;:!?]')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q):return
    lead,performance,people,context,action,kind=m.groups()
    if q.count('对')!=1 or ('表彰' in lead+performance+context) or ('奖励' in lead+performance+context):return
    if context and not context.startswith(('，','应当','由','按照','按','可以','根据','依照','依法','直接','分别','及时','可','应')):return
    if any(t.count(a)!=t.count(b) for t in (lead,performance,context) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return kind+'适用对象核对',lead,performance,people,context,action,kind

def select(text):
    if '奖励' not in text and '表彰' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

'''

def render_clause(tag,kind,quote):
    label,lead,performance,people,context,action,w=parse(quote)
    assert label==kind
    form=WORDS[w]
    a='个人' in people
    b='单位' in people
    first=form if a else 'otherRecipient'
    second=form if b else 'otherRecipient'
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", "{performance}", {str(a).lower()}, {str(b).lower()}, "{context+action}", .{form}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .{form} ↔ ready check_{tag} e :=
  ready_iff check_{tag} e
example : tests check_{tag} =
    [.{first}, .{second}, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl'''

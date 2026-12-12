"""核对明列的书面程序。书面形式、行为完成与说明理由分别取证。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
ACTIONS={'提出':'submit','通知':'notify','告知':'inform','答复':'reply','报告':'report','回复':'respond','说明':'explain',
         '征求':'solicit','申请':'request','反馈':'convey'}
KINDS={'书面办理要求核对','书面可选程序核对'}
RULE=re.compile(r'([^。；：]{1,110}?)(应当|必须|可以)([^。；：]{0,65}?)(以书面形式|书面)('+'|'.join(ACTIONS)+r')([^，。；：]{0,73}?)(，?并说明理由|，?并告知理由|，?并说明原因|，说明理由|，说明原因)?[。；]')
REJECT=re.compile('不予以书面|拒绝|不需要|另有|免于|未按|不得|不再|不应当|不可以|没有|不依法|下列|前项|或者|口头|书面或者|另行|以外|书面的|书面以及|书面或|是否|附有|前述|不以|但|无需|不予追究|匿名|保密|监督技术|警务|侦查|罪|监控|涉密|应急处置|[;:!?]')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or q.count('书面')!=1 or REJECT.search(q):return
    lead,op,context,style,action,tail,reason=m.groups('')
    if len(re.findall('应当|必须|可以|有权|禁止',q))!=1:return
    if context and (re.search('作出.+?的|请求|要求|签订|负责|组织开展|附具|向其出具|经由|或者|其余|批准|报送|提交|附上|出具|收到|接收|发送|出示|递交|作出|送达|载明|书写|交付|办理|提供|交给|作[出为]|以$|由$|和$|及$|的$|、$',context) or '，' in context):return
    if context and not context.startswith(('在','自','于','及时','向','将','就','依法','按','通过','直接','分别','一并','以','事先','提前','先','根据','依照','对','由','并','经','采用')):return
    if re.search('^的|^书|^和|^及|^或者|^并|^材料|^文件|^情况的|^等|^后|要求.+?的$|的$|前$|时$|期间$|[与和及、]$|的除外|另行规定|并由|并告知|并说明',tail):return
    if not tail and not context and action not in ('提出','报告','答复','申请','说明'):return
    if any(t.count(a)!=t.count(b) for t in (lead,context,tail) for a,b in [('（','）'),('《','》'),('(',')')]):return
    return ('书面可选程序核对' if op=='可以' else '书面办理要求核对'),lead,op,context,style,action,tail,reason

def select(text):
    if '书面' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.WrittenSteps

/- 核对书面步骤，明示“并说明理由”等要求时另核说明情况。“可以”仅核对选定的程序。
主体、对象、期限、例外及电子形式等效力由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.WrittenSteps

'''

def render_clause(tag,kind,quote):
    label,lead,op,context,style,action,tail,reason=parse(quote)
    assert label==kind
    opt=op=='可以'
    p='.noReasons, .pending' if reason else '.met, .met'
    b='.unused, .pending' if opt else '.met, .met'
    return f'''def check_{tag} : Rule :=
  ⟨"{lead+op+context}", {str(opt).lower()}, .{ACTIONS[action]}, "{tail}", {str(bool(reason)).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ complete check_{tag} e :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [.met, .missing, .pending, .formMismatch, .pending, {p}, {b}, .outside, .pending] := by rfl'''

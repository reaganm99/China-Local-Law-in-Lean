"""核对“不得擅自”及明示未经同意或批准的禁止，不推断其他许可条件。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from assigned_offices import STOP

TERMS={'批准':'approval','同意':'consent','许可':'permission','授权':'authority','核准':'confirmation',
       '审查同意':'reviewConsent','书面同意':'writtenConsent','书面批准':'writtenApproval'}
RULE=re.compile(r'([^。；：]{0,82}?)未经([^。，；：]{0,43}?)('+'|'.join(sorted(TERMS,key=len,reverse=True))+r')(，?)([^。，；：]{0,35}?)(不得|禁止)(擅自)?([^。，；：]{2,75})[，。；]')
SHORT=re.compile(r'([^。；：]{0,88}?)(不得|禁止|严禁)擅自([^。，；：]{2,75})[，。；]')
KINDS={'明示同意或批准门槛核对','擅自行为禁止核对'}
EXCLUDE=re.compile('不能擅自|没有|未经|以外|情形之一|例外|下列|可不|审批后|不得|禁止|严禁|根据需要|需要办理|可由|可以|必须|应当|不适用|有关规定的|发生|擅自|除非|不经|无需|经常|或者|除去|除外|不受|应经|违法|责令|处罚|法律责任|限制人身自由|治安|侦察|反恐|爆竹|烟花|防护|破坏|电力设施|水工设施|设备|安防|爆破')
def parse(q):
    if STOP.search(q.replace('未经','').replace('不得','')):return
    m=RULE.fullmatch(q)
    if m:
        ctx,by,word,sep,other,ban,qual,act=m.groups()
        qual=qual or ''
        if not sep and other:return
        if by.endswith(('及','以','或','或者','和','、','有权','以及')) or any(t in by for t in TERMS):return
        if by.count('、')>0 or re.search(r'报|经|审核|委托|备案|核准|同意|提交|审查|有关的|依法|程序|办理|过|决定|举行',by):return
        if any(t in other for t in ('对','除','不','应','根据','由','有权','前','未经','以及')):return
        if not other and not sep and by and len(by)>28:return
        if other.endswith(('经','和','或','方式','批准','同意','核准')):return
    else:
        m=SHORT.fullmatch(q)
        if not m:return
        ctx,ban,act=m.groups()
        by=word=sep=other=''
        qual='擅自'
    if EXCLUDE.search(ctx+by+other+act) or ctx.count('，')>3:return
    if ctx.endswith(('应','可','未','不','不得','未经','不经','决定','批准','同意','核准','及','和','依照','除','是','授予','为')):return
    if any(t.count(l)!=t.count(r) for t in (ctx,by,other,act) for l,r in [('（','）'),('(',')'),('《','》'),('“','”')]):return
    if act.startswith(('不','并','和','或者','及','或','的','、','以下')) or act.endswith(('的','之后','前','时','后','和','及','或','或者','违反规定','以上','、','为','以及','等','内','之日起','以后')):return
    if any(t in act for t in ('但','禁止','擅自','强制措施','情形','许可的','批准的','例外','发生时')):return
    return ('明示同意或批准门槛核对' if word else '擅自行为禁止核对'),ctx,by,word,sep,other,ban,qual,act

def select(text):
    if '擅自' not in text and '未经' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1040 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for s in re.findall('[^。；]+[。；]',x):
        m=RULE.match(s) or SHORT.match(s)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

'''

def render_clause(tag,kind,quote):
    label,ctx,by,word,sep,other,ban,qual,act=parse(quote)
    assert label==kind
    gate='(some .'+TERMS[word]+')' if word else 'none'
    a='.notTriggered, .pending' if qual else '.triggered, .triggered'
    b='.notTriggered, .pending' if word else '.triggered, .triggered'
    cases=', '.join('.notTriggered' if word==v else '.triggered' for v in ('批准','同意','授权','书面同意','许可'))
    context=quote[:-1-len(act)]
    return f'''def check_{tag} : Rule :=
  ⟨"{context}", "{by}", {gate}, {str(bool(qual)).lower()}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .triggered ↔ triggered check_{tag} e :=
  triggered_iff check_{tag} e
example : tests check_{tag} =
    [.triggered, {a}, {b}, .outside, .pending, .notTriggered, .pending,
     {cases}] := by rfl'''

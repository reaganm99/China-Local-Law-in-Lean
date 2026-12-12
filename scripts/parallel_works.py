"""同一项目的配套工程与主工程，逐项核对明确写出的同步阶段。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
WORDS={'规划':'plan','设计':'design','建设':'build','施工':'construct','验收':'inspect','交付':'deliver','投入使用':'use',
       '使用':'use','投入生产和使用':'produceAndUse','投入生产或者使用':'produceAndUse','交付使用':'deliverAndUse',
       '验收使用':'inspectAndUse','实施':'implement','投产使用':'putInService','投入运营':'operate','安装':'install'}
KINDS={'配套单阶段核对','配套多阶段核对'}
STEP=r'(?:同时|同步)(?:'+'|'.join(sorted(WORDS,key=len,reverse=True))+')'
RULE=re.compile(r'([^；。：]{2,127}?)(应当|必须|应)(与|和)([^，；。：]{2,30}?)('+STEP+r'(?:(?:、|，|和|并|以及)'+STEP+r'){0,5})[。；，]')
REJECT=re.compile('由.+?另行|不应|可以|例外|下列|以前|以后|不得|不需要|不适用|或由|应予|曾经|补建|未与|未按|分期实施的除外|严禁|暴力|安全技术|安全防护|安全防范|安全设施|监控|毒|侦查|安防|核应急|防空|爆炸|设备操作|管制|危险|保密|消防设施|[;:!?]')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q):return
    head,op,join,base,words=m.groups()
    if not base.endswith(('工程','项目','小区','建筑物','建筑','设施','道路','管网','主体','住宅','城区','园区','建设','住房','地块','房屋','停车场','学校','工程项目','厂房','住房项目')):return
    if re.search('应当|必须|会同|按照|连同|一起|根据|自行|或者|统一|同步|同时|与|的，|可以|应由|属于|报批|批准|按规定',base):return
    if re.search('如果|不需|免予|，但|未|另外|未经|责令|其余|其后|另行|审批后|可以|会同|同步|同时|^由|必须|应当|应由|有权|除非|确需|、$|，$',head):return
    if any(t.count(a)!=t.count(b) for t in [head,base] for a,b in [('（','）'),('《','》'),('(',')')]):return
    terms=re.findall(STEP,words)
    phases=[WORDS[v[2:]] for v in terms]
    if len(phases)!=len(set(phases)) or '或者' in words:return
    return ('配套单阶段核对' if len(terms)==1 else '配套多阶段核对'),head,op,join,base,words,terms

def select(text):
    if '同时' not in text and '同步' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD,REJECT)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        q=m[0]
        if x.count(q)!=1 or '同步' in sentence[len(q):] or '同时' in sentence[len(q):]:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:-1]))+list(map(len,info[-1]))]

INTRO='''import LocalLaw.ParallelWorks

/- 核对配套项目与参照工程在明示环节的同步要求。用同一标尺记录各环节的阶段编号，
每个环节分别比较。“同步”“同时”的实际粒度、项目分期及例外须另核。
未列入的环节不参与判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ParallelWorks

'''

def render_clause(tag,kind,quote):
    label,head,modal,join,base,words,terms=parse(quote)
    assert label==kind
    first,*tail=['.'+WORDS[t[2:]] for t in terms]
    pair='.unmet, .pending' if tail else '.met, .met'
    return f'''def check_{tag} : Rule := ⟨"{head}", "{base}", {first}, [{', '.join(tail)}]⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ coordinated check_{tag} e :=
  coordinated_iff check_{tag} e
example : tests check_{tag} =
    [.met, .unmet, .unmet, .pending, {pair}, .unmet, .outside, .pending, .pending] := by rfl'''

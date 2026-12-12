"""核对与明确事件关联的提前量，保留日期计算所需的外部判断。"""
import re
from numeric import value
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from catalogues import BAD as SENSITIVE

TYPES={'日':('日数提前量核对','days'),'天':('日数提前量核对','days'),
       '个工作日':('工作日提前量核对','business'),'个月':('月数提前量核对','months')}
KINDS={t for t,_ in TYPES.values()}
NUM='[一二三四五六七八九十百两0-9]+'
RULE=re.compile(r'([^。；：！？]{0,118}?)(应当|必须)在([^，；。！？：]{2,74}?)('+NUM+r')(个工作日|日|天|个月)前(，?)([^。；：！？]{3,154})[，；。]')
EVENT=re.compile(r'(?:会议举行|会议召开|召开会议|举行会议|会议开幕|会议审查|会议审议|代表大会召开|代表大会举行|有效期届满|有效期满|许可期满|期满|期限届满|合同到期|合同届满|届满|正式选举日|选举日|开庭|听证会举行|举行听证会|听证会召开|召开听证会|听证|活动举办|活动举行|活动开始|项目交工验收|举行日期|常务委员会会议|代表大会会议|召开大会|大会召开|大会举行|表决日|任期届满|证件到期|选举大会召开|听证会|开幕|投票日|举行之日|召开之日)(?:的)?$')
MOVE=re.compile('发送|发给|印发|分发|发至|送达|提交|送交|报送|送至|提交给|送给|通知|告知|提出|办理|申请|书面报告|公布|报告|送请|送审|上报|公示|发布|报请|报批|申报|安排|提供|确定|说明|公示|制作|送到|公告|交给|报备|报经|分送|签订|作出|送达|交付|转交|报市|报省|报县|报同级|寄送|送市|送省|送县|送本级|送常务|送人大|报常务|送自治区')
REJECT=re.compile(r'以上|以下|以内|届满后|另有|但是|可以|其余|未按|未在|不得|无须|或者在|依照前|从其|另行|另定|其他情形|除.+外|其中|因故|视情|另有约定|之日起|之日内|分之|[0-9]年[0-9]|之前的|补正|不符合|未能|[;:,!?【】]|^、|^和|^及|^并|^或者|^有权|以前|以后|同时在|在此之前|先后|前款|分别在')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or REJECT.search(q.replace('除特殊情况外','')) or BLOCK.search(q) or SENSITIVE.search(q):return
    head,word,event,num,unit,comma,task=m.groups('')
    special='除特殊情况外' in head
    if special and not head.endswith('除特殊情况外，'):return
    if re.search('一般|通常|原则上|在正常情况下|酌情|特殊情况|特殊情形|紧急情况|另有|例外',head.replace('除特殊情况外','')):return
    if not head and not special:return
    n=value(num)
    if not 1<=n<=365 or not EVENT.search(event):return
    if re.search('^或|^(?:以及|与|至|从|于|并|的|且|[，、])|[、与将并为后前的及时]$|上述|以下|规定的其他|参照前|方可|同一日期',task):return
    if not MOVE.search(task) or task.count('，')>2 or head.count('，')>3:return
    if BAD_PREFIX.match(head.replace('除特殊情况外，','')) or STOP.search(head+event) or STOP.search(task):return
    if re.search(NUM+'(?:个工作日|日|天|小时|个月)(?:前|内|后)',head+event+task):return
    if re.search('批准|责令|未能|处罚|不予|接受处罚|第一款|第[一二三四五六七八九十]+项',head):return
    if any(t.count(i)!=t.count(j) for t in (head,event,task) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return TYPES[unit][0],head,event,num,n,unit,comma,task

def select(text):
    if '前' not in text or not ('应当在' in text or '必须在' in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(o.search(x) for o in (SKIP,FILTER,EXTRA,SENSITIVE,BLOCK)):return
    if AVOID.search(x.replace('除特殊情况外','')):return
    for part in re.findall('[^。；]+[。；]',x):
        if x.count(part)!=1:continue
        if '除特殊情况外' in x and '除特殊情况外' not in part:continue
        if '，并可以' in part:
            start,end=part.split('，并可以',1)
            if not re.match('(?:适时)?组织(?:本级|市|省|区|自治州|全国|各级|有关|人大|人民代表大会)*代表',end):continue
            part=start+'，'
        p=parse(part)
        if not p:continue
        label,head,event,num,n,unit,comma,task=p
        return [label,part,[len(head),len(event),len(num),n,len(unit),len(comma),len(task),int(head.endswith('除特殊情况外，'))]]

INTRO = '''import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

'''

def render_clause(tag,kind,quote):
    label,head,event,num,n,unit,comma,task=parse(quote)
    assert kind==label
    mode=TYPES[unit][1]
    special=head.endswith('除特殊情况外，')
    cases='.excepted, .pending' if special else '.met, .met'
    return f'''def check_{tag} : Rule := ⟨"{head}", "{event}", "{task}", .{mode}, {n}, {str(special).lower()}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [.short, .short, .pending, .met, .met, {cases}, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl'''

"""按明示条件、办理时点及同一事项的行为材料，分别核对义务、禁令和选项。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE

WORDS={'应当':'duty','必须':'duty','不得':'ban','禁止':'ban','严禁':'ban','可以':'option'}
TYPE={'duty':'义务','ban':'禁令','option':'可选路径'}
WHEN={'case':'触发事实','during':'办理场合','before':'前置时点','after':'后续时点'}
KINDS={a+'下的'+b+'记录' for a in WHEN.values() for b in TYPE.values()}
MOD=re.compile('|'.join(WORDS))
COND=re.compile(r'(.{3,136}?(?:的|时|之后|后|之前|前))([，,])([^。；，,：]{0,48})$')
CONFLICT=re.compile('：|:|；|;|不得不|可以不|不可以|并非|不应当|不适用|不用|无需|不必|不予|未按规定|免于|豁免|不符合.*条件的除外|违反|追究|处罚|处分|刑事|罚款|拘留|没收|责令|拒不|取缔|视为|但|外，|另有规定|下列|前款|前项|前条|本条第|另有约定|除外|否则|有下列|下述|分别按照|适用本|是否|该款|可以免|另行规定|依照其规定|予以禁止|按照其规定|“|”|枪|警|药|医学|医疗|血|病|养殖|动物|微生物|生物|细菌|疫|传染|安防|危险|治安|监听|监控|追捕|公安|监视|暴力|检测|检验|武装|防火|作战|爆|军|应急|放射性|防范|技术安全|紧急情况|侦查|防护|消防|濒危|食品安全|烟花|安全检查|安全生产|隐患|网络安全|捕捞|毒|战争|危险|诊疗|攻防|安全事故|设备操作|实验|技术秘密')
def parse(q):
    if not 10<=len(q)<=226 or q.count('。')!=1 or not q.endswith('。'):return
    if any(p.search(q) for p in (BAD,STOP,UNSAFE,CONFLICT)):return
    marks=list(MOD.finditer(q))
    if len(marks)!=1:return
    z=marks[0]
    op=z[0];act=q[z.end():-1]
    h=COND.fullmatch(q[:z.start()])
    if not h or len(act)<2:return
    trigger,sep,actor=h.groups()
    if re.search('的，|的,|时，|后，|前，|如需|自.*之日起|时间内|工作日内|之日|，若|，由|，如|，除|，可以|，应|，该|期间内|受理后|批准后方|，则|，确|，有|，因|，在|，以|，经|，对|[,]由|^但|，需要|交由|按.*处理|，按',act):return
    if act.startswith(('不','无','和','或','并','及','、','的','由其','是','予以免','再','可以','另','另行','，','当事人','或者','也','均','按其')):return
    if act.endswith(('的','，','前','之后','后','之日','的除外','时','情况','的情形','除外','规定的','等','的规定','前提下','程序后','之内','时限内')):return
    if actor.startswith(('一般','分别','可','为','经','但','由','不','按照','尚','有权','同时','从','对','其他','应','因','如','则','未','法律','除','并','而','依','其中','在','按','还','或者','属于','及','根据')):return
    if actor and (actor.endswith(('的','、','由','不','并','可','非','和','依','则','从','为','或','已','仍','予','可以','且','即','还','也','给','依照','按照','对','于','在','向','无','未经','原则上')) or re.search('认为|依照|根据|不再|需要|明示|并非|有权|必须|要求|批准|被|不应|通知其|有关规定|无权|不符合|不履行|已经|关于|对其|委托|视为|以下|适用|以上|行使|接受|作为|具有',actor)):return
    if (actor and len(actor)<2) or (op in ('严禁','禁止') and actor):return
    if trigger.startswith(('除','或者','而','但是','但','并','未按','前述','前条','其中','其他','另有','本条','下列','上述')):return
    if trigger.endswith(('人民政府的','的规定','的情形时','，有的','，无的','或者的','之日起的','之一的','说的','数额的','之内的','规定时','同时','届时','届满时的','必要时的','根据需要的','原有的','所称的','责令的','等的')):return
    if any(s.count('（')!=s.count('）') or s.count('《')!=s.count('》') for s in (trigger,actor,act)):return
    time={'的':'case','时':'during','前':'before','后':'after'}[trigger[-1]]
    if time!='case' and re.search('，以及|以及在|目前|以内|日内|小时内|年内|个月内|天内|周内|期限内|日之前|日以前|天后|日后|天前|日前|小时后|小时前|月前|月后|年后|周年前|平时|暂时|目前|随时|即时|当时|及时|自.*之日起|小时$|^必要时$|必要时$|临时$|适时$|紧急时$',trigger):return
    if time=='case' and trigger.count('的，')>2:return
    mode=WORDS[op]
    return WHEN[time]+'下的'+TYPE[mode]+'记录',mode,time,trigger,sep,actor,op,act
def select(text):
    if not MOD.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not MOD.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[3:]))]

INTRO='''import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,tm,trigger,sep,subject,op,act=parse(quote)
    assert kind==typ and trigger+sep+subject+op+act+'。'==quote
    key='condition' if tm=='case' else tm
    good,bad={'duty':('dutyRecorded','dutyAbsent'),'ban':('prohibitedAct','notSeen'),'option':('selected','notSelected')}[mode]
    expected=', '.join('.'+(good if tm=='case' or tm==v else ('pending' if not v else 'otherStage')) for v in ('','before','during','after'))
    return f'''def check_{tag} : Rule :=
  ⟨"{trigger}", "{subject}", "{act}", .{key}, .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .{good} ↔ e.scope = .yes ∧ e.facts check_{tag}.condition = .yes ∧
      e.sameSubject check_{tag}.subject = .yes ∧ stageFact check_{tag} e = .yes ∧
      e.occurrence check_{tag}.action = .yes :=
  positive_iff check_{tag} e
example : tests check_{tag} =
    [.{good}, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .{bad}, .pending, {expected}] := by rfl'''

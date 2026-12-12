"""核对同一句或同一分号分支中的条件、两项义务和禁止。"""
import re
from conditional import (FILTER, SKIP, STOP, AVOID, BAD_ACTOR, BAD_PREFIX,
                         BAD_ACTION, ACTOR, phase_ok)
KINDS={'条件下的两项义务','条件下的义务与禁止','条件下的两项禁止','两项禁止','义务与禁止','两项明确义务',
       '分句条件义务','分句条件禁止'}
LEAD=re.compile(r'([^，。；：！？]{3,88})，([^，。；：！？]{0,32}?)(应当|不得|必须)(.{2,132})[。；]')
SUBJECT=re.compile(r'([^，。；：！？]{2,46}?)(应当|不得|必须)(.{2,138})[。；]')
TWO=re.compile(r'([^，。；：！？]{2,75})，(?:也|还|并|且|亦)?(必须|应当|不得)([^，。；：！？]{2,75})')
ADD=re.compile(r'([^，。；：！？]{2,75})，并(?:且)?([^，。；：！？]{2,75})')
EXTRA=re.compile(r'检疫|黄龙病|疫情|防疫|染疫|病毒|传染病|生物技术|军工|枪|武器|弹药|火工|易制毒|疫源|武装|作战|雷管|特种设备操作|攻防|爆炸|危险品运输|军事|药物|痰液|样本|空袭|制剂|麻醉|作业操作|军队|恐怖活动')
UNSURE=re.compile(r'前条|未按前|前述|除此|视情|如果|一旦|特殊情况|情形下|除.{0,22}外|其他情形|选择其一|的除外|之一的|同时符合|必要时|根据需要|原则上|或者由|又可以|方可|有权|以免|亦可|另有约定|除非|另行处理|并非|不得不|[“”"\\#*<>…：:!！?？;]|第[一二三四五六七八九十]+[款项]')
BAD_CUT=re.compile(r'^(?:不|非|未|若|且|但是|可以|如有|应当|由|在必要|在条件|对其中|必要|视|或者|同时还|视情|经同意)|或者$|时$|的$|之日起$|^(?:根据|依照|按照).{0,45}(?:法律|规定|要求|程序|标准|办法|权限|规则|情况|需要|原则|职责)$')
SINGLE=re.compile(r'(?:依照|按照|依据|根据|依|按|经由|通过|在|自|于|向|将|以|对)[^，]{2,72}，[^，]{2,70}$')
LINK={'条件下的两项义务':'dd','条件下的义务与禁止':'db','条件下的两项禁止':'bb',
      '两项禁止':'bb','义务与禁止':'db','两项明确义务':'dd','分句条件义务':'d','分句条件禁止':'b'}

def invalid(s):
    return (s.count('（')!=s.count('）') or s.count('(')!=s.count(')') or s.count('《')!=s.count('》')
            or STOP.search(s) or UNSURE.search(s))

def parse(q):
    lead=LEAD.fullmatch(q)
    if lead and (lead[1].endswith('的') or phase_ok(lead[1],lead[3])):
        guard,actor,mode,body=lead.groups()
        if BAD_PREFIX.search(guard) or invalid(guard):
            return
    else:
        m=SUBJECT.fullmatch(q)
        if not m:
            return
        actor,mode,body=m.groups()
        guard=''
    if actor and (invalid(actor) or not ACTOR.fullmatch(actor) or BAD_PREFIX.match(actor) or BAD_ACTOR.search(actor)):
        return
    if not actor and not guard:
        return
    if invalid(actor) or UNSURE.search(body) or BAD_ACTION.search(body.split('，')[0]):
        return
    double=TWO.fullmatch(body)
    add=ADD.fullmatch(body) if guard and mode!='不得' else None
    if double or add:
        if double:
            a,mode2,b=double.groups()
        else:
            a,b=add.groups()
            mode2='应当'
        if invalid(a) or invalid(b) or BAD_ACTION.search(b) or BAD_CUT.search(a) or BAD_CUT.search(b) or a==b or re.search('或者$|同时$|前提下$|期限内$|范围内$|之内$|情况下$|时限内$|获得批准后$|分别$|经同意$|按规定$|适时$|完成后$',a):
            return
        if add and ('或者' in a+b or b.startswith(('可','要','可由'))):
            return
        pair=('b' if mode=='不得' else 'd')+('b' if mode2=='不得' else 'd')
        if pair=='bd':
            return
        kind={'dd':'两项明确义务','db':'义务与禁止','bb':'两项禁止'}[pair]
        if guard:
            kind='条件下的'+('两项义务' if pair=='dd' else kind)
        return kind,(guard,actor,a,b)
    if not guard or invalid(body) or BAD_ACTION.search(body) or '，并' in body:
        return
    if '，' in body and not SINGLE.fullmatch(body):
        return
    if '，' in body and re.search('，(?:对|由|或者|经|不|可|并|但|其|另|在|如|以|未|方|若)|的，|时，|后，',body):
        return
    if re.search(r'不[得能]|按照前述|另行规定',body):
        return
    return '分句条件禁止' if mode=='不得' else '分句条件义务',(guard,actor,body,'')


def select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or SKIP.search(x) or FILTER.search(x) or AVOID.search(x) or EXTRA.search(x):
        return
    if any(v in x for v in ('/-','-/','http','```','\ufffd')):
        return
    first=None
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1 or '：' in q or re.search('[（(][一二三四五六七八九十0-9]+[)）]',q):
            continue
        r=parse(q)
        if r:
            kind,fields=r
            record=[kind,q,list(map(len,fields))]
            if fields[-1]:
                return record
            if not first:
                first=record
    return first

INTRO = '''import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

'''


def render_clause(tag,kind,quote):
    label,fields=parse(quote)
    if label!=kind or any('"' in s or '\\' in s for s in fields):
        raise ValueError(quote)
    args=', '.join('"'+s+'"' for s in fields)
    mode=LINK[kind]
    cases={'d':'1100','b':'0011','dd':'1000','db':'0100','bb':'0001'}[mode]
    results=['.aligned' if c=='1' else '.opposed' for c in cases]
    last='.outside' if fields[0] else results[2]
    return f'''def check_{tag} : Branch := ⟨.{mode}, {args}⟩
theorem rule_{tag} (e) :
    evaluate check_{tag} e = .opposed ↔ Violated check_{tag} e :=
  conflict_iff _ _
example : tests check_{tag} =
    ({', '.join(results)}, .actionPending, .outside, .scopePending, {last}) := by rfl'''

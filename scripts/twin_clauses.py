"""同句两处规范词分别核对。保留每一分句的全部主体、条件和限定，不预设两者同时适用。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from record_sets import ENDINGS
WORDS={'应当':'duty','必须':'duty','不得':'ban','可以':'option','有权':'right','禁止':'ban','严禁':'ban'}
LABEL={'duty':'义务','ban':'禁令','option':'选项','right':'权利'}
KINDS={a+'和'+b+'分句分别核对' for a in LABEL.values() for b in LABEL.values()}
MODAL=re.compile('|'.join(WORDS))
BLOCK=re.compile(r'未按|没有|未履行|免除|另有|不得不|不可以|不应当|不必须|除外|处罚|刑事|罚|违法|犯罪|不予|处分|非经|不准|严禁的|禁止性|禁止的|未依|前款|前项|违反|否则|不适用|从其|本条第|规定的，除|未能|免予|免于|一律不|无须|无需|不得免|无正当理由|下列|所称|不再|不履行|逾期|之一|不受|应否|是否|可否|除非|不符合|不属于|强制|非法|另行规定|以外|赔偿|不按照|禁止区|但|责令|以下情形|为此|人身损害|禁止使用的|并非|判处|明令|予以禁止|枪|军|血|武装|剧毒|杀|病原|制毒|动物|警察|传染|病毒|疾病|安保|危险|安防|安全操作|侦察|化学|医疗|感染|猎|血液|临床|养殖|检疫|疫苗|火灾|灭火|袭击|爆破|装备|实验|管制|烟花|监控|治安|防疫|防空|混合物|病虫|手术|枪支|操作规程|审讯|打击|执法装备|攻击|刑法|斗殴|事故|防范技术|设备操作|秘密|窃取|炸|暴力|胁迫|强行|捕捉|威胁|搜查|伤害|拘留|执勤|[“”"!?？！：:()]')
ENDS=tuple(ENDINGS)
FOLLOW=('并','并且','也','还','同时','并同时','且','均','又','经批准','任何单位和个人','任何组织和个人','任何人','任何单位或者个人','其他组织和个人','有关部门','其他单位和个人','必要时','确有必要的','确有需要的')
def valid(pre,op,act):
    if not 2<=len(act)<=112 or len(pre)>102:return False
    if act[0] in '；，。、的：' or act.endswith(('的','前','后','时','并','和','也','及','或者','的规定','的情形','以外','之日起','、','并且','属于','，','除','或','方可')):return False
    if pre.endswith(('、','是否','需要','尚未','或者','非','否','不','未','须','应','不能','明令','认为','依法不','规定的','包括','已','无','并非','没有','告知','能否','建议','是','规定','作为','要求','决定','明示','明确','属于','不再','及','和','以及','允许','设定','取消')):return False
    if re.search('时，|的，|前，|后，|，由|，应|，以此|，其|，可|，并由|并应|还应|并须|方可|，其他|如下|之日起|的除外|为准的|禁止性',act):return False
    if op=='有权' and (act.startswith(('人','利','的','益','机关','单位','组织','机构','者','属','事项','行为','主管','部门','主体','行政','管理','处分')) or not re.match('向|要求|依法|请求|查阅|查验|检举|投诉|举报|反映|拒绝|制止|获得|了解|申请|知道|提出|选择|参加|批评|监督|查询|建议|对|查阅|直接|查明|参与|进行|决定|行使|知悉|享受',act)):return False
    if op in ('不得','禁止','严禁') and (act.startswith(('除','有下列','不','的','以上','以下','任职','再','是','给予','追究','规定的','免除','进行的')) or re.search('多于|超过|少于|低于|高于|小于|大于|晚于|早于|迟于|长于|超出|以上|以下',act)):return False
    if op=='可以' and act.startswith(('不','免','另','无','是','视为')):return False
    return all(s.count('《')==s.count('》') and s.count('（')==s.count('）') for s in [pre,act])
def parse(q):
    if not q.endswith('。') or q.count('。')!=1 or not 12<=len(q)<=240:return
    if any(p.search(q) for p in (BAD,UNSAFE,STOP,BLOCK)):return
    ms=list(MODAL.finditer(q))
    if len(ms)!=2:return
    x,y=ms
    left,mid,right=q[:x.start()],q[x.end():y.start()],q[y.end():-1]
    if left.startswith(('未','或者','除','但','无','不','是指','以及','并且','其中','或','若非','或者','仅','并','根据前','上述','前述','还','也','且')):return
    if len(left)<2 and x[0] not in ('禁止','严禁'):return
    if '；' in left+right or mid.count('；')>1:return
    j=mid.find('；') if '；' in mid else mid.rfind('，')
    if '；' not in mid and j>=2:
        triggers=list(re.finditer('，(?:未经|经|确需|因|在|受|如|有|未|需要|涉及|对|必要时|根据|同意|对于|不具备|不符合|没有|条件|确有|遇有|履行|无法|尚|拒绝|难以|发生|除|期限|不能|已经|取得|不按照|符合|具备)[^，]{0,49}，',mid))
        if triggers:return
        if re.search('，[^，]{1,45}(?:时|未|的|前|后|期间|情况|情形|同意|允许|批准|许可|认可|认定|审查|届满|通过|授权|确认|备案|提出|理由|需要|要求|期限内|除外|情况下)，',mid):return
    if j<2:return
    a,sep,b=mid[:j],mid[j],mid[j+1:]
    if b and sep=='，' and b not in FOLLOW and (not b.endswith(ENDS) or len(b)>48):return
    if b and sep=='，' and re.search('未经|外的|批准的|以外|依法|由其|有关规定|或者|且由|对其|通过|按照|，|报经|其中|并由|经其|向|进行|报告|出席|提出|发给|交由|依照',b):return
    if not b and a.endswith(('的','时','后','前','以下','以外','以及','如果','或者','而','情况','未经')):return
    if a==right or not valid(left,x[0],a) or not valid(b,y[0],right):return
    if a.count('，')>2 or right.count('，')>2 or left.count('，')>3:return
    if sep=='，' and re.search('，[^，]{0,24}(?:未|经|若|提出|需要|情形|尚未|人员|委员会|机构|部门|单位|以上|或者|以前|之后|之前|同时|期间|之内)$',a):return
    return LABEL[WORDS[x[0]]]+'和'+LABEL[WORDS[y[0]]]+'分句分别核对',left,x[0],a,sep,b,y[0],right
def select(text):
    if len(MODAL.findall(text))<2:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

'''

OUT={'duty':('fulfilled','missing'),'ban':('prohibitedSeen','notSeen'),
     'option':('chosen','unused'),'right':('exercised','unexercised')}
def render_clause(tag,kind,quote):
    typ,left,v,a,sep,right,w,b=parse(quote)
    assert typ==kind
    first,second=WORDS[v],WORDS[w]
    x,y=OUT[first]
    z,t=OUT[second]
    return f'''def check_{tag} : Rule :=
  ⟨⟨"{left}", .{first}, "{a}"⟩, ⟨"{right}", .{second}, "{b}"⟩⟩
theorem rule_{tag} (a b : Evidence) :
    verified check_{tag}.first a (review check_{tag} a b).1 ∧
    verified check_{tag}.second b (review check_{tag} a b).2 :=
  verified_pair check_{tag} a b
example : tests check_{tag} =
    [.{x}, .{z}, .{x}, .{t}, .{y}, .{z}, .{y}, .{t}, .outside, .{z},
     .{y}, .outside, .pending, .{z}, .{y}, .pending] := by rfl'''

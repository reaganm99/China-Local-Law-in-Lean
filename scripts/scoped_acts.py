"""一个规范词下的主体、适用语境、明示方式与行为。保留复杂行为的整体含义。"""
import re
from consequence_checks import ordinary,source,balanced
OPS={'应当':'duty','必须':'duty','不得':'ban','禁止':'ban','严禁':'ban','有权':'right','可以':'choice'}
ANS={'duty':('performed','missing'),'ban':('forbiddenAct','noSuchAct'),'choice':('chosen','notChosen'),'right':('exercised','unusedRight')}
NAMES={'duty':'履行义务','ban':'禁止行为','choice':'选择办理','right':'行使权利'}
LABEL={(m,has):('限定方式与' if has else '适用语境与')+v for m,v in NAMES.items() for has in (True,False)}
KINDS=set(LABEL.values())
WORD=re.compile('应当|必须|不得|禁止|严禁|可以|有权(?!人|利|属|机关|机构|部门|单位|组织|企业|证|的|方|代表|转让|登记)')
MANNER=re.compile('^(?:依法及时|依法主动|依法公开|及时主动|无正当理由|未经许可|未经批准|未经同意|擅自|及时|依法|如实|主动|立即|定期|按期|按时|免费|无偿|书面|直接|自行|共同|分别|自愿|优先|事先|公开|严格|逐级|同步|统一|独立|全面|合理|适时|依规|及时向社会公开)')
DROP=re.compile('下列|本条第|前款|前条|上款|前项|上述|前述|后款|第一项至|以下情形|所称|是指|其中之一|但|免于|不受|另有|例外|除外|无需|无须|免予|不需要|不适用|不必|不再|不用|不予|不承担|不符合规定的除外|无权|不执行|不可以|不应当|不得不|可以不|可以免|不论是否|能否|是否|如有|[：:；;]|追究|处分|刑事|犯罪|处罚|处以|罚款|责令|定义|所指|视为|指的是|或有权|有权利|不得以外|有权取得的|明知|应当知道|不属于|不得已|除非|不履行|不接受|应当予以的|未依法|按照本款|应当或者|符合以下|有下列|也就是说|以下列|本款|依据前|以下简称|未按照|应当承担的|没有按照|应当具备的|法律法规另有|规定应当|依法应当|本条例中|违反.*规定的行为')
def parse(q):
    if not ordinary(q) or DROP.search(q):return
    marks=list(WORD.finditer(q))
    if len(marks)!=1:return
    w=marks[0]
    pre,op,act=q[:w.start()],w[0],q[w.end():-1]
    if not (2<=len(pre)<=145 and 2<=len(act)<=192):return
    if not balanced(pre) or not balanced(act):return
    if pre.endswith(('不','的权利','依法必须','无','认为','是','属于','或者','或','系','未','享','所有','禁止','按规定','对于','因','为','有','，但','指','按照','以及','涉及','任何','具有','尚未','一律不得','其他','履行','解释','下','除了','规定的','认定为','在','依照','依法应','和','与','其','按','适用','提出','知道','说明','属于','所','部分的','如','作为','不得','比如','将','由')):return
    if pre.startswith(('其中','或者','再','并','但是','且','分别','同时也','以上','其他事项','属于','这一','有下','还','包括','认定','依照前','所称','即','下列','第（一）','（一）','（二）','（三）','有权')):return
    if re.search('之[一二三]的，.*的，|没有履行|擅自|未能|不得|义务的，|本应|以为|不能|拒绝|不按照|无法|未.*按照.*规定|要求.{1,20}按照|违反.*规定，|法定.*之外|分别为|对于.*所作|第[一二三四五六七八九十]+条.*规定的，|符合.*情形|不按规定|以外，|没有履行|作出决定的|对其.*行为.*，',pre):return
    if act.startswith(('，','、','等','的','或','和','且','为其所','而','在内','应当','以及','再由','从其','是指','是由','是依法','可以','由其自行','取得的','予以的','后','同时具备的','适用的','提交的','履行的','进行的')):return
    if act.endswith(('的','前','时','后','等','其中','期间','之日','之日起','之一','以上的','情况下','以外','除','或','并','之时','之后','之前','的行为','的情形','的情况','的规定除外','范围内的')):return
    if re.search(
            '的，|，若|，如|，由|，经|，向其|，其|，对其|，不|，否则|，则|，有|，尚|，另|，也|，各|，按照前|，未|，按照本|，确需|，需要|，在|，同|，市|，县|，区|，省|，对于|，发生|，应|，可|，又|，按|，本|，其他|，有关|，还|，而|，由其|，及其|，前|，后|，因|，对[^，]{0,24}，|，或者|，除|'
            '，依法由|，必要时|，对方|之日起|，上|，未经|，并由|，遇有|，如有|，该|，由此|，经其|，符合|，视|，以外|，随|时，|后，|前，|才可|方可|另行规定|不履行|视同|依照前|所列.*事项|而未|情形之一|对于本|可以由|未按', act):return
    if op in ('禁止','严禁') and (not pre.endswith('，') or act.startswith(('性','的','区域','范围','规定','标志'))):return
    context,_,party=pre.rpartition('，')
    if not balanced(party) or not balanced(context):return
    if len(party)==1 or party in ('也都','还应','并且','同时','此外','因此','一般','原则上','一般也','也都','其中','还应当'):return
    if not party and not context:return
    if re.search('，[^，]{1,22}(?:由|另行|应予|负责|不再|为准|办理|归属)|主体是|以外的，|依照其规定|才准|应当知道|属于|视同|经其|不认为|依照本规定第.*条的',act):return
    if party.endswith(('的','时','后','前','期间','中','范围内','区域内','情形下','对','应','规定','属于','要求','有关','已','如果','还','必须','暂不','或','或者')):return
    if party.startswith(('属于','并且','建议','对于','例如','以便','其中','至','以','当','但','未','通过','方可','对于','对未','作为','以及')):return
    if not context and (len(party)<2 or party.startswith(('由','如果','凡是','如','依照','根据','按照','对','对于','凡','未经','未按照','按照前','在'))):return
    if not party and not re.search(
            '的$|时$|后$|前$|中$|期间$|范围内$|^对|^在|^经|^未经|^凡|^对于|^为|^申请|^从事|^开展|^建设|^发生|^进行|^实施|^确定|^制定|^办理|^申请|^组织|^需要|^编制|^办理|^召开|^设立|^使用|^生产|^举办|^提请|^涉及|^建立|^修改|^经|^有|^选举|^审查|^提出|^因|^'
            '利用|^各级|^任何|政府$|单位$|代表$|机关$|部门$|组织$|企业$', context):return
    if not context and op=='有权' and party.endswith(('财产','房屋','享有','物','业主','合法','所有享','占','财产所','土地','权利','被征收房屋')):return
    qual=''
    hit=MANNER.match(act)
    if hit and len(act)-len(hit[0])>=2 and not act[hit.end():].startswith(('，','的','、','或','和','及')) and not re.search('或|以及|之一|任选|选择|与|和|，|、',act):
        qual=hit[0]
        act=act[hit.end():]
    mode=OPS[op]
    return LABEL[mode,bool(qual)],mode,context,party,op,qual,act
def select(text):
    if not WORD.search(text):return
    x=source(text)
    for s in x[:-1].split('。'):
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[2:]))]
INTRO='''import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

'''
def render_clause(tag,kind,quote):
    typ,mode,context,party,op,qual,act=parse(quote)
    assert typ==kind and (context+'，' if context else '')+party+op+qual+act+'。'==quote
    yes,no=ANS[mode]
    a,b=(no,'pending') if qual else (yes,yes)
    return f'''def check_{tag} : Rule :=
  ⟨"{context or party}", "{party or context}", "{qual}", "{act}", .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = outcome check_{tag}.mode true ↔ e.sameEvent = true ∧
    e.applies check_{tag}.context = .yes ∧ e.party check_{tag}.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_{tag}.action = .yes ∧ qualification check_{tag} e = .yes :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [.{yes}, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .{no}, .pending, .{a}, .{b}] := by rfl'''

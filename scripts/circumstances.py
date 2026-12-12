"""保留带前置条件或事件时点的完整分支，分开核对条件、主体与规范方向。"""
import re
from conditional import SKIP,FILTER,BAD_PREFIX,AVOID,ACTOR,BAD_ACTOR
from branches import EXTRA
from catalogues import BAD as SENSITIVE
from restrictions import BLOCK
from authorizations import ACTOR2

PHASES={'条件':'caseFact','事前':'before','事后':'after','当时':'atEvent','期间':'during'}
FORMS={'应当':'duty','必须':'duty','不得':'ban','可以':'permission'}
NAMES={'duty':'履责','ban':'禁令','permission':'授权'}
KINDS={p+n+'分支核对' for p in PHASES for n in NAMES.values()}
RULE=re.compile(r'([^；。：！？]{3,121}?(?:的|时|后|前|期间|过程中))，([^，；。：！？]{0,54}?)(应当|必须|不得|可以)([^；。：！？]{3,155})[；。]')
HAZARDS=re.compile(SENSITIVE.pattern[SENSITIVE.pattern.index('检疫'):])
EXCLUDE=re.compile(r'另有|除外|但是|除.+外|下列|处分|处罚|罚款|没收|追究刑事|给以|从其|免予|视为|不适用|例外|或者由|或由|前款|前条|本款|上述|仅限|不需要|未经批准|按照前|许可的除外|如有|情形之一|法律责任|另行|必要时|原则上|视情况|特殊情况|依据本条|列举|责令|人民防空|烟花|爆竹|核事故|防空|国防|防疫|保护装置|疾病|遗传|采样|病害|物种|繁育|选育|育种|免疫|菌|养殖技术|防治技术|易燃|爆破|诊疗|职业病|药物|医疗|急救|附件[0-9一二三四五六七八九十]|血液|采血|献血|疾病|医学|手术|试剂|样本|抢救|传染|诊断|急诊|治安|警察|拘留|侦查|防控|反恐|有毒|危害国家安全|紧急避险|押运|防卫|管制|检验检疫|安检|机场净空|安全防范|武装|保卫|泄密|信息安全|保密|专用器械|电击|弹弓|[“”"\\#*<>…:;!?【】①②③④⑤⑥⑦⑧⑨⑩]|[（(][一二三四五六七八九十0-9]+[)）]')
MODAL=re.compile(r'应当|必须|不得|可以|应予|可由|应由|有权|禁止|不准|严禁|必须经|需要由|无须|可以不|无需|不必|须经|方可|不应|不需|还可|亦可|有义务|有责任|可向|也可|应在|应按|可按|应及时|可根据|并可|不再|无需|被认定|依照前|适用前|否则')
BAD_SUBJECT=re.compile('负责|取得|许可|认为|报请|报经|同意|由|批准|规定|以外|应予|要求|提出|依照|仍|依法|各自|不|经|如果|办理|给予|指定|及时|提请|属于|之外|调查|征得|转交|说明|委托|配合|需要|确定|对其|请求|督促')
BAD_LEAD=re.compile(r'^(?:其余|对于上述|前述|其他的|以下|本条|如有|其他情形|有关规定|曾经|其中|并|以及|还|与|或|且|而|否则|除|但|未按前|从而|未按本条)|^(?:违反本条例|违反本办法|违反本规定|违反上述|违反前款)|关于|本条第|其中|如下|第[一二三四五六七八九十百零]+[款项]|未按规定的|未履行上述|[，。]由|，并由|，视|，但|，也|，给予|，予以|，还|，并且|，若|在此期间|届时$|及时$|临时$|同时$|届满前的$|情形的$|之一的$|规定的其他|，其余|，其他|的除外|当时$|，对其|，对该|，由其')
BAD_BODY=re.compile(r'^(?:和|或|而|以外|再由|由其|且|，|的|非|为主|是|、|不|免|视为|按照其|参照前|在前款|在前条|有下列|从其|有以下|，并|作为|若|也|为期|少于|超过|低于|高于|小于|大于|直接适用|参照本条)|，(?:由|经|其他|并由|有下列|除此|也|即|如|未|不|采用|则|其|若|特殊|所需|另|视|对其|申请人|决定|按前|尚|需要|涉及|除此|除|其中|向其|报经|依照前|并报经|时|对于|对于其他|申请人|当事人|且|相关部门|政府|任何|按照前|法律|违反|具体|另行)|[时的后前]，|期间，|过程中，|[及或的和时，、向并后前与为]$|之日起$|以后$|不得不|或者由|后再|情形下|情形之一|对其作出|按照上述|本条第|同一事项|[一二三四五六七八九十百]+款|逾期|待其|另按|其他情形')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or EXCLUDE.search(q) or BLOCK.search(q):return
    lead,actor,word,action=m.groups()
    if BAD_PREFIX.match(lead) or BAD_LEAD.search(lead) or lead.count('，')>2:return
    if MODAL.search(lead+actor) or MODAL.search(action):return
    if actor and (not (ACTOR.fullmatch(actor) or ACTOR2.fullmatch(actor)) or BAD_PREFIX.search(actor) or BAD_ACTOR.search(actor) or BAD_SUBJECT.search(actor)):return
    if word=='不得' and '，' in action:return
    if word=='可以' and action.startswith(('银行','以上','外','为','办理的','会员','个人或者')):return
    if re.search('，[^，]{1,32}?(?:作为|属于|另由|按规定由|是指|以外|应予|应将|有义务|享有)|，按照.+分别审批|，由|，并由|，该|并由|，当事|，申请人|，受理|，以上|，已经|，有关单位|，所需|，其余',action):return
    if BAD_BODY.search(action) or action.count('，')>2:return
    if any(t.count(i)!=t.count(j) for t in (lead,actor,action) for i,j in [('（','）'),('《','》'),('(',')')]):return
    if '，' in action and re.search('，[^，]{1,28}?(?:部门|机关|机构|人民政府|委员会|单位|组织|负责人|人员)(?:负责|应|可|要|须|需|予以|依法|有|在|是|及时|经|确认|提出)',action):return
    phase={'的':'条件','时':'当时','前':'事前','后':'事后','间':'期间','中':'期间'}[lead[-1]]
    if phase=='事前' and lead.endswith(('目前','以前','当前','面前','从前','先前','提前')):return
    if phase=='事后' and lead.endswith(('背后','今后','落后','先后','然后','最后')):return
    return phase+NAMES[FORMS[word]]+'分支核对',lead,actor,word,action

def select(text):
    if '，' not in text or not any(w in text for w in FORMS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,EXCLUDE)):return
    for q in re.findall('[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        data=parse(q)
        if data:return [data[0],q,list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

'''

RESULTS={'duty':('performed','omitted','pending'),'ban':('forbiddenAct','refrained','pending'),
         'permission':('permitted','permitted','permitted')}

def render_clause(tag,kind,quote):
    label,h,a,w,b=parse(quote)
    assert label==kind
    phase=PHASES[label[:2]]
    form=FORMS[w]
    yes,no,unknown=RESULTS[form]
    probes=', '.join('.'+yes if p==phase else '.pending' for p in PHASES.values())
    return f'''def check_{tag} : Rule := ⟨"{h}", .{phase}, "{a}", .{form}, "{b}"⟩
theorem rule_{tag} (e : Evidence) :
    favorable (review check_{tag} e) ↔ supported check_{tag} e :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [{probes}, .{no}, .{unknown}, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl'''

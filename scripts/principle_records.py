"""按同一事项逐个核对明列的原则或工作方针。保留各项原表述和并重、结合等整体关系。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from twin_clauses import BLOCK
LABEL={'series':'并列措施记录核对','plain':'并列工作原则逐项记录','link':'原则的逐项及关联记录','first':'先后原则逐项记录'}
KINDS=set(LABEL.values())
WORD=re.compile('遵循|坚持|遵照|本着|实行|按照|贯彻|遵守|落实|依照|贯彻落实|依据|采取|遵从|执行')
END=re.compile(r'(?:(相结合|相协调|协调发展|相统一|相配合|相衔接|协同推进|有机结合|紧密结合|相融合|相适应|相促进|一体推进|统筹推进|并重|相一致|相互配合|并举|并行|相辅相成))?的(?:基本|工作|总体|重要)?(?:原则|方针|要求|准则)')
DENY=re.compile('：|；|前条|所列|之一|下列|不应|未按|未依|违背|不按照|不坚持|从其|未履行|有权|可以|拒绝|依法查处|有下列|追究|罚|处以|是否|违反|犯罪|有关规定|不得|未依|未能|避免|不能|禁止|违反|强制|鼓励|提倡|有.*规定的|未经|纠正|不符合|不予|无须|有权|不需要|或者|不受|义务的|防止|除.*外|照此|不履行|涉密|保密|军事|武器|火器|军|暴力|传染|检测|危险|生物|中医|医疗|枪|安检|安防|防范|监控|突发事件|防治技术|化学|手术|试验|菌|药|检疫|爆破|打击|治安|戒毒|装备|防御|攻击|演练|应急|事故|侦查|病|医师|警|疫|消防|安全生产|野生动物|防控|养殖|安全技术|安全保护|安全检查|狩猎|炸|反恐|刑法|安全防护|作战|火灾|防治措施|防暴')
def parse(q):
    if not 12<=len(q)<=255 or q.count('。')!=1 or not q.endswith('。'):return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,DENY,BLOCK)):return
    ends=list(END.finditer(q))
    if not ends:
        starts=list(WORD.finditer(q))
        if not starts:return
        start=starts[0]
        if start[0] not in ('坚持','遵循','实行','贯彻','遵守','落实','本着'):return
        lead=q[:start.start()]
        body=q[start.end():].split('，')[0].rstrip('。')
        after=q[start.end()+len(body):-1]
        items=body.split('、')
        if not 3<=len(items)<=12 or len(set(items))!=len(items):return
        if not 2<=len(lead)<=105 or lead.startswith(('未','不','严禁','不得','除','但','如','无','否','所谓','为','非','从其','何为','也','一律')) or lead.endswith(('不','未','要','有无','是否','可','监督','而','与','应予','关于','由','以','进行','需要','不再','正在','足以','组织','鼓励','倡导')):return
        if '原则' in body or '制度' in body or '模式' in body or '方针' in body or '相结合' in body or '为主' in body:return
        if any(not re.fullmatch('[一-龥]{3,9}',v) or re.search('制度|实施|[及和与的或]|法律|标准|人民|部门|负责的|贯彻|实行|坚持|为主|情况|机构|有关|个人|单位|[案区县市人者等权地]$|^(向|有|按照|对|为|以及|从|在|经|由|依照|所|其|各级|应|一个|对其|除|其他|和|或|按|不)',v) for v in items):return
        if len(set(map(len,items)))>2 or max(map(len,items))-min(map(len,items))>2:return
        return LABEL['series'],'series',lead,start[0],items,'',after
    if len(ends)!=1:return
    end=ends[0]
    ops=list(WORD.finditer(q,0,end.start()))
    if not ops:return
    op=ops[-1]
    lead=q[:op.start()]
    body=q[op.end():end.start()]
    rest=q[end.end():-1]
    if rest and not rest.startswith('，') and op[0] not in ('按照','依照','本着','依据'):return
    if body.count('、')<1 or len(body)>154 or len(lead)>115:return
    if lead.startswith(('未','非','无','但','除','不','或者','其他','上述','所称')) or lead.endswith(('未','需','而非','不','何为','有权','安排','有无','非','个','是否','并非','建议','因','由','负责','检查','监督','除','必要','应予','已','可','对','关于','是否','没有','规避','有利于')):return
    if any(z.count('（')!=z.count('）') or z.count('《')!=z.count('》') for z in (lead,body,rest)):return
    if re.search('按照|实行|还应|依据|所称|坚持|倡导|按照|本着|根据|相结合的|，|应当|选举|必须|除|；|且|法律|本条例|规定|需要|进行|应当|政府及其|(?:以及|或者|和|与|、)$|[“”（）《》/0-9]',body):return
    items=body.split('、')
    if not 2<=len(items)<=12 or len(set(items))!=len(items):return
    for x in items:
        if not 2<=len(x)<=23 or x.startswith(('并且','和','或','相结合','对','为','在','的','按照','以及','由','将','有关','有利于','所','从','以工程','到','未','向','包括','必要','其他','按','，')):return
        if x.endswith(('和','与','的','按','将','等','或者','及','同','在','着','区','市','县','各','是','单位','部门','，','地位的','政府的')):return
    typ='link' if end[1] else 'first' if len(items)==2 and items[0].startswith('先') and items[1].startswith('后') else 'plain'
    if typ=='link' and len(items[-1])<2:return
    if typ=='plain' and any(x.endswith(('相结合','相统一','并重','相协调','结合','并举','统一起来','为主的')) for x in items):return
    if typ=='link':items[-1]+=end[1]
    return LABEL[typ],typ,lead,op[0],items,end[0][len(end[1] or ''):],rest
def select(text):
    if not ('、' in text and WORD.search(text)):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '、' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:
            typ,mode,lead,op,items,end,rest=r
            return [typ,q,[len(lead),len(op),len(items),*map(len,items),len(end),len(rest)]]
PUBLIC_PRINCIPLES={'plain':'明示工作方针与并列要求','link':'明示工作方针与协调关系','first':'明示工作方针与排序关系','series':'陈述事项逐项核实'}
PUBLIC_PRINCIPLE_KINDS=set(PUBLIC_PRINCIPLES.values())
KINDS.update(PUBLIC_PRINCIPLE_KINDS)
def principle_clause(q):
    from scoped_acts import balanced
    from consequence_checks import SKIP,EXTRA,FILTER
    if any(r.search(q) for r in (SKIP,EXTRA,FILTER)) or re.search(r'["\\/#*|\x00-\x1f<>\ue000-\uf8ff{}\[\]]|驯养繁殖|人工养殖|国家标准|行业标准|进货查验等|谁经营、谁负责|谁主管、谁负责|繁殖|侦查|反恐|武装|枪|军|暴力|警报|防空|武器|防爆|攻击|物防|技术防范|战备|爆破|病原|微生物|生物技术|生物安全|毒品|毒株|疫苗|细菌|传染|操作技术|实验|样本|防疫|涉密|射击|配制|分离培养|疫病|网络安全|侦测|灭活|病媒|调查技术|消毒|培育|遗传|应急救援技术|检测方法|治疗技术|基因|抗菌|物种|剂量|化学品|外来生物|医疗技术|生物制品|生物防治|应当.*应当|是否|未能|未按|不按|不得|有权|可以|应否|但|除外|另有|违反|不履行|拒绝|不应|按照前|禁止|或者|例外|所称|未坚持|不坚持|不再|视为|下列|是指|也就是说|不能|未依|行为的|之一|（一）|经.*批准|不适用|不予|涉及.*规定的|依法追究|不符合|需经|不属于|有下列|鼓励|程序的|原则上|一般|方可|是否',q):return
    m=re.fullmatch(r'([^；：]{0,117}?)(坚持|遵循|遵守|实行|贯彻落实|贯彻|遵照|本着|执行|落实|采取|实施|按照|建立|健全)([^，：；。]{5,150}?)(的(?:基本|工作|总体|重要)?(?:原则|方针|要求|准则|机制|格局|制度|体系|体制|模式|工作方式))([，,].*)?[。；;]',q)
    if not m:return
    before,op,core,end,tail=m.groups('')
    if not balanced(before) or re.search('不$|未$|认为|没有|无须|不必|[^，]可$|^根据.*的|有义务的|^为了|^为.*的，|应当遵循|遵循|条件下|以外，|尚未|责令|追究|按照.*规定的|国务院规定|与其|以其|不要求|是由|导致|除.*外|未执行|主体是|表现为|没有|不是|不宜|属于|承担|本条例规定|提出|有下列|申请|的规定$|或者|列入',before):return
    if re.search('^(?:、|的|，)|.*[以及与或和、]$|按照|坚持|实行|以.*为|法律|法规|相关规定|依据|根据|依照|前款|应当|必须|或者|可以|建设项目|有下列|主要是|下列|[0-9：，；《》“”()（）]|无效|贯彻|负责的|有关的|依据|以下|决定|有下列|处理的|有关事项|对此|不得',core):return
    if re.search('，(?:但|如|否则|必要时|根据需要|遇有|除|不|视情况|是否|另行)',tail):return
    items=core.split('、')
    if not 2<=len(items)<=14 or len(set(items))!=len(items):return
    if any(not 2<=len(s)<=30 or not balanced(s) or re.search('^[与及和或、]|[和或与及的]$',s) for s in items):return
    joined=bool(re.search('相结合|相统一|协调发展|相适应|相衔接|协同推进|密切配合|相促进|相融合|相协调|相配合|相辅相成|有机结合|并重|并行|并举|统筹推进|紧密结合|互相配合|同步推进|结合$',core))
    ordered=bool(re.search('先.{1,14}后|先行后|先.*再|后.*先',core))
    if joined and ordered:return
    mode='link' if joined else 'first' if ordered else 'plain' if end.endswith(('原则','方针','要求','准则')) else 'series'
    return PUBLIC_PRINCIPLES[mode],mode,before,op,items,end,tail

def principle_select(text):
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    for q in re.findall(r'[^。；;]+[。；;]',x):
        if '、' not in q or x.count(q)!=1:continue
        r=principle_clause(q)
        if r:
            name,mode,before,op,items,end,tail=r
            return [name,q,[len(before),len(op),len(items),*map(len,items),len(end),len(tail)]]

INTRO='''import LocalLaw.PrincipleRecords

/- 原文按顿号分组，保留每项内的连词和限定。适用范围、实际语义及例外由外部核实。
出现明确的结合、并重或先后表述时，另核对该表述实际修饰部分的关系，不推定所有项目两两关联。
此处核对是否有逐项记录，不由此认定取得成效或其他义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PrincipleRecords
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,mode,lead,op,items,end,rest=principle_clause(quote) if kind in PUBLIC_PRINCIPLE_KINDS else parse(quote)
    assert kind==typ
    labels=', '.join('"'+x+'"' for x in items)
    a,b=('wrongRelation','pending') if mode=='link' else ('recorded','recorded')
    c,d=('wrongRelation','pending') if mode=='first' else ('recorded','recorded')
    return f'''def check_{tag} : Rule :=
  ⟨"{quote}", [{labels}], .{mode}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .recorded ↔ e.scope check_{tag}.passage = .yes ∧ e.sameCase = .yes ∧
      check_{tag}.items ≠ [] ∧ (∀ x ∈ check_{tag}.items, e.item x = .yes) ∧
      relationFact check_{tag} e = .yes :=
  recorded_iff check_{tag} e
example : tests check_{tag} =
    [.recorded, .outside, .pending, .unrelated, .pending, .empty, .gap, .pending,
     .{a}, .{b}, .{c}, .{d}] := by rfl'''

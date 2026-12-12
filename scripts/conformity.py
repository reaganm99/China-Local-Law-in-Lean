"""核对所引规则与行为的关系。直接符合、依规办理和考虑事实分别取证。"""
import re
from circumstances import SKIP,FILTER,AVOID,EXTRA,HAZARDS,EXCLUDE,BAD_PREFIX,BAD_LEAD,MODAL
from guidance import VERB
from qualifiers import VERB as VERB2
TYPES={'遵守':'observe','执行':'observe','符合':'matchRule','满足':'matchRule','遵循':'principle','坚持':'principle',
       '按照':'applyRule','依照':'applyRule','依据':'applyRule','根据':'basedOn','结合':'consider'}
NAMES={'observe':'遵守执行核对','matchRule':'符合要求核对','principle':'原则适用核对',
       'applyRule':'依规办理核对','basedOn':'办理依据核对','consider':'结合因素核对'}
KINDS=set(NAMES.values())
RULE=re.compile(r'([^。；：！？]{0,103}?)(应当|必须)('+'|'.join(TYPES)+r')([^。；：！？]{2,144})[；。]')
BASIS=r'(?:有关规定|相关规定|的规定|规定的标准|规定的程序|规定的要求|规定的条件|规定的权限|规定的期限|规定|标准|程序|规程|职责分工|分工|权限|职责|准则|原则|规范|要求|政策|制度|办法|条件|规划|计划|预案|方案|法律法规|法律|法规|规章|约定|协议|条例|规则|标准和规范|决定|规定的内容|规定的时限|期限|范围|意见|项目|标准的规定|指标|约束|目录|设计|》)'
FACTS=r'(?:情况|需要|需求|实际|特点|状况|条件|进度|程度|要求|原则|职责|分工|结果|能力|状况|意见|建议|数量|标准|目标|规划|特点|水平|范围|规定|计划|因素|趋势|形势|布局|特点|定位|变化|用途|规模|规定的要求|方案|方向)'
TAIL=re.compile(BASIS+'$')
GIVEN=re.compile('(?:'+BASIS+'|'+FACTS+')$')
LINK=re.compile(r'([^，]{2,80}?'+BASIS+r')([^，]{3,88})')
BAD=re.compile(r'上述|前述|以下|款|本条第|条中|各项情形|选择其一|参照|另行|不需|无需|不受|至少|以外|免除|内的规定|指定的其他|规定之外|有关情形|列举|其他情形|中有|属于|情形之一|规定的其他|不适用|主要有|之一|的除外|前条|同时符合|，其|规定中|采取下列|强制性措施|前项|依法追究|期限届满|报经|依法认定|违反|，则|，未|，不|，如|，另|，其中|，由|除非|，但|法定情形|办理的|参照执行|标注|视为|，经|，申请人|合同中|同一事项|，并由|方可|，未经|并由|未按|不符合|权益受到|，每|所称|，其他|之一的|列明|其他要求的|，该|，有下列')
FRAG=re.compile(r'^(?:的|及|与|向其|等|并|由|、|而|随着|在其|以|但|根据|按|相同|以及|同时|和|于|或|为主|将其|对其|是|其|关于|自|不|按其|按照其|未|予以免|如|另|为|无|该|就|与其|本款|其他|所|在前|另有|和其他)|[的与和或向以及为并、时后前]$|期间$|以内$|之日起$|^[一二三四五六七八九十百]+日|以上$|限于|，|^同时|^这|^上述|^以下|^符合下|的规定的')
MISREAD=re.compile('规定办理|规定向|规定对|规定将|规定在|规定由|规定经|规定按|规定缴|规定组织|规定采取|规定设置|规定进行|规定申请|规定建立|规定制定|规定制定|的要求办理|条件实施|规定提供|规定执行|规定报|标准确定|标准建设|规定实行|规定编制|规定使用|予定|公开有关|规定配备|规定规划|要求制定|规定建设|规定设立|规定落实|规定履行|规定参加|规定报告|的规定完成|规定编报|规定做好|规定履行|规定修建|规定开展|规定申报|规定提交|要求开展|要求进行|要求设置|职责做好|规定做好|分工做好|分工负责|规定确定|规定支付|规定缴纳|要求编制|规定编报|规定予以|的要求组织|条件确定|规定签订|的要求设置')
def parse(q):
    m=RULE.fullmatch(q)
    if not m or EXCLUDE.search(q) or BAD.search(q):return
    lead,word,verb,body=m.groups()
    form=TYPES[verb]
    if MODAL.search(lead+body) or BAD_PREFIX.match(lead) or BAD_LEAD.search(lead) or lead.count('，')>2:return
    if lead.endswith(('对其','不','并','时也','同样','以及','或者','依照','因','也可以','从','转为','前述')):return
    if form in ('observe','matchRule','principle'):
        basis=body
        comma=action=''
        if '，' in body or not TAIL.search(basis):return
        if form=='principle' and not basis.endswith(('原则','要求','规则','规范','准则','标准')):return
    else:
        basis,comma,action=body.partition('，')
        if not comma or not GIVEN.search(basis):
            m=LINK.fullmatch(body.split('，')[0])
            if not m:return
            basis,action=m.groups()
            if body!=basis+action:return
            comma=''
        if not (VERB.match(action) or VERB2.match(action)) or len(action)<4 or FRAG.search(action):return
        if action.endswith(('部门','人民政府','组织的','条件下','办理的','机关','单位','权限内','期限内','工作中','范围内','的要求')):return
    if not lead or re.search('(?:标准|规划|规定|要求|职责|原则|程序|意见|实际|方案|计划|分工|需要|权限)(?:办理|核定|进行|组织|制定|建立|编制|设立|推行|明确|落实|公布|实施|设置|履行|开展|推进|确定|采取|完善|安排|保障|加强|规划建设|做好|分别办理|加快|配置|建设|提供|缴纳|划定|征收|收取|负责|承担|实行|申请|发放|执行|设定|申报|纳入|报送|保存|落实|报请|使用|按时|对|向|将|及时|严格|依法)',basis):return
    if len(basis)<2 or FRAG.search(basis) or MISREAD.search(basis):return
    if any(t.count(i)!=t.count(j) for t in (lead,basis,action) for i,j in [('（','）'),('《','》'),('(',')')]):return
    return NAMES[form],lead,word,verb,basis,comma,action

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,EXCLUDE)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=RULE.match(sentence)
        if not m:continue
        prefix=sentence[:m.start(4)]
        body=m[4];a=body.split('，')
        for n in (1,2):
            if len(a)<n:continue
            q=prefix+'，'.join(a[:n])+('，' if n<len(a) else sentence[-1])
            if x.count(q)!=1:continue
            data=parse(q)
            if data:return [data[0],q,list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

'''

def components(mode,basis):
    if mode=='principle' and basis.endswith('的原则') and not re.search('或者|以及|结合|[与和或及等的]|为主|为辅|为先|并重|统一|协调|并举|兼顾|相互',basis[:-3]):
        parts=basis[:-3].split('、')
        if 2<=len(parts)<=10 and all(re.fullmatch('[一-龥]{2,9}',x) for x in parts) and len(set(parts))==len(parts):
            return parts
    return [basis]

def render_clause(tag,kind,quote):
    import json
    label,h,word,verb,basis,comma,task=parse(quote)
    assert label==kind
    mode=TYPES[verb]
    items=components(mode,basis)
    tests=', '.join('.met' if k==mode else '.pending' for k in NAMES)
    place=re.match(r'^(?:凡在|在|凡)?((?:本省|本市|本县|本自治州|本自治区|自治区|本州|我省|本区)行政区域内)',h)
    region=f'some "{place[1]}"' if place else 'none'
    area='.outside' if place else '.met'
    act=f'some "{task}"' if task else 'none'
    missing='.unmet' if task else '.met'
    return f'''def check_{tag} : Rule := ⟨"{h}", {region}, .{mode}, "{basis}",
    "{items[0]}", {json.dumps(items[1:],ensure_ascii=False)}, {act}⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .unmet ↔ gap check_{tag} e :=
  gap_iff check_{tag} e
example : tests check_{tag} =
    [{tests}, .unmet, {missing}, .pending, .pending, .outside, .pending, {area}] := by rfl'''

"""核对明确的衔接、协调及有外部依据的行为要求。"""
import re
from conditional import SKIP, FILTER, STOP, AVOID, BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from measures import BAD
from catalogues import BAD as SENSITIVE
MODES={'按照':'遵照依据核对','依据':'遵照依据核对','根据':'遵照依据核对','依照':'遵照依据核对','按':'遵照依据核对',
       '通过':'明示途径核对','采取':'明示途径核对','采用':'明示途径核对','结合':'结合情形核对','立足':'结合情形核对'}
REL={'相协调':'协调关系核对','相适应':'适应关系核对','相衔接':'衔接关系核对','相一致':'一致关系核对','保持一致':'一致关系核对','相统一':'统一关系核对','相结合':'结合关系核对','相匹配':'匹配关系核对','相配套':'配套关系核对','相符合':'符合关系核对'}
KINDS=set(MODES.values())|set(REL.values())
LEAD=r'([^。；：！？]{0,90}?)(应当|必须)'
TWO=re.compile(LEAD+r'(按照|根据|依据|依照|按|通过|采用|采取|结合|立足)([^，。；：！？]{2,90})，([^，。；：！？]{3,94})[，。；]')
LINK=re.compile(LEAD+r'(与|同)([^，。；：！？]{2,96}?)('+'|'.join(REL)+r')[，。；]')
SINGLE=re.compile(LEAD+r'(按照|根据|依据|依照|按|通过|采用|采取)([^，。；：！？]{2,74}?)((?:执行|实施|进行|办理|开展|处理|核算|支付|使用|缴纳|确定|申报|管理|设立|公布|录取|组织实施|制定|推进|落实|评估|建设|报送|公开|验收|编制|核发|履行|征收|给予|核定|安排|收取|采购|安装|选聘|收集|提供|公示|告知|审查|审定|审议|表决|审计|实施监督|登记|予以|加强|保护|保障|支持|防止|减少|改善|鼓励|促进|完善|规范|提高|维护|推动|解决|引导|帮助|确保|加快|宣传|建立|组织|选择|决定|报批|调整|申请|认定|参加|补偿|设置|补助|培训|提交|报告|通报|向社会公布|采取)[^，。；：！？]{0,68})[，。；]')
BASIS=re.compile('(?:标准|规定|办法|规划|方案|要求|法律|法规|规章|程序|条件|权限|实际|特点|情况|需求|需要|意见|计划|职责|顺序|原则|比例|制度|规则|章程|规范|政策|指标|协议|合同|约定|时间|期限|结果|范围|调查|目录|目标|数额|限额|形式|费用|技术规范|分工|变化|状况|责任|内容|决定|性质|职责范围|名录|通知|清单|指引|方法|规模|能力|水平|数量|资格|职权|安排|定额|进度|设计|时限|布局|精神|职能|结构|职务|规程|分类|时序|任务|基础|顺位|类别|文本|预算|用途|成本|标准和要求|人口|报告|证明|结论|时点|条例|文件|方式|发展|要素|调整|合同约定|等因素|因素|特点和实际|方向|实际情况|地理环境|当地实际|工作需要|地域特色|资源优势|市场需求|区位特点|国土空间规划|总体规划|市情|省情|习惯|特色|区位条件|依据|进展|人口数量|管理权限|管辖范围|承载能力|环境|经济社会发展|复核意见|判决|裁定|批复|地域特点|惯例|规范性文件|调查结论|原判|相关法律法规|规章制度|法规和规章|法律法规|《[^》]+》)$')
WAY=re.compile('方式|渠道|途径|手段|办法|形式|程序|方法|措施|机制|制度|模式|平台')
FRAG=re.compile(r'^(?:和|并|及|与|或|，|、|另|的|其余|将其|应当|并且|则|以及|为主|加强与|发挥其|不能|一并|同时)|[及与或的并和为将按、向后前]$|之日起|期间$|以内$|以上$|未按照|前款|除外|根据其|违反|不得|超过|第[一二三四五六七八九十百]+条|前项|上述|其中')
def parse(q):
    m=LINK.fullmatch(q) or TWO.fullmatch(q) or SINGLE.fullmatch(q)
    if not m or BLOCK.search(q) or BAD.search(q):return
    lead,word,verb,basis,act=m.groups()
    if SENSITIVE.search(q) or STOP.search(lead+basis+act) or BAD_PREFIX.match(lead) or lead.count('，')>2:return
    if re.search('责令|违反|认定为|规定的其他|追究|督促其|未按|免予|从其|未能|有以下|[（(]$',lead):return
    if FRAG.search(basis) or FRAG.search(act):return
    if any(t.count(i)!=t.count(j) for t in (lead,basis,act) for i,j in [('（','）'),('《','》'),('(',')')]):return
    if m.re is LINK:
        if any(term in basis for term in REL) or '、与' in basis:return
        return REL[act],lead,verb,basis,'',act
    if verb in ('采取','通过','采用'):
        end=WAY.search(basis)
        if not end or end.end()!=len(basis):return
    elif not BASIS.search(basis):return
    if re.search('^(的|与|和|及|向|之|等|有关的|各类规定的|[、，])|应由|执行的|各自职责|及其|规定的时限内|在.+?前$|采取相关措施后|[的或及为及后向]$',act):return
    if not lead and len(act)<=2:return
    if m.re is TWO:
        if re.search('依照|按规定|等方式|报告|进行|并向|经批准|向社会|的规定执行|的人|依法|应由|组织实施|并于|制定本|另予|对应|及相关要求',act[:2]):return
        if len(act)<4 or act.startswith(('经','由','在','对其','以','按照','根据','结合','采取','依照','依托','按','依据','通过','会同','充分考虑','兼顾','统筹考虑','遵循','坚持','并','逐步','按照')):return
    elif re.search('执行|实施|开展|给予|收取|组织|落实|办理|通知|申报|确定|审议|公布|设立|制定|提供|加强|登记|核定|征收|收集|安装|公示|保护|处理|使用|支付|缴纳|提出|进行|建立|管理的|申请|设置|落实|办理|采取',basis):return
    return MODES[verb],lead,verb,basis,'，' if m.re is TWO else '',act

def select(text):
    if '应当' not in text and '必须' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(r.search(x) for r in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall('[^。；]+[。；]',x):
        if BAD.search(part) or BLOCK.search(part):continue
        for exp in (LINK,TWO,SINGLE):
            m=exp.match(part)
            if not m or x.count(m[0])!=1:continue
            data=parse(m[0])
            if data:return [data[0],m[0],list(map(len,data[1:]))]

INTRO = '''import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

'''
TYPES={'遵照依据核对':'source','明示途径核对':'means','结合情形核对':'circumstance'}
def render_clause(tag,kind,quote):
    label,lead,marker,basis,comma,act=parse(quote)
    assert kind==label
    mode=TYPES.get(kind,'relation')
    cases=', '.join('.met' if mode==k else '.pending' for k in (*TYPES.values(),'relation'))
    mid='.met, .met' if mode=='relation' else '.omitted, .pending'
    return f'''def check_{tag} : Rule := ⟨"{lead}", .{mode}, "{marker}", "{basis}", "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .met ↔ fulfilled check_{tag} e :=
  met_iff check_{tag} e
example : tests check_{tag} =
    [{cases}, {mid}, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl'''

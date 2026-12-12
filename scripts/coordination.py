"""核对会同、协助与配合的主体和任务，仅识别明列双方的结构。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID,BAD_PREFIX
from guidance import VERB
from qualifiers import VERB as MORE
LINKS={'会同':'joint','协助':'assist','配合':'cooperate','协同':'coordinate','联合':'combine'}
FORMS={'应当':'duty','必须':'duty','应当由':'duty','应由':'duty','由':'assignment','可以':'option','可以由':'option','可由':'option'}
NAMES={'assignment':'分工核对','duty':'办理义务核对','option':'办理许可核对'}
KINDS={x+y for x in LINKS for y in NAMES.values()}
ORG=r'(?:人民政府|政府|行政部门|主管部门|有关部门|部门|行政机关|机关|工作机构|单位|组织|委员会|办公室|管理局|人民法院|人民检察院|法院|检察院|街道办事处|办事处|机构|企业|学校|工会|代表团|妇女联合会|残疾人联合会|协会|工商业联合会|商会|团体|公司|村民小组|行业组织|管理处|工作站|人民团体|部门和单位|管理部门|服务中心|管理中心|新闻媒体|公共服务机构|专家|相关部门|其他单位|管理委员会|执法机构|执法部门|居民委员会|有关方面|各有关部门|人民代表大会|常务委员会|人大常委会|代表大会|常委会|专门委员会)'
JOINT='('+'|'.join(LINKS)+')'
FIRST=r'([^，；。：！？]{0,56}?'+ORG+')'
WITH=r'([^，；。：！？]{0,65}?'+ORG+')'
SCOPE=r'((?:[^。；：！？]{2,82}，)?)'
TASK=r'(，?)([^。；：！？]{2,139})[。；]'
DIRECT=re.compile(SCOPE+FIRST+'(应当|必须|可以)'+JOINT+WITH+TASK)
NAMED=re.compile(r'([^。：；！？]{0,110}?)(应当由|应由|可以由|可由|由)'+FIRST+JOINT+WITH+TASK)
LEAD=re.compile('通过|授予|委托|提请|组织的|指定|督促|责令|对其|要求|确定|帮助|配合|协助|接受|申请|提出|授权|推荐|负责|按照|根据|依照|举办|设立|规定|其余|其中|以及其他|应当|必须|批准|经由|向|进行|意见|所属的|应由|由|实施|经办|核实|工作的|同意|不能|不得|项目的|经其|依托|有关的部门|管理的|需经|同级的|报送|责成|统一|协调|协同|共同')
BAD_ORG=re.compile(r'^(?:负责|应|由|拟|其|并|的|经|或者|、|和|与|按|将|就|不得|非|依|同其|为|其他的|在|对|从|临时|参与|本条|接受|授权|原告|被告|所涉|必要|经办|建立|当事|采用|下列|如|通过|提出|报请|协助|会同|联合|指导|进行|履行|设立|委托)|采取|制定|开展|组织开展|组织实施|监督检查|审定|编制|同意|实施|组织的|作出|给予|办理|负责的|规定的|申请|委托|报请|指定|提供|配合|在本|所属的|履行|建立|组织对|指导|涉及|的职责|由|须经|授权|根据|被委托|或者由|以及其他有关规定|听取|必要时|需要|认为|应当|不得|可以|必须|参与|另行|确定|主管的|按照|提出|批准|移送|接到|查处|组织推动')
SUSPECT=re.compile(r'应当|必须|禁止|严禁|不得|有权|不予|无权|自愿|法律另|另行|免予|免除|但|例外|视情|一般由|可以|如有|适用本|前款|前项|本条|前条|下列|[^一二三四五六七八九十]款规定|不再|依法追究|追究责任|罚款|处罚|处分|给予警告|由其|或者由|或由|也由|另由|应由|按其|方可|责令|必要时|根据需要|临时决定|受理后|以上规定|另有|不适用|同时符合|具体负责.*机关|任免|受委托|征得|未经|分工负责|违法的|违反|未按|未履行|侦查|血液|户口侦查|涉案|警用|拘留|危险物品|军|易燃|保卫|防空|安防|烟花|爆竹|应急操作|消防救援|安全防范|安检|危险化学|致病|防疫|疾病|兽医|职业病|动植物|野生动物|采集标本|药品|实验|抗生素|生物|疫苗|菌|毒素|毒品|网络安全|[;:!?【】①②③④⑤⑥⑦⑧⑨⑩]')
START=re.compile(r'^(?:共同|负责|具体负责|联合|依法|组织|开展|做好|承担|依法对|根据|依照|按照|在|向|对|就|将|确定|调查|审查|报请|审定|管理|监督|核实|结合|检查|参与|指导|提出|履行|协商|商定|查处|依法查处|推进|进行|编制|制定|建设|拟订|建立|加强|完善|支持|落实|研究|组织实施|划定|处理|保护|维护|设立|督促|实行|统筹|查验|对本|发布|审议|对该|分别|共同做好|总结|促进|协同|送交|评估|制定并|保障|查明|处理|救助|就有关|定期|履行职责|执行|及时|宣传|引导|教育|查处|验收|受理|通知|协调|做好相关|开展有关|帮助|清理|对有关|报送|统计|办好|安排|依法履行|制订|提供|加强对|参加|行使|推动|审查|指导和|认定|申报|办结|共同承担|解决|公布|做好本|督促检查|办理|采取|予以|组织协调|促进|积极)')

def parse(q):
    if BAD.search(q) or len(q)>260:return
    if m:=DIRECT.fullmatch(q):
        context,lead,word,mode,second,comma,task=m.groups()
    elif m:=NAMED.fullmatch(q):
        context,word,lead,mode,second,comma,task=m.groups()
        if context.endswith(('应','需','可','还','须','或','不','理由','自由','再','经','其','法','和','也','交','必须','亦','且','原则上','委托','责成','分工','通过','之后','建议','一并','先','均','要')):return
    else:return
    if not context and not lead:return
    if any(SUSPECT.search(t) for t in [context,lead,second,task]):return
    if BAD_PREFIX.match(context) or LEAD.search(lead) or BAD_ORG.search(lead) or BAD_ORG.search(second):return
    if context.count('，')>2 or task.count('，')>2 or lead==second:return
    if any(t.count(a)!=t.count(b) for t in [context,lead,second,task] for a,b in [('（','）'),('《','》'),('(',')')]):return
    if len(task)<3 or not (START.match(task) or VERB.match(task) or MORE.match(task)):return
    if re.search(r'^(?:工作人员|负责人|管理部门|管理机关|管理机构|建立的|设置的|开展的|管理的|工作机构|行政部门|主管部门|联合会|行业协会|组织的|工作部门|组织实施的|建设部门|建设单位|管理单位|组织、|管理人员|管委会|组织和|组织或者|管理委员会|组织等|组织机构|管理局|调查组|监督机构|交通部门|组织以及|负责人的|管理中心|教育部门|建设行政主管部门|管理处|监督管理部门|法律规定)|[、的与及时前后并向为]$|，(?:由|或者|但|其|未经|且由|其他|申请人|相关部门)|(?:的|时|后|前|期间)，|[，；]另|，并由|需要时|，报经|，经.+同意|，报.+批准|，有关部门|，当事人|过程中$',task):return
    if any(v in lead for v in LINKS):return
    if any(t in second for t in ('共同','分别','听取','参加','组织开展','同意','确定','牵头','配合','举办','办理','组织实施','组织有关')):return
    if q.count(mode)>1:return
    return mode+NAMES[FORMS[word]],context,lead,word,mode,second,comma,task

def select(text):
    if not any(v in text for v in LINKS):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for q in re.findall(r'[^。；]+[。；]',x):
        if x.count(q)!=1:continue
        info=parse(q)
        if info:return [info[0],q,list(map(len,info[1:]))]

INTRO = '''import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

'''

def render_clause(tag,kind,quote):
    label,c,actor,word,mode,partner,comma,task=parse(quote)
    assert label==kind
    relation=LINKS[mode]
    form=FORMS[word]
    direct={'duty':'fulfilled','assignment':'assigned','option':'optional'}[form]
    probes=', '.join('.'+direct if w==mode else '.otherArrangement' for w in LINKS)
    negative='.notFulfilled, .pending' if form=='duty' else f'.{direct}, .{direct}'
    return f'''def check_{tag} : Rule := ⟨"{c}", "{actor}", .{form}, .{relation}, "{partner}", "{task}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = outcome .{form} (e check_{tag}).performed ∧
      outcome .{form} (e check_{tag}).performed ≠ .pending ↔
    corresponds check_{tag} e ∧ outcome .{form} (e check_{tag}).performed ≠ .pending :=
  review_iff check_{tag} e
example : tests check_{tag} =
    [{probes}, {negative}, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl'''

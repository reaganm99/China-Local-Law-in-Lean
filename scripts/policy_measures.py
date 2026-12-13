"""核对地方条文中明示的工作措施。每个动词分别取证，不将目标已实现作为实施措施的证据。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from record_sets import ENDINGS
from twin_clauses import BLOCK,MODAL
VERBS=('鼓励 支持 引导 倡导 扶持 促进 推动 加强 完善 建立 健全 推进 大力发展 发展 保障 保护 推广 维护 培育 实行 统筹 开展 规范 加快 落实 提倡 组织 实施 倡导 采取 加大 推行 深化 依法保护 弘扬 提升 发挥 优化 制定').split()
VERBS=tuple(dict.fromkeys(VERBS))
ACTOR=tuple(set(ENDINGS)|set('本省 本市 本区 本县 本旗 本州 本自治区 本行政区域 国家 本经济特区 经济特区 自治州 自治县 自治区 市区 自治旗 自治地方 省 市 县 区 旗 盟 本市各级人民政府 本省各级人民政府 主席团 建设单位 行业协会 人民团体 事业单位 社会组织 自治组织 立法机关 公共机构 有关单位 有关部门 经营者 媒体 新闻媒体 学校 高等学校 单位 人民政府及其有关部门 工会 政协 街道 乡镇 管委会 第三方机构 企事业单位 企事业组织 职能部门 行政机关 社会 本区域'.split()))
BLOCKED=re.compile(r'受法律保护|受.*保护的|合法权益受|权益不受|由.*负责|所需经费|所需费用|在.*领导下|受国家保护|种质|品种选育|病原|有害生物|种苗|试剂|受保护|制备|防治技术|繁育|培养基|菌|前条|前款|所称|本条所|本项|下列|之一|条件下|法律责任|另有|给予处分|以下情形|违反|构成犯罪|其中|不得不|新型毒品|动物|植物病|农药|基因|实验室|饲养|养殖|移植|药品|医疗|疫情|血液|解剖|疾病|疫苗|沼气|安防|监控|公安|化工|管制|防空|战备|安全生产|公共安全|危险|军事|防护|刀具|防范技术|交通事故|伤亡|爆破|感染|免疫|有害生物|病虫|安全技术|生物|制毒|[;；：:《》“”"！？]|不予|除外|免除|有条件的除外|补作|不适用|其他.*除外|不具备|禁止性|限期|不履行|申诉|享有|执法检查|药|感染|病毒|制剂|制备|农作物品种|毒|器械|人体|武器')
ADVS=('依法','进一步','积极','大力','逐步','切实','合理','科学','持续','不断','全面','分别','优先','共同','有效','着力','统筹','按照职责','根据需要','有序','认真','及时','适时','鼓励性','定期','重点','统一','还','也','应当','必须')
JOIN=('并且','并','、','和','与','以及','及')
BAD_ACTOR=re.compile('种质|及其他社会|民事|与法人|受|要求|选择|推荐|通过|组织的|依据|结合|按照|根据|代表的|需要|依法对|属于|指导|负责|协助|协调|鼓励|引导|支持|制定|有关规定|同意|审批|管理的|参与|建设的|经批准|授权|获得|帮助|具有|享有|对其|各自|提出|禁止|附属|为主|外的|推动|及其所|审议|申请|保护的|责成|发生|由|对|未按|的规定|经审查|加强|督促|应当|必须|则|另有|拟定|促进|组织召集|有关要求|会同')
def parse(q):
    if q.count('。')!=1 or not q.endswith('。') or not 9<=len(q)<=174:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK,BLOCKED)):return
    marks=list(MODAL.finditer(q))
    if len(marks)>1 or marks and marks[0][0] not in ('应当','必须'):return
    if q.startswith(('不','无','另','本条例','前','应','所称','未经','除','其余','或','是','未','对','由','为','在','向','以','经','各类','鼓励和引导各级人民政府')):return
    poss=[]
    for s in [m.start() for m in re.finditer('|'.join(VERBS),q)]:
        if s>72:break
        head=q[:s]
        if '，' in head[:-1] or '；' in head:continue
        pre=head.rstrip('，')
        adv=''
        for _ in range(2):
            z=next((w for w in ADVS if pre.endswith(w)),None)
            if not z:break
            adv=z+adv;pre=pre[:-len(z)].rstrip('，')
        if pre and (not pre.endswith(ACTOR) or BAD_ACTOR.search(pre) or pre.startswith(('部分','只有','少数','委托','通过','拟','其他','由','包括','应当','其他有关'))):continue
        if pre and pre[-1] in '省市区县旗盟' and pre not in ('自治区','本省','本市','本县','本区','本旗','本自治区','经济特区','自贸试验区','本经济特区','自治县','省','市','县','区','旗','盟','本区域','本行政区域','本自治县','本自治旗','本自治州','本市、区县'):continue
        if pre.endswith('社会') and pre!='社会':continue
        if not pre and head:continue
        rest=q[s:-1]
        verb=next(v for v in VERBS if rest.startswith(v))
        if not pre and verb not in ('鼓励','支持','倡导','提倡','引导'):continue
        if pre and len(pre)==1 and pre not in '省市区县旗盟':continue
        if '应当' in rest or '必须' in rest:continue
        act=rest[len(verb):]
        join=second=''
        for link in JOIN:
            if not act.startswith(link):continue
            nxt=next((v for v in VERBS if act[len(link):].startswith(v)),None)
            if nxt:
                join,second=link,nxt
                act=act[len(join)+len(second):]
            break
        if verb in ('组织','发展','实施','保护','建立','维护','开展','保障','制定','加强','落实','规范','采取','实行','大力发展') and not adv and pre and pre not in ('自治区','本省','本市','本县','本区','本旗','本自治区','经济特区','自贸试验区','本经济特区','自治县','省','市','县','区','旗','盟','本自治县','本自治州','国家') and not pre.endswith(('政府','部门','管理局','管理机构','主管机关','管理委员会','代表大会','委员会','人大常委会','工会','办事处','工作机构','办公室','主席团','教育机构','学校','理事会','常务会议')):continue
        if re.search('^(?:领导下|主管|范围|区域|主管部门|遇有|行政主管|职能|部门|单位|机构|改革|委员会|计划|职责|目标|条例|规划|办法|规则|细则|权利|组织者|经费|情况|工作机构|工作部门|工作由|经费由|项目的|工作应|制度由|工作以|管理机构|工作遵循|工作坚持|标准|保护区|规划区|站|工程的|活动的|之间|人员|和改革|工作所需|和支持的|组织和个人|、个人|的|者|机构或|工作是|工作在|工作包括|的职责)',act):continue
        if '权利受' in act or '的合法权益受' in act or '享受国家' in act:continue
        if second==verb or len(act)<4 or len(act)>124:continue
        if act.startswith(('和','与','以及','、','并','或','的','及','，','等','制度的','对象的','责任的','工作由','区域内的','或者','情况的','委员会','执法部门')):continue
        if act.endswith(('的','之日起','除外','前','之后','后','时','、','，','及','以及','为主','为','以下','以上','以内','的规定')):continue
        if re.search('的，|时，|前，|后，|，由|，应|，对其|，另|，但|，各|，其他|，本|，省|，县|，市|，可以|，有权|，政府|，有关|，按照|，共同|，经|，可|自愿原则|，未|，则|负责|有下列|情况，|，其|，若|，拟|的范围|，以便|部门规定|，必要时|按照规定报|，任何|规定的除外',act):continue
        if act.count('，')>4 or any(s.count('（')!=s.count('）') for s in (head,act)):continue
        poss.append([head,verb,join,second,act])
    if len(poss)!=1:return
    head,verb,link,second,act=poss[0]
    return ('两项措施逐项核对' if second else '工作措施与目标分列核对'),head,verb,link,second,act
KINDS={'两项措施逐项核对','工作措施与目标分列核对'}
ANY=re.compile('|'.join(VERBS))
def select(text):
    if not ANY.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not ANY.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

# 只核对原文开头明示的工作措施。拆出并列动词前确认它们共用同一对象。
LOCAL_LABEL='地方行动与政策成效分开记录'
LOCAL_PAIR='同一事项的两项地方行动记录'
LOCAL_KINDS={LOCAL_LABEL,LOCAL_PAIR}
KINDS.update(LOCAL_KINDS)
AREA=re.compile(
    r'(?:(?:本市|本省|本区|本县|本自治区|本自治县|本自治州|本州|本旗|自治州|自治县|自治区|经济特区|本经济特区|特区|示范区|开发区|自贸试验区|高新区|新区|'
    r'[^，；：。]{0,65}?(?:人民政府|部门|机关|委员会|办公室|机构|街道办事处|办事机构|协会|工会|学校|高校|企业|社会组织|单位|人民团体|理事会|管理局|村委会|居委会|代表大会))'
    r'(?:积极|大力|重点|依法|逐步|全面|统筹推进|着力|进一步|持续|优先|鼓励并|共同|联合|协同|不断|适时|有序)?|(?:积极|大力|逐步|重点|依法|着力|持续|进一步)?)')
MEASURE=re.compile(
    r'鼓励|倡导|提倡|支持|引导|扶持|加强|加快|建立健全|建立|健全|完善|促进|推进|推动|统筹|优化|加大|加快发展|深化|培育|'
    r'推广|开展|保障|落实|弘扬|维护|提升|加大|推行|实施|实行|制定|采取|组织开展|编制|明确|探索|规划建设|协调|改革|发挥|健全完善|强化|坚持|设立|建设|发展')
AREA_BAD=re.compile(
    r'^(?:由|在|依|将|从|未经|对|凡|因|为|向|属于|经|当|其|除|接受|按|以|禁止|有关规定|报|涉及|并|有下|申请|经由|通过|至|给|本条例|自本|其他|指|'
    r'根据|授权|督促|委托|负责|会同|本级.*决定)|依照|按照|依法设立|具有|应当|可以|通知|报请|实施的|提交|提出|责令|批准|组织实施|代表大会通过|'
    r'指定|进行|给予|决定|分工|申请|针对|委托|领取|选举|管辖|规定的|接受|办理|承担|完成|鼓励并|同意|负责|牵头|对|认定|统一|经费|经批准|派出|'
    r'确认|采取|协助|告知|要求|负责|属于|，|不再|不是|由|所指|分别|受理|及其工作人员')
ACTION_BAD=re.compile(
    r'应当|必须|不得|可以|有权|严禁|禁止|未按|不应|不予|前款|前条|所称|应由|不适用|属于|应予|违反|下列|另有|除外|但|无须|'
    r'的，|后，|时，|前，|，由|，经|，则|，不|，若|，未|，另|，现|，如|，可|，该|，其|，根据|，其他|，依法由|，按照|，由其|，给予|，属于|，本|，省|，市|，县|，区|，各|，有关部门|，对其|，有权|责令|处罚|罚款|处分|'
    r'安全技术|设备安装|安全防护|涉军|部队|战斗|战术|防暴|防范机制|消防通道|消防站|感染|育种|病虫害|病媒|防治技术|疫|消杀|采血|病害|诊疗|实验|疗法|操作规范|繁育|军事|药物|培养基|应急救援设备')
def local_parse(q):
    from scoped_acts import plain_clause,balanced
    if not plain_clause(q) or q[-1] not in '。；' or ACTION_BAD.search(q):return
    for m in MEASURE.finditer(q):
        head=q[:m.start()]
        if '会同' in head or '制定' in head or '建设项目' in head or '进行' in head or not AREA.fullmatch(head) or AREA_BAD.search(head) or not balanced(head):continue
        v=m[0];obj=q[m.end():-1]
        if re.search('^[的了]|应当|免缴|免交|依法免征|可以免|应服|必须|受理后|送交.*审议|享受|适用本|采取.*后的|负责制|有关规定的|为主的.*是|应按|应在|是本级|在.*的领导下|由.*组成的.*是|是指|是.*机构|指的是|有权|具体办法由|经.*同意|按照.*权限|由.*确定|按.*批准|不符合|发生.*时|不再|构成|依照.*处理',obj):continue
        if not head and re.search(r'^(?:优化营商环境|加强.*工作|促进.*发展|推进.*建设|建立.*制度|实施.*办法|推进.*工作).{0,20}(?:坚持|遵循|应|适用|实行|是|按照|由|以.*为原则)',q.split('，')[0]):continue
        if v in ('发展','实施','建设','推广','设立','采取','制定','编制','组织开展','规划建设') and re.search('的.{1,25}(?:负责|是|由|经|为本|属于)|必须|费用|缴纳|免收|另行|依照.*规定',obj):continue
        if re.search('战时|打击|军事|免疫|发病|生物医学|药品生产|原料药|诊治|执法装备|放射源|装备建设|标本|消防装备|防护|有害生物|安保|军民|研究开发.*化学|监视|设防|试剂|合成生物|药物|作业规范|种植技术|育苗|血站|病虫|生产技术|处置技术|防治方法',q):continue
        if v in ('建设','发展','明确','制定','实施','规划建设','保障','落实','采取','编制','协调','改革','统筹','发挥','维护','提升','探索','设立','坚持') and not head:continue
        if re.search(r'^(?:[，、及和的与或了]|办法|单位|期间|中的|条件|规划的|项目的|部门|主管|范围|机构|工程|实施|管理条例|条例|方案的|经费|资金的|标准的|决定的)',obj) and not obj.startswith(('和支持','、支持','和引导','、引导','和鼓励','、鼓励','和倡导','、倡导')):continue
        if v in ('发展','建设','改革','统筹','实施','落实','维护','保障','推广','制定','建立','编制','规划建设','设立') and re.match(r'(?:规划|改革|项目|工作|工程|用地|单位|经费|企业|机构|人员|主管|部门|资金|服务|标准|方案|条例|法规|规定|办法|行政|计划|成果|制度|组织|技术|管理|机关|职责|基金|细则|发展|实施)',obj):continue
        if re.search(r'(?:的|时|前|后|等|或者|之日起|之一|期间|负责|审批|为准|行为的|范围内|条件下|依据|办理的)$|由.{1,42}(?:负责|统一|制定|批准|实施|决定|办理)|委托.*办理|按照.*规定执行|应予|包括下列|享有|批准后|实行.*的制度的|经.*批准|主管部门负责|属于|接受.*监督|负责实施|，是|，按.*规定执行',obj):continue
        if not 4<=len(obj)<=246 or not balanced(obj):continue
        link=v2=''
        both=re.match(r'([和、])(支持|鼓励|引导|倡导)(.{3,})$',obj)
        if both:
            link,v2,obj=both.groups()
            if v2==v or obj[0] in '、，和及的':continue
        if obj[0] in '、，及和的或':continue
        return (LOCAL_PAIR if v2 else LOCAL_LABEL),head,v,link,v2,obj

def local_select(text):
    from scoped_acts import lead_pieces
    for q in lead_pieces(text):
        r=local_parse(q)
        if r:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    typ,head,verb,link,second,act=local_parse(quote) if kind in LOCAL_KINDS else parse(quote)
    if kind in LOCAL_KINDS:
        assert head+verb+link+second+act+quote[-1]==quote
        head=head or "本分句适用的主体和语境，由原条文核定"
    assert typ==kind
    names=', '.join(f'"{v}"' for v in (verb,second) if v)
    a,b=('gap','pending') if second else ('recorded','recorded')
    return f'''def check_{tag} : Rule :=
  ⟨"{head}", [{names}], "{act}"⟩
theorem rule_{tag} (e : Evidence) (f : String → Fact) :
    ((review check_{tag} e).1 = .recorded ↔
      check_{tag}.verbs ≠ [] ∧ e.scope check_{tag}.context = .yes ∧
      e.sameSubject check_{tag}.subject = .yes ∧
      ∀ v ∈ check_{tag}.verbs, e.measure v check_{tag}.subject = .yes) ∧
    review check_{tag} {{e with outcome := f}} = ((review check_{tag} e).1, f check_{tag}.subject) :=
  ⟨recorded_iff check_{tag} e, outcome_independent check_{tag} e f⟩
example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .{a}, .gap, .{b}, .pending] := by rfl'''

"""同一事项中分别核对规范前文的适用和后文事实的正反材料。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from record_sets import ENDINGS

WORD=re.compile('应当|必须|可以|不得|有权')
MODE={'应当':'duty','必须':'duty','可以':'choice','不得':'ban','有权':'right'}
LABEL={'duty':'应为事项正反记录核对','choice':'可选事项正反记录核对','ban':'禁止事项正反记录核对','right':'权利行使正反记录核对'}
KINDS=set(LABEL.values())
BLOCK=re.compile(r'下列|之一|：|:|[;；（）()#/\\{}“”"①②，]{2}|[（）();；“”"!?？！]|不得不|不可以|不应当|不必须|不得以外|并非|另有|另行规定|除外|例外|但|免除|免予|免于|无需|不必|除非|违反|处罚|刑事|处分|赔偿|罚款|犯罪|承担责任|责令|造成损害|本款|前款|前项|追偿|法律责任|另有约定|不得规定|处罚|未履行|未按照|不履行|不予|另依|严禁|禁止|不受|下述|以上规定|解释为|所称|前条|不适用|已经|必须由下述|可以不|另经|不得要求|是否|可否|不得有|已经|不得再|不得将.*除|不得不|不按|可不|可免|不得免除|侵害|有下列|本条规定的情形|待核|执法检查站|执勤|出警|消防|枪|灭火|武器|爆|军|警械|动员|动物|养殖|毒|药|菌|实验|手术|隔离|致病|血|临床|病虫害|病媒|饲养|安保|安防|安全技术|安全设备|毒品|麻醉|救援|防疫|疫情|医学|肺炎|急救|救治|安全设施|自救|辐射|设施防护|侦察|监视|事故|攻击|查缉|作战|火灾|物种引进|病患|防控技术|高致病性|警务|起爆')
PREFIX=re.compile(r'^(?:除|未|但|无|不|或者|以及|又|而|其中|也|且|并|或|还|另|由其|仅|违反|若非|根据前|属于|本条规定的|上述|前述|从其|所谓|其余|据此|依照前|未经|包括|在下列|是否|本条例所|本办法所|本规定所|对前|非|本条例第.{1,8}条规定的|依照本条)')
END=re.compile('(?:有无|有权|中止|不|并|或者|是指|是否|认为|规定的|规定其|尚未|未|除|应|能否|必须的|尚无|建议|责成|要求|对其|办法是|条例规定|依法不|行政处罚|法律另有规定|非经|决定其|需要|称为|无法|可不|认为其|还应|又|一律不|允许其|或|和|以及|未能|其|依法仅|说明|规定|作为|该|对|其他|约定|要求其|明确|规定为|除非|需|告知|依法由|规定其|认定|认定为|依据|委托|可以由|单独不)$')
ENDS=tuple(ENDINGS)
SUBJECT_NOUN=re.compile(r'^(?:人|利|属|的|益|机关|监督机关|利人|者|代理人|单位|登记|下列|部门|机构|所|限|申请人|使用|证书|主体|管理人|管理机构|管理部门|机关|组织|集体|履行人|，|、|。|和|及|或者)')
AFTER=re.compile(r'^(?:，|、|,|或者|且|但|并|从其|的|有权|由下|后|前|除|可以|属于|指出|视为|不得|在其[^，]+的，)|[，、,]$|的[，,]|时[，,]|后[，,]|前[，,]|，未|，另|，则|，否则|，若|，即|，由|，其|，对此|，除|，对其|，方|，如|，因|，有关部门|，县级|，人民政府|，任何|，经|，方可|，未经|，按照本|，其他|；|，下|，不予|，属于|，该|，本|，具体|，视|，有权|，按照前|，不再|则不|的规定执行的|若有|必要时|，可|方可|方能|还应|并应|应予|应由|应遵|还须|尚需|，须|，应|，也|以外的除外')
def parse(q):
    if '"' in q or not q.endswith('。') or not 10<=len(q)<=188 or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK)):return
    ms=list(WORD.finditer(q))
    if len(ms)!=1:return
    m=ms[0]
    pre,word,body=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(pre)<=91 or not 4<=len(body)<=112:return
    if PREFIX.search(pre) or END.search(pre) or AFTER.search(body):return
    if pre.endswith(('，','、')) and len(pre)<4:return
    if body.endswith(('的','的除外','前','后','的情形','的规定的','作出决定的','为','所称','以及','即','有下述行为')):return
    if pre.count('《')!=pre.count('》') or body.count('《')!=body.count('》'):return
    if word=='有权' and (SUBJECT_NOUN.search(body) or not pre.endswith(ENDS) or not re.match('申请|要求|提出|参加|询问|取得|享受|请求|查阅|获得|依法|举报|监督|向|对|拒绝|检举|选择|决定|推荐|知道|知晓|了解|批评|反映|建议|使用|制止|投诉',body)):return
    if word=='不得' and ('，' in body or re.search('^[不无]|[，,]不|少于|超过|高于|低于|大于|长于|迟于|小于|不足|不满|晚于|早于|超出|以上|以下|[0-9]|[一二三四五六七八九十]日',body)):return
    if word=='可以' and ('，' in body or body.startswith(('按需','不','免于','予以免','视为'))):return
    if pre.count('，')>2 or body.count('，')>4 or pre.endswith(('、','及','以及','和','以','均不','亦不')):return
    if '除' in pre or '根据上' in pre or '未经' in pre or '有权' in pre or '《' in pre and '》' not in pre:return
    if '，' in pre:
        a,sep,b=pre.rpartition('，')
        if not a or not (a.endswith(('的','后','前','时','期间','以内','范围内','过程中','之内','以来','当日','之前','之后','当年','期限内','之日起')) or (not b and a.endswith(ENDS)) or b.endswith(ENDS)):return
        if b and not b.endswith(ENDS):return
    else:
        a,sep,b='', '', pre
        if not (b.endswith(ENDS) or b.endswith(('工作','活动','管理','规划','制度','建设','组织','程序','会议','项目','委员会','服务','教育','发展','保护','立法','设计','人员','代表','决定','选举','建议','报告','方案','经营','设施','备案','分配','审议','处理','程序','行为','协商','协议','合同','资料','场所','预算','草案','申请','公开','实施','办法','使用','提出','审查','登记','许可','发布','监督','调整','资金','费用','规定','环境','管理人','草拟','防治','经营者','指导','行业','保障','方式','水域','建设者','设置','主体','区域','编制','安装','资源','资金','生产','维护','成员','生效','开发','评估','监督管理','补偿','修订','制定','纳入','培训','经营活动','服务者'))):return
    if not b and not a:return
    if re.search('的应当|应当的|有权的|有权，|[0-9]以上的，可以|可以依法不',q):return
    return LABEL[MODE[word]],a,sep,b,word,body
def select(text):
    if not WORD.search(text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if not WORD.search(s):continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,list(map(len,r[1:]))]

INTRO='''import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,a,sep,b,word,act=parse(quote)
    assert label==kind
    mode=MODE[word]
    pos,neg={'duty':('performed','omitted'),'ban':('forbiddenSeen','forbiddenAbsent'),
             'choice':('optionUsed','optionUnused'),'right':('rightExercised','rightUnused')}[mode]
    return f'''def check_{tag} : Rule :=
  ⟨"{a+sep+b}", .{mode}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = present check_{tag}.mode ↔ eligible check_{tag} e ∧
      e.confirms check_{tag}.conduct = .yes ∧ e.refutes check_{tag}.conduct = .no) ∧
    (review check_{tag} e = absent check_{tag}.mode ↔ eligible check_{tag} e ∧
      e.confirms check_{tag}.conduct = .no ∧ e.refutes check_{tag}.conduct = .yes) ∧
    (review check_{tag} e = .conflict ↔ eligible check_{tag} e ∧
      e.confirms check_{tag}.conduct = .yes ∧ e.refutes check_{tag}.conduct = .yes) :=
  outcomes check_{tag} e
example : tests check_{tag} =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .{pos}, .pending, .{neg}, .noEvidence, .pending, .pending, .pending, .pending] := by rfl'''

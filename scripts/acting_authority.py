"""明文“由”字句的交办关系。按原文核对指定主体、择一主体和会同主体。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
from mandate_checks import ACTORS,STEPS
LABEL={'listed':'明列经办方与办理记录','joined':'牵头方与会同方的同案记录','either':'备选经办方的同案记录'}
KINDS=set(LABEL.values())
OFFICES=set(ACTORS)|set('常务委员会会议 人大常委会会议 人民代表大会会议 联席会议 工作机构 办事机构 人民代表大会专门委员会 工作部门 街道办事处 常务委员会主任会议 常委会主任会议 全体会议 会议 乡镇人民政府 建设单位 经营单位 村民小组 物业服务企业 委员会 主管机构 大会秘书处 会议秘书处 管理机构 委员会主任会议 代表团 组织 产权人 选举委员会 负责人 代表会议 主任办公会议 监事会 董事会 法律援助机构 行政执法部门 执法机构 主管机关 监察机关 主管单位 分管部门 权利人 用人单位 责任人 专门委员会 运营单位 业主 主管部门 办公厅 法制工作机构 机构编制部门 主席团 人大常委会办公厅 人大常委会主任会议 代表小组 法人 使用人 所有人 单位和个人 主管部门 监管部门 原决定机关 机关 组织人 代表团团长 管委会 主任 领导小组 国有企业 集体经济组织'.split())
ACTS=set(STEPS)|set('执行 受理 办理 依法 按照 依照 行使 采取 给予 组织 进行 具体 负责 统一 另行 制订 拟订 拟定 讨论 予以 备案 通知 责令 承担 处理 支付 确认 解决 管理 实行 开展 核实 报送 编制 选出 确定 指定 牵头 收回 安排 交付 提出 决定 公布 举行 指派 表决 说明 送达 审议 审核 审查 审定 调查 提交 实施 代为 汇总 收取 公开 组织实施 会商 出具 解释 召集 听取 推荐 主持 通报 签发 作出 发给 设立 提请 划定 履行 签订 报请 直接 报告 通过 委托 监督 及时 相关 适时 统一 领导 宣布 批准 代行 作 重新 另行 公告 核发 组建 执行 处罚 征收 向 按'.split())
def regex(words):
    return '(?:'+'|'.join(sorted(set(words),key=lambda v:(-len(v),v)))+')'
WORD=regex(OFFICES)
STEP=regex(ACTS-{'会同','共同','分别','相关','作','按','向'})
ACTOR=re.compile(r'([^，。；：,;]{0,44}?'+WORD+r')(?='+STEP+r')')
SKIP_Q=re.compile('无须|非由|不由|不应|不需|未由|由此|由于|基于|理由|事由|自由|有下列|按照下列|下列情形|前款|前条|前项|上述|本条第|免予|免于|除外|但|另有|不适用|不得|依法不|不再|未依法|不予|不直接|无权|不服|拒不|视为|不属于|从其|是否|不按照|需由|应当按照|不履行|不在|以外|或者由|另由|，或由|一律由|撤销的|有权|尚未|非经|则由|：|:|;|；|军事|军队|火灾|感染|种子|基因|战备|放射|临床|实验|操作规程|养殖|栽培|血液|攻击|武装|警|枪|毒|监控|保密|暴力|动物|疾病|医|防护|侦查|技术防范|安检|治安|隐患|药|应急|传染|生物|公安|危险|病毒|战时|爆|检测|检验|检查站|网络安全|灭火|消防|疫|防空|安防|抢险|刑事|构成犯罪')
BAD_ROLE=re.compile('报|结合|主持|将|政府商|会商|提出|以[^上下及]|参与|协助|配合|通过|或|牵头|与会|应邀|协调|派出|调查|组织成立|指定|召集|且|协商|由|委托|报请|不是|进行|提出|负责|组建|授权|关于|同意|代表其|召集|协助|听取|负责人指定|依照|按照|根据|指定|审议|代表大会通过|要求|报经|对其|向|曾经|接受|通过|决定|应当|聘请|办理|需要|批准|有权|可以|起草|组成的|提出的|派出|采取|审查|上报|提请|行使|组织开展|在|是否|出席|参加|共同|领导的|直接|负有|当事人申请|监管的|受理|成立|履行|随同|呈报|召开的|表决|执行|处理|实施|所在|委派|责任的|^并|^将|^以|^报|^给|^经|^其|^有权|^原有|^按|^该|^委托|^主管的|^当|^要|^通知|^对|^与|^依据|^其他|^是|^所')
def valid(s):
    return 2<=len(s)<=43 and s.endswith(tuple(OFFICES)) and not BAD_ROLE.search(s) and s not in ('机构','机关','部门','政府','组织','人员','单位','会议','代表','个人','负责人','主任','成员','公司','委员会','团体','代表大会','有关方面')
def parse(q):
    if not 8<=len(q)<=206 or q.count('由')!=1 or not q.endswith('。') or q.count('。')!=1:return
    if any(p.search(q) for p in (STOP,BAD,UNSAFE,SKIP_Q)):return
    pre,text=q[:-1].split('由')
    if len(pre)<2 or pre.endswith(('依','和','原','非','无','不','未','当','交','需','再','仍','或','提请','按照','并非','授权','只能','属于','理由','已经','以及','一经','通过','准许','委托','遭','自','可否','以','有','报','从','的','及','对','规定','有关','申请','不宜','信','发展','容许','将','采取','所')):return
    if pre.startswith(('但','若','除','以上','其他','前款','本条','其中','其余','还有','并','或者','与前','前项','上述','另','所称','如下','相应','按照规定的','根据前','当事人不服')):return
    z=ACTOR.match(text)
    if not z:return
    role=z[1];act=text[z.end():]
    if len(act)<2 or re.search('则|的，|时，|后，|或者由|之后，|，其|，由|，应当|，可以|，有|，经|，如|，未|，需|，各|，所|，当|，对|，在|，按|，相关|，本|，县|，市|，省|，有关|作为|有下列|的情形|无正当理由|，区|，其他|，另|，依|，应|，不|，它|，还|，是|，可|，属|，须|，该|，该|，街道|，乡|，所属|，因|，接受|，依|，组成|，共同|方可|之前|以后，',act):return
    if act.startswith(('规定的','规定由','按照其','按照下列','执行的','提出的','成立的','确定的','指定的','设立的','作出的','负责的','组织的','管理的','授权的','委托的','批准的','负责组织的','主管的','决定的','任命的','依法设立的','派出的','出具的','通过的','行使的','选举的','选出的','制定的','实施的','承担的','办理的','召集的','召开的','委派的','指定一名','确定一名','设置的','负责人的','组织成立的','审查的','批准设立的')):return
    if act.endswith(('后','时','的','前','并','等','以及','和','及','除外','以内','之日起','以上','以下','期间','职责范围内','之后','情况下')):return
    if '会同' in role and '或者' in role:return
    mode='joined' if '会同' in role else 'either' if '或者' in role else 'listed'
    links=re.split('会同|或者',role)
    if len(links)>1 and any(re.search('、|和|及|与|等',s) for s in links):return
    if mode=='listed' and ('会同' in act or re.search('联合|共同|联系|分别',act)):return
    if pre.endswith(('另行','不应','未经','授权','应提请','应交','转交','委托','是指','可以交','依法交','需经','经')):return
    if len(links)>2 or len(links)!=len(set(links)) or not all(valid(v) for v in links):return
    if any(v.count('（')!=v.count('）') or v.count('《')!=v.count('》') for v in [pre,act,*links]):return
    return LABEL[mode],mode,pre,links,act
def select(text):
    if '由' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '由' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[2]),len(r[3]),*map(len,r[3]),len(r[4])]]

INTRO='''import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

'''

def render_clause(tag,kind,quote):
    typ,mode,context,links,act=parse(quote)
    assert kind==typ and len(set(links))==len(links)
    route='.'+mode+(' "'+links[1]+'"' if len(links)>1 else '')
    a=str(mode!='joined').lower()
    b=str(mode=='either').lower()
    return f'''def check_{tag} : Rule :=
  ⟨"{context}", "{links[0]}", {route}, "{act}"⟩
theorem rule_{tag} (e : Evidence) :
    recorded check_{tag} e = true ↔ e.inScope check_{tag}.context = true ∧
      e.sameMatter = true ∧ required check_{tag} e :=
  recorded_iff check_{tag} e
example : tests check_{tag} =
    [true, false, false, false, false, false, false, {a}, {b}, true, {a}, {a}] := by rfl'''

"""核对“可以”所引出的备选程序。保留前文和所涉事项，不把选择解释为义务。"""
import re
from conditional import SKIP,FILTER,STOP,AVOID,BAD_PREFIX
from branches import EXTRA
from restrictions import BLOCK
from catalogues import BAD as SENSITIVE
from authorizations import REJECT
GROUPS={
    'convene':('可选议事与提交程序','召开 举行 召集 合并审议 分组审议 召开会议 组织召开 组织举行 列席 参加 听取 审议 提请 提交 表决'),
    'decision':('可选决策程序','作出 决定 确定 调整 修改 终止 暂停 中止 延期 延长 推迟 撤回 撤销 暂不付表决 暂不表决 合并办理 确认 变更'),
    'entrust':('可选委托、授权及邀请','委托 授权 聘请 聘用 邀请 选聘 指定 委派 交由 指派 派员 派人'),
    'request':('可选申请及提议','申请 请求 提出 建议 推荐 提议 要求 提起 反映 申诉 举报 投诉 报请 查询'),
    'organization':('可选组织及规划','组织实施 组织开展 组织编制 组织 制定 制订 起草 拟订 编制 成立 设立 设定 设置 建立 完善 组建 开展 安排 规划 筹集 投资 建设 举办 参与 办理'),
    'method':('可选办理方式','采取 采用 实行 实施 合并 适用 参照 执行 选择 通过 以书面形式 利用 使用 提供 给予 签订 订立 聘任 交办 进行 协商 征求 确立 公开 公布 发布 享受 享有 获得 取得 查阅 登记 领取 收集 收取'),
}
MODES={v:k for k,(_,s) in GROUPS.items() for v in s.split()}
KINDS={v[0] for v in GROUPS.values()}
VERB='('+'|'.join(sorted(MODES,key=len,reverse=True))+')'
HEAD=r'([^。；：！？]{1,120}?)可以'
MODS=r'(依法依规|依法|依规|直接|自行|共同|集中|联合|单独|适时|临时|书面|先行|及时|优先|一并|分别|统一|免费|无偿|公开|定期|同时|经协商一致|协商一致后|根据需要|按照规定|按规定|依照规定|根据实际需要|根据工作需要|根据具体情况|根据实际情况|根据需要适时)?'
RULE=re.compile(HEAD+MODS+VERB+r'([^，。；：！？]{2,116})[，。；]')
BASIS=r'((?:按照|依照|依据|按|根据|结合)[^，。；：！？]{2,58}?(?:规定|要求|办法|需要|情况|实际|需求|计划|特点|意见|程序|条件|方式|规则|权限|标准|方案|变化|职责|申请|建议|法律法规|情形|安排|进度|水平|原则|政策|规划|数量|分工|结果|决定|状况|资格|内容|职权|工作需要|管理需要|工作实际|依据|区域特点|法律|制度|情况和需要|规定的程序|条例))'
BASED=re.compile(HEAD+BASIS+r'(，?)'+VERB+r'([^，。；：！？]{2,104})[，。；]')
EXCLUDE=re.compile(r'处罚|责令|违法|罚款|处分|罚金|拘留|强制|没收|豁免|免除|不予|免予|可以不|尚未|追究|免于|情形之一|从其|必要时可以不|除外|除.+外|视为|不适用|第一款|第二款|前条|前款|但|另有|以下情形|下列|授予的|不服|批准的除外|同意除外|不再|[（(][一二三四五六七八九十0-9]+[)）]|[;:!?【】]|[①②③④⑤⑥⑦⑧⑨⑩]|退还未经|以上的|不得|无权|单独或者|同意方可|给予批评|其他处理')
NOHEAD=re.compile('^(?:和|及|或者|也|还|并|同时|其中|否则|如前|其余|以下|[、，])|[与及或也并才除还]$|本款|本项|已经明确|不得|未能|未取得|负责处理|要求其|因违反|本条第|批评教育|行政执法人员|确定为|所称|指的是|是指|不允许|只能|认为不|通知其')
FRAG=re.compile('^(?:[、且也并之的而及和等或向为]|所规定的|其余|上述|以下|应予|由其|是|不|是否依法|其所在|原有的|另行|以外|同意后|批准后|再|经审核|未经|关于|在.+后$|根据前|作为|既有|继续|在规定的期限内|同时|按其|按照其|以后|发生的|经其)|[与及或之为将向后前内中时按在和并等从的、]$|之日起|期间|期限内|之后|之后的|之前|情况下|前提下|存在下列|及以上|以上|以下|以内|达到下列|之前|应予|应由|详见|因此|除.+外|其余|另行处理|免予|的规定除外|规定的其他|为主|为辅|条件下|为前提|申请的|以便|的方式$|的形式$|等形式$|等方式$|的方法$|等渠道$|等措施$|该决定后|基础上$|或者向|并由|并向|其中|自收到|同时向|参照前|另行规定|按前|经同意|经批准|须经|还须|并应|具有下列|^有关部门$|下列之一|,')
RECIPIENT=re.compile('(?:机关|单位|机构|企业|组织|专家|专业人员|工作人员|代表|委员会|部门|政府|个体工商户|部门和单位|人员|负责人|成员|办公室|街道办事处|人民团体|学校|有关方面|主管部门|有关专家|利害关系人|法律顾问|管理部门|行业协会|有关单位|主管机关|当事人|主要负责人|社会团体|公民|法人|有关人员|负责人|社会组织|机构和人员|专业技术人员|基层组织|等|公司|个人|管理机关|机构或组织|部门和组织|有关组织|公民个人)$')
def parse(q):
    m=BASED.fullmatch(q) or RULE.fullmatch(q)
    if not m or EXCLUDE.search(q) or SENSITIVE.search(q) or REJECT.search(q):return
    if m.re is BASED:
        head,mark,comma,v,task=m.groups('')
        if re.search('采取|开展|提供|实施|选择|提出|按照.*进行|办理|组织|进行|适用|征求|向|经批准|并|要求其|其他|不得|具体工作中|核实|委托|邀请|后|应|准许',mark):return
    else:
        head,mark,v,task=m.groups('');comma=''
    if STOP.search(head+task) or BAD_PREFIX.match(head) or NOHEAD.search(head) or head.count('，')>3:return
    if FRAG.search(task) or re.search('说明理由|从其规定|给予行政|暂扣|直接收缴|申请注销的|执法检查证件|执法人员|刑事|行政强制|违法所得|给予警告|退回补正|给予处分|[\x00-\x1f]',task):return
    if any(t.count(i)!=t.count(j) for t in (head,mark,task) for i,j in [('（','）'),('《','》'),('(',')')]):return
    if MODES[v]=='entrust' and RECIPIENT.search(task):return
    if v in ('采取','采用','通过') and re.search('方式|渠道|途径|手段|方法|形式|程序|办法',task[-4:]):return
    if v in ('通过','采用','采取') and not re.search('方式|渠道|途径|手段|措施|办法|形式|程序|方法|投票|表决|决议|决定|方案|网络|平台|听证会|座谈会|征求意见|招标',task):return
    if v in ('会议','以书面形式','召开会议') and task.startswith(('期间','进行','等','后')):return
    if re.search('共同|等方式|请其|代为|邀请|委托',task[-2:]):return
    if v in ('申请','提出','要求','选择','适用','决定','给予','委托') and len(task)<3 and task not in ('复议','仲裁','调解','赔偿','补偿','登记','撤回','答复','延期','变更','听证','回避','帮助','建议','意见','表决','说明','补助','救助','救济','资助','审议','异议','质询','议案','质证','奖励','撤销','中止','终止','协商','执行','许可','办理','公示','复核'):return
    if v=='授权' and re.search('规定|机关|的权力|授权的|委托书|报告制度',task) and '制定' not in task:return
    if v=='通过' and not re.search('制定|开展|采取|提供|实施|办理|组织|进行|反映|推进|解决|举报|申请|实现|参与|等方式.+|等形式.+|等途径.+|等渠道.+|查询|支持|获得|设立|征求|投诉|审议|发表|提起|访问|评估|行使|促进|确定|提出|选择|投票|表决|给予|提高|鼓励|制定|决定|决议|公示|公告|了解|查阅|建立|选举|委托|吸引|降低|邀请|购买|引导|向',task):return
    if v=='决定' and task.startswith(('该', '的','由','后','于')):return
    if v=='签订' and not re.search('协议|约定|合同|责任书|备忘录|文书',task):return
    if task.endswith(('予以','通过','限期','以及','同时','之日','之时','采取','工作需要','召开会议期间','的情况','形式进行','的单位','等情形','之日起','日起','公民个人','对其','派员','通过其','向其','时限','日起算')):return
    return GROUPS[MODES[v]][0],head,mark,comma,v,task

GATE=re.compile(r'(?:^|，)(必要时|确有必要时|需要时|根据需要|根据工作需要|根据实际需要|经[^，；。]{2,50}?(?:同意|批准|决定|许可|表决通过|审议通过|认可)(?:的|后)?)(?:，|$)')
def gate(head):
    hit=GATE.search(head)
    if not hit or any(v in hit[1] for v in ('或','除','之前','未经','并经','也可','不予','不同意','未批准','须经')):return ''
    return hit[1]

def select(text):
    if '可以' not in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'\ufffd')):return
    if any(o.search(x) for o in (SKIP,FILTER,AVOID,EXTRA,SENSITIVE)):return
    for part in re.findall(r'[^。；]+[。；]',x):
        if BLOCK.search(part) or EXCLUDE.search(part):continue
        for rule in (BASED,RULE):
            m=rule.match(part)
            if not m or x.count(m[0])!=1:continue
            parsed=parse(m[0])
            if parsed:return [parsed[0],m[0],list(map(len,parsed[1:]))+[len(gate(parsed[1]))]]

INTRO = '''import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

'''
def opt(text):
    return f'some "{text}"' if text else 'none'

def render_clause(tag,kind,quote):
    label,head,mark,comma,v,task=parse(quote)
    assert label==kind
    mode=MODES[v]
    condition=gate(head)
    checks=', '.join('.supported' if k==mode else '.pending' for k in GROUPS)
    cond='.conditionMissing, .pending' if condition else '.supported, .supported'
    mod='.formMismatch, .pending' if mark else '.supported, .supported'
    return f'''def check_{tag} : Rule := ⟨"{head}", {opt(condition)}, {opt(mark)}, .{mode}, "{v}", "{task}"⟩
theorem rule_{tag} (e : Evidence) (c : Claim) :
    review check_{tag} e c = .supported ↔ supported check_{tag} e c :=
  supported_iff check_{tag} e c
example : tests check_{tag} =
    [{checks}, {cond}, {mod},
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl'''

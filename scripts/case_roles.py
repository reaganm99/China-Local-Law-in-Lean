"""拆分向谁办理、为谁提供、与谁协同、对何事项办理等限定。"""
import re
from alternatives import BAD,SKIP,FILTER,EXTRA,HAZARDS
from conditional import AVOID
from stated_aims import STOP
from action_basis import SKIP_WORDS
from assigned_offices import options

ACTIONS={
    '向':'申请办理 申报 申请 登记 报告 报送 报备 提交 提供 提出 通报 转交 推荐 告知 出具 发放 送达 出示 支付 交纳 缴纳 交付 披露 公示 公告 公布 发布 公开 说明 收取 征求 反映 宣传 移交 移送 查询 投诉 举报 备案 反馈 颁发 报请 答复 赔偿 说明',
    '为':'提供 创造 配备 建立 办理 安排 开通 设立 制定 购买 出具 订立 缴纳 发放 设置 开展 申请 支付 解决 开设',
    '将':'纳入 列入 报送 提交 交由 通报 送交 反馈 告知 移交 移送 交付 作为 分送 上报 抄送 送达 用于 通知 列为 转交 转送 报请 发给 提交',
    '对':'进行 给予 采取 实施 加强 开展 建立 予以 提供 作出 提出 实行 组织开展 加大 作出 给予 发出 制定 建立健全 出具 依法进行 履行 提起 依照 监督检查 负责',
    '与':'签订 签署 订立 建立 协商 协调 保持 共同 进行 实现 加强 开展 相结合 相协调 相衔接 相适应 相配套 相一致 相联系 衔接 对接 配合 结合 合作',
    '通过':'提供 开展 进行 采取 实施 提供 建立 征求 组织 听取 受理 公示 公开 提交 申请 发布 提出 公布 了解 加强 查询 办理 获取 宣传 参与 参加 取得 反映 解决 表达 推动 支持 促进 鼓励 引导 保障 提高 加大 完善 依法维护 推进',
    '在':'进行 提出 办理 通知 发放 给予 组织实施 召开 公开 报告 申请 申报 报送 设立 开展 公布 提交 采取 完成 设置 作出 予以 提供 提请 组织 编制 公示 给予 发布 建立 取得 制定 确定 向社会公布 安排 审议 书面告知 送达 履行 签订 记载 支付 收到 实施 解决 答复 说明 载明 备案 退还 提供 安置 征求 登记 提交 公告 颁发 提交 出具 予以公布 给予答复 处理 选举 告知 交付 进行审查 进行检查 进行公示 进行公告 缴纳 补办 撤销 张贴 补正 作出决定'}
REL={'向':'toward','为':'forParty','将':'object','对':'regarding','与':'withParty','通过':'channel','在':'setting'}
KINDS={c+'字限定与同案行为核对' for c in REL}
FIRST=re.compile(r'([^。；：]{0,96}?)(应当|可以|必须)(通过|向|为|将|对|与|在)([^，。；：]{4,107})[，。；]')
SPLIT={c:re.compile(r'(.{2,64}?)'+options(set(words.split()))+r'(.*)') for c,words in ACTIONS.items()}
DENY=re.compile('可以|应当|不得|禁止|必须|有权|要求|督促|责令|免于|除外|参照|允许|违反|只有|不准|不能|所称|尚未|但是|未经|并非|无需|是指|涉及以下|立法目的|不适用|严禁|未经批准|属于下列|[“”《》]|下列|之一|下述|前款|前项|符合条件的除外|情形的|不受|未能|另有|除非|享有|有权|从其')
def parse(q):
    match=FIRST.fullmatch(q)
    if not match or STOP.search(q):return
    lead,modal,key,body=match.groups()
    if SKIP_WORDS.search(lead+body) or DENY.search(lead+body):return
    if re.search(r'^(?:但|另|除|或者|不得|如果没有)|[或未不无非还和及如须经由让能与按在、以的则将及才应可为请对若其并]$|鼓励|支持|引导|以及|提出建议|是否|建议|指出|认为|同意|明确|提倡|规定|保证|确保|使其|除另|认定|宣告|责成|主张|鉴于|责令|其中|责成|告知|负责监督|承诺|希望|同意',lead):return
    m=SPLIT[key].fullmatch(body)
    if not m:return
    role,act,detail=m.groups()
    if re.search('^(?:对|通过|向|根据|按照|其所|法律另|与|为|将|于|于下|每一项|本办法另)|[将为按与就和及或、的于向以其并可应未不无从是把在对]$|或者|以及|[；：]|交由|予以|委托|交给|报请|协助|依法$|及时$|分别$|主动$|依照|经由|允许|报送|未按|按照|进行|如实$|不得|负责|采取|会同|征得|委托|收到后|提交|告知|通知|签订|履行|提供|给予|提出|经批准|办理|提前$|相互$|用于|统一$|共同$|所需$|可以|书面$|指导|积极$|严格$|其中|组织开展',role):return
    if not detail and act not in '申报 申请 登记 报告 报送 报备 通报 送达 支付 交纳 缴纳 披露 公示 公告 公布 公开 说明 反映 移交 移送 查询 投诉 举报 备案 反馈 答复 赔偿 协商 协调 相结合 相协调 相衔接 相适应 相配套 相一致 相联系 衔接 对接 配合 结合 合作 完成 公告 处理 监督检查 负责 选举 退还 作出决定 给予答复 进行审查 进行检查 进行公示 进行公告 予以公布'.split():return
    if detail and re.search('^(?:的|及|或|和|与|向|第[一二三四五六七八九十百]+条|或者|、|并|以及|后|前|时|期间|之日|中|内|不|也|须|方可|以来|为|人[民员]|机关|书的|其所|之日起|结束|单位|机构|责任|部门)|[的时前后内中者已并及需为应按在可与、或于]$|或者|之后|以前|以后|以下|情形|如下|除外|下列|之日起|经批准|并由|以及|以上|的除|等方式|的方式',detail):return
    if key=='在' and not re.search('(?:日内|天内|个月内|年内|小时内|工作日内|期限内|期间|范围内|时|前|后|之内|场所|地点|位置|区域内|内|以上|年度|会议上|会上|网站上|媒介上|报刊上|当日|之际|预算中|文件中|过程中|工作中|规划中|方案中|计划中|合同中|协议中|平台上|媒体上|所在地)$',role):return
    if key=='通过' and not role.endswith(('方式','形式','渠道','途径','措施','手段','平台','系统','机构','网络','媒体','网站','会议','活动','电话','信箱','服务','程序')):return
    if key=='向' and not role.endswith(('部门','政府','委员会','社会','组织','机构','单位','机关','大会','代表','公众','人员','职工','公众','民众','群众','个人','当事人','申请人','权人','所有人','业主','居民','企业','村民','银行','学校','使用人','消费者','法院','会议','大会主席团','市民','团体','纳税人','代表团','当事双方','管理人','办公室','有关方面','相关方','对方','本人')):return
    if key=='为' and (role.endswith(('工作','服务','活动','发展','办理','实施','条件','建设','管理','保护')) or role.startswith('了')):return
    if key=='对' and (act=='依照' or role.startswith('于')):return
    if key=='将' and (role.endswith(('依法','书面','按期','一并','在','已经')) or re.search('向|送达|会同|提交|转送|通知|移交|于|报经|一并',role)):return
    if re.search('生物|医学|医疗|器官|部队|警戒|病毒|医院|急救|疫情|染病|毒品|生化|适龄妇女|药物|武器|国防|疾病|接兵|监控|公安|治安|隐患|射击|安全防范|安防|报警|枪支|消防设施|施救|侦察|病原|爆炸|保卫|癌|军队|血液|事故|警报|军事|防护措施|动物防疫|强制执行|鉴定技术|抢救|突发事件|防盗|危险化学',q):return
    if re.search('以下|同时$|有关$|相应$|另行$|方式向|分别向|分期$|逐步$|有关部门对|对其$|第一$|第二$|直接$|专门$|按时$|相关$|共同$|有效$|具体$|进一步$|按照$|定期$|配合$|并在|主动$|和其他$|所在地的$|按规定$|在规定期限内$',role):return
    if key=='为' and any(w in detail for w in ('提供','办理','创造','设立','支付','安排','建立')):return
    if key=='对' and (act not in ('予以','给予','进行','依法进行','实行','实施','加强','提出','采取','建立','负责','作出','加大','组织开展','监督检查','提供','开展') or role in ('国家','省','市','区','县','人民政府','政府','本市','本省','依法','及时') or (act!='进行' and re.search('进行|予以|给予|采取措施',detail))):return
    if key=='与' and re.search('就|相一致|签署|共同|互相|以便|会议|相适应|开展|建立|按照',role):return
    if key=='与' and act.startswith('相') and detail:return
    return key+'字限定与同案行为核对',lead,modal,key,role,act,detail

def select(text):
    if not re.search('(应当|可以|必须)(通过|向|为|将|对|与|在)',text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,AVOID,HAZARDS,BAD)):return
    for sentence in re.findall('[^。；]+[。；]',x):
        m=FIRST.match(sentence)
        if not m:continue
        q=m[0]
        info=parse(q)
        if info and x.count(q)==1:return [info[0],q,list(map(len,info[1:]))]

INTRO='''import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

'''

def render_clause(tag,kind,quote):
    label,lead,modal,key,role,act,detail=parse(quote)
    assert label==kind
    option='true' if modal=='可以' else 'false'
    absent='unused' if modal=='可以' else 'missing'
    tests=', '.join('.matched' if k==key else '.wrongRole' for k in REL)
    return f'''def check_{tag} : Rule :=
  ⟨"{lead}", {option}, .{REL[key]}, "{role}", "{act}", "{detail}"⟩
theorem rule_{tag} (e : Evidence) :
    review check_{tag} e = .matched ↔ confirmed check_{tag} e :=
  matched_iff check_{tag} e
example : tests check_{tag} =
    [.matched, .outside, .pending, .{absent}, .pending, .pending, .separate, .pending, .wrongRole,
     {tests}] := by rfl'''

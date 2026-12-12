"""按原文序号核对多项规范。区分禁止、义务、权利、职权和许可。"""
import re,json
from alternatives import listed,BAD,HAZARDS
from conditional import SKIP,FILTER
from branches import EXTRA

MODES={'逐项履行核对':'duty','逐项禁令核对':'prohibition','逐项权利核对':'right',
       '逐项职权核对':'power','逐项权限核对':'option','逐项分工核对':'responsibility'}
KINDS=set(MODES)
RULE=re.compile(r'([^。；;：:]{2,142}?下列[^。；;：:]{0,48})[：:]')
DIRECT=re.compile(r'([^。；：]{0,99}?)(应当|必须|享有|有权|禁止|不得|严禁|可以|负有|承担|履行|行使|具有)([^。；：]{0,75})下列([^。；：]{0,29})')
NEGATIVE=re.compile('不是|无权|免于|选取|任选|例外|不必|不得不|除.+外|除下列|除以外|情形除外|其他情形|前项|前述|未按|不予|未予|不适用|此外|另有|减轻|从轻|不得以外|不再|无须|无需|视情况|未能|有权机关|不履行|不应|不具备|未履行|不享有|不能|未取得|未列入|有权部门|不符合|不具有|没有|不属于|之一|至少|未提供|不提供|有权单位|未按规定|不承担|但|不得拒绝|不得妨碍|拒不|不得限制|不得干涉|不得采取下列方式之一|；|提出下列要求的|几种情形|仅限|列明下列|其中|同时具备下列条件的|有下列.*的，|或者由|有下列.*的$|分别依照|责令|处罚|罚款|予以处分|依照下列|按照下列|应该注意|享有下列权利的|以下|以上的|罚金|拘留|犯罪|违法的|有权作出如下')
DUTIES=set('遵守 履行 执行 符合 满足 提交 具备 采取 列明 包含 包括 提供 记载 载明 公布 公开 遵循 编制 明确 报送 报备 告知 移交 承担 做好 完成 收集 组织 参加 建立 审查 配备 设置 开展 处理 落实 实行 保护 管理 进行 实施 尽到 加强 作出 做到 保障 载有 注明 附具 附送 标明 记录 确定 说明 写明 提出 受理 保存 审议 核实 查验 登记 办理 申报 安排 监督 制定 公示 审定 维护 坚持 报交 推进 建立健全 组织实施 告知当事人 评价 及时提供'.split())
BANS=set('有 从事 作出 采取 实施 进行 开展 组织 举办 发生 存在 出现 设置 从事或参与 使用 经营 建造 建设 生产 销售 参与 采用 发布 提供 携带 堆放 停放 从事或者参与 进入 设立 排放 堆存 放置 堆积 安排 占用 损毁'.split())
OPTIONS=set('采取 进行 提出 选择 提供 开展 实施 组织 委托 从事 使用 行使 享有 申请 运用 享受 给予 采用 办理 参加 获取 获得 请求 要求 确定 登记 作出 履行 配备 执行 设立 设置 公布 支持 建立 实行 制定 提交 购买 调用 推荐 选用'.split())

def classify(head):
    if NEGATIVE.search(head) or '，并' in head or head.startswith(('并','还','其中','除','未','但','同时还')):return
    m=DIRECT.fullmatch(head)
    if not m:return
    actor,modal,verb,obj=m.groups()
    if re.search('指导|引导|督促|组织其|要求其|鼓励|支持|建议|提倡|倡导|不得不|有义务|不允许|不承担|不属于|无法|不应|制止|举报|查处|处罚|禁止他人|不能|不具有|不准|属于|有下列|不要求|违反',verb+actor):return
    if not obj or re.search('，|下列|按照|应当|必须|不得|严禁|享有|有权|可以|符合条件的|或者|作出.*的决定|的行为时|有关事项的|的要求时|的$|时$|前$|后$',obj):return
    if re.search('应当|不得|禁止|权利|义务|可以|行为人有|视为|违反|要求其|责成|必须|如下|有权|另有|依照前',actor+verb):return
    if modal in ('应当','必须'):
        if any(verb.endswith(v) for v in DUTIES) and not re.search('或者|，由|，其他|，其|除|按下列|分别由|可以|下达|有权|要求其|，经',verb):return '逐项履行核对'
    if modal in ('禁止','严禁','不得'):
        if (not verb or any(verb.endswith(v) for v in BANS)) and not re.search('，|与其|除|或者由|无需|不|为其|没有|要求|未|妨碍|拒绝',verb) and re.search('行为|活动|情形|作业|物品|事项|设施|项目|物质|车辆|广告|场所|行为规范',obj):return '逐项禁令核对'
    if modal in ('有权','可以'):
        if not re.search('，|不|除|或由|委托其|属于|要求其|允许其|未',verb) and any(verb.endswith(v) for v in OPTIONS):
            return '逐项职权核对' if obj in ('职权','管理职权','权力') else ('逐项权利核对' if modal=='有权' else '逐项权限核对')
    if verb not in ('','依法','法定'):return
    if modal in ('享有','具有','行使'):
        if obj in ('职权','管理职权','权力','权限'):return '逐项职权核对'
        if obj in ('权利','权益','待遇','优惠待遇'):return '逐项权利核对'
    if modal in ('承担','履行','负有') and obj.endswith(('责任','职责','义务','任务')):return '逐项分工核对'

def parse(q):
    m=RULE.match(q)
    if not m or BAD.search(q) or q.count('下列')!=1 or '之一' in q:return
    mode=classify(m[1])
    if not mode:return
    if mode=='逐项履行核对' and re.search('授权|选择|任意|依次选择|向其提出|为其提供.*下列条件|一项|之一|优先选择',m[1]):return
    items=listed(q,m.end())
    if not items:return
    return mode,m[0],items

def select(text):
    if '下列' not in text or '（二）' not in text or '之一' in text:return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(r.search(x) for r in (SKIP,FILTER,EXTRA,HAZARDS,BAD)):return
    q=x.split('。',1)[0]+'。'
    if x.count(q)!=1 or '（' in x[len(q):] or '下列' in x[len(q):]:return
    data=parse(q)
    if data:
        label,head,items=data
        return [label,q,list(map(len,[head,*items]))]

INTRO = '''import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

'''

def render_clause(tag,kind,quote):
    label,head,items=parse(quote)
    assert kind==label
    mode=MODES[label]
    if mode=='duty':yes,no,unknown='met','unmet','pending'
    elif mode=='prohibition':yes,no,unknown='prohibitedAct','met','pending'
    else:
        yes=no=unknown={'right':'listedRight','power':'listedPower','option':'availableOption',
                        'responsibility':'assignedResponsibility'}[mode]
    return f'''def check_{tag} : Rule := ⟨.{mode}, "{head}", {json.dumps(items,ensure_ascii=False)}⟩
theorem rule_{tag} (e : Evidence) (k : Nat) (s : String) (h : check_{tag}.items[k]? = some s) :
    (review check_{tag} e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_{tag} e (k+1) = resolve .{mode} (e.acted s)) :=
  ⟨exception_iff check_{tag} e k s h, applicable check_{tag} e k s h⟩
example : probes check_{tag} =
    [.invalidIndex, .{yes}, .{no}, .{unknown}, .excepted, .pending, .outside, .outside,
     .pending, .{yes}, .invalidIndex] := by rfl'''

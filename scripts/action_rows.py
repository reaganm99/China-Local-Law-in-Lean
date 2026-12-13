"""核对同一义务词之后，明列的两至八个动作分句。目的、条件及不明确的切分不在此处理。"""
import re
from item_reviews import SKIP,FILTER,EXTRA,HAZARDS,STOP,BAD,UNSAFE
LABEL='核对同一事项的多项行动记录'
KINDS={LABEL}
VERBS=tuple("""坚持 加强 推动 建立 保障 提高 促进 遵循 推进 采取 发挥 贯彻 实行 构建 统筹 完善 组织 提升 引导 建设 注重 增强 遵守 维护 突出 制定 开展 保护 鼓励 防止 倡导 明确 确保 优化 弘扬 培育 保持 支持 保证 营造 践行 尊重 健全 做好 接受 强化 推广 发展 进行 听取 履行 落实 树立 提供 实施 提出 编制 编写 推行 建成 设置 设立 调整 总结 分析 研究 安排 协调 规范 改善 改进 扶持 巩固 传承 完成 公开 检查 报告 记录 登记 开放 报送 发布 公布 送达 公示 告知 通知 说明 宣传 加大 加快 开发 规划 保存 留存 出具 参加 办理 提交 制作 受理 审查 依法办理 配备 征求 标明 确定 列明 作出 调查 清理 提取 召开 审议 印发 分送 签订 建立健全 保留 履职 组织实施 编报 答复 监督 指导 评价 配合 报请 报经 出席 表明 阐述 解答 回答 使用 申请 处理 审核 审批 纳入 交付 移交 转交 修复 传递 发放 核实 通报 解释 修订 反馈 改正 保管 收集 配置 执行 教育 培训 杜绝 吸收 服务 管理""".split())
PREFIX=re.compile('^(?:并且|并|同时|还)?(?:依法|及时|积极|严格|大力|逐步|全面|切实|充分|优先|合理|自觉|共同|认真|科学|持续|有效|广泛|定期|分别|主动|有序|妥善|如实|及时向|正确|不断|深入)?')
BLOCK=re.compile(r'[:：;；“”()"（）!?！？]|前款|本款|本项|下列|以上各|除外|除非|免除|免于|另有|但|违反|或是|或者|否则|选择其一|可不|不得|禁止|不应|不准|有权|可以|无需|严禁|未履行|并由|按需|另行|有下列|例外|必要时|必要的情况下|处罚|从其|仅需|另有|无需|不需要|不予|改为|之一|有条件的|并应|并须|还应|并可|方可|即可|如果|以便|从而|使之|以此|直至|防疫|救治|临床|处置技术|生物|饲养|养殖|血液|动物|疫苗|显微|执法装备|伤亡|操控|灾难|诊疗|战备|炸|火药|反恐|防空')
def parse(q):
    if not q.endswith('。') or not 12<=len(q)<=225 or any(p.search(q) for p in (STOP,BAD,UNSAFE,BLOCK)):return
    ms=list(re.finditer('应当|必须',q))
    if len(ms)!=1:return
    m=ms[0]
    ctx,word,text=q[:m.start()],m[0],q[m.end():-1]
    if not 2<=len(ctx)<=88 or ctx.startswith(('除','未','无','不','仅','并','或者','其余','还','凡未','非','以外','如有')):return
    if ctx.endswith(('由','是否','不','未','需要','或者','拟','规定的','建议','以及')):return
    if not 1<=text.count('，')<=7:return
    items=text.split('，')
    if len(items)!=len(set(items)):return
    for item in items:
        if not 4<=len(item)<=75 or item.endswith(('，','、','的','时','前','后','后方','后再','期间','并','之一','且','但','以及','之日起','的同时','以上','以下','为','为主','除外','条件下','情况下')):return
        if re.search(r'《|》|[.。,]|不得|以此|以便|必要时|之一|下列|前款|等的|未经|[0-9]日内|其中|且应|还应',item):return
        core=PREFIX.sub('',item,count=1)
        if len(core)<4 or not core.startswith(VERBS) or core.startswith(('保护区','维护者','参与者','服务于','开展的','接受的','监督管理部门','组织机构','使用者','保护和管理的','管理单位','建设单位','建设项目','申请人','管理者','工作人员','管理机关','监督机构','工程建设','制定的','组织者','生产者','政府部门')):return
    return LABEL,ctx,word,items
def select(text):
    if '，' not in text or ('应当' not in text and '必须' not in text):return
    x=re.sub(r'[\s\u200b\ufeff]','',text.split('　',1)[1])
    if len(x)>1050 or not x.endswith('。') or any(w in x for w in ('/-','-/','http',chr(96)*3,'�')):return
    if any(p.search(x) for p in (SKIP,FILTER,EXTRA,HAZARDS)):return
    for s in x[:-1].split('。'):
        if '应当' not in s and '必须' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [r[0],q,[len(r[1]),len(r[2]),len(r[3]),*map(len,r[3])]]

INTRO='''import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

'''

def render_clause(tag,kind,quote):
    label,ctx,word,actions=parse(quote)
    assert label==kind
    items=', '.join(f'"{s}"' for s in actions)
    option='set_option maxRecDepth 2048 in\n' if len(actions[0])>60 else ''
    return f'''def check_{tag} : Rule :=
  ⟨"{ctx+word}", [{items}]⟩
theorem rule_{tag} (e : Evidence) :
    (review check_{tag} e = .supported ↔
      check_{tag}.actions ≠ [] ∧ e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_{tag}.actions, e.action s = .yes) ∧
    (review check_{tag} e = .gap ↔
      check_{tag}.actions ≠ [] ∧ e.scope check_{tag}.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_{tag}.actions, e.action s = .no) :=
  outcomes check_{tag} e
{option}example : tests check_{tag} =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl'''

"""对同一义务词后连续列明的要求逐段核实。保留原有修饰成分和复合短语。"""
import re
from conditional_routes import safe,clean
LABEL='同一义务下的连续要求记录'
KINDS={LABEL}
START=tuple('坚持 加强 按照 依法 及时 根据 依照 建立 组织 如实 尊重 完善 保障 保护 确保 促进 加快 统筹 推动 推进 制定 支持 实行 开展 提供 明确 维护 严格 落实 履行 采取 做好 鼓励 健全 规范 充分 合理 增强 遵守 遵循 结合 协调 引导 接受 配合 承担 主动 加大 改善 提高 优化 努力 稳步 优先 强化 实施 进行 公布 提交 公开 听取 报送 定期 检查 提出 注重 避免 加以 确定 向 对 将 在 参加 通过 设立 设置 保持 严守 督促 确立 提升 妥善 积极 做到 贯彻 重点 配备 依托 围绕 坚决 编制 建设 执行 发挥 服从 预防 消除 培养 普及 协助 补充 报告 清理 直接 持续 创新 普遍 带头 推广 开放 提请 立足 保证 合法 科学 秉持 体现 配套 动员 关注 弘扬 服务 完成 传承 防止 汇总 通知 依据 认真 向社会 抄送 处理 主持 重视 会同 保守 为 予以 给予 倡导 符合 以 留存 把握 树立 自觉 报请 按时 创造 整理 按规定 真正 签订 实现 确认 委托 开辟 出席 依规 正确 注明 解释 明示 增进 反映 实事求是 保存 发扬 设定 督查'.split())
DROP=re.compile('或|之一|任一|择一|选择|下列|先后|按顺序|依次|前款|本条第|上款|前项|前条|该款|上述|除外|不能|免于|不予|不得|禁止|严禁|可以|无须|不必|不应|不需|另有|另行|未按|不适用|所称|视为|前述|有权|有下列|但|只有|尚未|如果|时候|方可|凡是|条件之一|代为|依法应当|如有|违反|不再|是否|以外|下述|分为|一是|必要时|其他情形|为主的|前款规定|不超过|也可|只需|不用|依法追究|不作为|如需|未能|责令|出具证明的|[；;:：]|的，|时，|后，|前，|情况下，|期间，')
def parse(q):
    if not safe(q) or DROP.search(q):return
    ms=list(re.finditer('应当|必须',q))
    if len(ms)!=1:return
    m=ms[0];subject=q[:m.start()];acts=q[m.end():-1].split('，')
    if not 2<=len(subject)<=76 or not 2<=len(acts)<=13 or len(set(acts))!=len(acts):return
    if '，' in subject or subject.endswith(('规定','属于','按照','的','对','所','需要','由','表明','即','认为','或','和','的主体','以及','必须','处','、','为','向','称','因','是','根据','经','法律','权','依法')):return
    if subject.startswith(('对','在','由','经','除','依照','为','按照','根据','有关方面','因','当','要求','前','其中','如果','若','凡','应','依法','不')):return
    for idx,v in enumerate(acts):
        w=re.sub('^(?:并且|并|同时|还|且|进一步|也)','',v)
        if not 2<=len(w)<=126 or w.endswith(('的','前','后','时','期间','之日起','以及','及','和','、','与','下','之内','当日','内','中','等','如果','前提','阶段','期限','情况','基础上','为主','需要','同时','适时','为准','基础','部分','范围内','原则上','之时','者')):return
        if any(w.count(a)!=w.count(b) for a,b in [('（','）'),('(',')'),('《','》'),('“','”')]):return
        if idx and (not w.startswith(START) or w.startswith(('以及','以便','以免','由于','在此','按照上述','根据前','对有','为此','对于','以下','以上','以防'))):return
        if v.startswith(('由','如果','经','但是','除','其中','若','自','当','前提','未','非','不','只能','方可','如','待','凡')):return
    return LABEL,subject,m[0],acts
def select(text):
    if '应当' not in text and '必须' not in text:return
    x=clean(text)
    for s in x[:-1].split('。'):
        if '，' not in s:continue
        q=s+'。'
        r=parse(q)
        if r and x.count(q)==1:return [LABEL,q,[len(r[1]),len(r[2]),len(r[3]),*map(len,r[3])]]
INTRO='''import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

'''
def render_clause(tag,kind,quote):
    typ,subject,op,acts=parse(quote)
    assert typ==kind and quote==subject+op+'，'.join(acts)+'。'
    names=', '.join('"'+a+'"' for a in acts)
    return f'''def check_{tag} : Rule :=
  ⟨"{subject}", [{names}]⟩
theorem rule_{tag} (e : Evidence) :
    complete check_{tag} e = true ↔ e.sameCase = true ∧ e.context check_{tag}.subject = .yes ∧
      (∃ a ∈ check_{tag}.actions, documented check_{tag} e a = true) ∧
      ∀ a ∈ check_{tag}.actions, e.applicable a = .no ∨ documented check_{tag} e a = true :=
  complete_iff check_{tag} e
set_option maxRecDepth 4096 in
example : tests check_{tag} =
    [true, false, false, false, false, false, false, false, true, false] := by rfl'''

import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《许昌市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b56a67a4f42
原文节选
第六条（节选）　行政审批和政务信息管理部门（以下简称政务服务管理部门）是政务服务工作的主管部门，负责统筹、协调、指导和监督本行政区域的政务服务工作，承担本级政务服务中心的管理、运行等工作。
机构定位的正向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_c8ebe208d210_6 : Rule := ⟨"政务服务工作的主管部门", "行政审批和政务信息管理部门（以下简称政务服务管理部门）"⟩
def included_c8ebe208d210_6 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_c8ebe208d210_6.term = .yes ∧
  r.description check_c8ebe208d210_6.meaning = .yes
theorem rule_c8ebe208d210_6 (r : Review) (h : included_c8ebe208d210_6 r) :
    assess check_c8ebe208d210_6 r = .conflict ↔ r.usage check_c8ebe208d210_6.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_c8ebe208d210_6 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_c8ebe208d210_6 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement

import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第四条（节选）　青岩古镇保护范围由青岩古镇保护规划（以下简称保护规划）确定，包括核心保护范围、建设控制地带和环境协调区。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d95d3177fdf7_4 : Rule := ⟨"青岩古镇保护范围由青岩古镇保护规划（以下简称保护规划）确定", "核心保护范围、建设控制地带和环境协调区"⟩
def included_d95d3177fdf7_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d95d3177fdf7_4.term = .yes ∧
  r.description check_d95d3177fdf7_4.meaning = .yes
theorem rule_d95d3177fdf7_4 (r : Review) (h : included_d95d3177fdf7_4 r) :
    assess check_d95d3177fdf7_4 r = .conflict ↔ r.usage check_d95d3177fdf7_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d95d3177fdf7_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d95d3177fdf7_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement

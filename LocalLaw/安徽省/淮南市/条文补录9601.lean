import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《淮南市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560d14f4e3f26
原文节选
第十六条（节选）　市和县、区人民政府应当加强公共体育设施建设，组织开展全民健身活动。
核对同一事项的多项行动记录
-/
def check_0af7a851c4f7_16 : Rule :=
  ⟨"市和县、区人民政府应当", ["加强公共体育设施建设", "组织开展全民健身活动"]⟩
theorem rule_0af7a851c4f7_16 (e : Evidence) :
    (review check_0af7a851c4f7_16 e = .supported ↔
      check_0af7a851c4f7_16.actions ≠ [] ∧ e.scope check_0af7a851c4f7_16.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0af7a851c4f7_16.actions, e.action s = .yes) ∧
    (review check_0af7a851c4f7_16 e = .gap ↔
      check_0af7a851c4f7_16.actions ≠ [] ∧ e.scope check_0af7a851c4f7_16.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0af7a851c4f7_16.actions, e.action s = .no) :=
  outcomes check_0af7a851c4f7_16 e
example : tests check_0af7a851c4f7_16 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

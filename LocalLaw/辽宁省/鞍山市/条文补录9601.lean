import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十三条（节选）　市、县人民政府应当建立健全统一的线下政务服务机构，实行政务服务事项集中办理。
核对同一事项的多项行动记录
-/
def check_0935029951d5_23 : Rule :=
  ⟨"市、县人民政府应当", ["建立健全统一的线下政务服务机构", "实行政务服务事项集中办理"]⟩
theorem rule_0935029951d5_23 (e : Evidence) :
    (review check_0935029951d5_23 e = .supported ↔
      check_0935029951d5_23.actions ≠ [] ∧ e.scope check_0935029951d5_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0935029951d5_23.actions, e.action s = .yes) ∧
    (review check_0935029951d5_23 e = .gap ↔
      check_0935029951d5_23.actions ≠ [] ∧ e.scope check_0935029951d5_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0935029951d5_23.actions, e.action s = .no) :=
  outcomes check_0935029951d5_23 e
example : tests check_0935029951d5_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

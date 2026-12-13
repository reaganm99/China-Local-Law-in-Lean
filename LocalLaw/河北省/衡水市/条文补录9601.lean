import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十四条（节选）　市、县级人民政府应当建立与水资源条件相适应的农业生产布局，合理调整农作物种植结构。
核对同一事项的多项行动记录
-/
def check_3c866d3e024b_24 : Rule :=
  ⟨"市、县级人民政府应当", ["建立与水资源条件相适应的农业生产布局", "合理调整农作物种植结构"]⟩
theorem rule_3c866d3e024b_24 (e : Evidence) :
    (review check_3c866d3e024b_24 e = .supported ↔
      check_3c866d3e024b_24.actions ≠ [] ∧ e.scope check_3c866d3e024b_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c866d3e024b_24.actions, e.action s = .yes) ∧
    (review check_3c866d3e024b_24 e = .gap ↔
      check_3c866d3e024b_24.actions ≠ [] ∧ e.scope check_3c866d3e024b_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c866d3e024b_24.actions, e.action s = .no) :=
  outcomes check_3c866d3e024b_24 e
example : tests check_3c866d3e024b_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

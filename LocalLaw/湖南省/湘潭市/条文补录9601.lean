import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第十三条（节选）　车站、商场、广场、公园、集贸市场、酒店等公共场所，应当设置健康教育宣传栏，开展健康知识宣传。
核对同一事项的多项行动记录
-/
def check_5665a8b31a23_13 : Rule :=
  ⟨"车站、商场、广场、公园、集贸市场、酒店等公共场所，应当", ["设置健康教育宣传栏", "开展健康知识宣传"]⟩
theorem rule_5665a8b31a23_13 (e : Evidence) :
    (review check_5665a8b31a23_13 e = .supported ↔
      check_5665a8b31a23_13.actions ≠ [] ∧ e.scope check_5665a8b31a23_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5665a8b31a23_13.actions, e.action s = .yes) ∧
    (review check_5665a8b31a23_13 e = .gap ↔
      check_5665a8b31a23_13.actions ≠ [] ∧ e.scope check_5665a8b31a23_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5665a8b31a23_13.actions, e.action s = .no) :=
  outcomes check_5665a8b31a23_13 e
example : tests check_5665a8b31a23_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

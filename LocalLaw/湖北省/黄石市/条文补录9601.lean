import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五条（节选）　地方立法应当深入调查研究，广泛听取意见，保障人民通过多种途径参与立法活动。
核对同一事项的多项行动记录
-/
def check_f063caa8ad81_5 : Rule :=
  ⟨"地方立法应当", ["深入调查研究", "广泛听取意见", "保障人民通过多种途径参与立法活动"]⟩
theorem rule_f063caa8ad81_5 (e : Evidence) :
    (review check_f063caa8ad81_5 e = .supported ↔
      check_f063caa8ad81_5.actions ≠ [] ∧ e.scope check_f063caa8ad81_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f063caa8ad81_5.actions, e.action s = .yes) ∧
    (review check_f063caa8ad81_5 e = .gap ↔
      check_f063caa8ad81_5.actions ≠ [] ∧ e.scope check_f063caa8ad81_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f063caa8ad81_5.actions, e.action s = .no) :=
  outcomes check_f063caa8ad81_5 e
example : tests check_f063caa8ad81_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第三条（节选）　既有住宅加装电梯工作应当坚持党建引领、共同缔造，遵循业主自愿、社区协助、政府支持、多方参与的原则。
核对同一事项的多项行动记录
-/
def check_5f2d3d3fe0f5_3 : Rule :=
  ⟨"既有住宅加装电梯工作应当", ["坚持党建引领、共同缔造", "遵循业主自愿、社区协助、政府支持、多方参与的原则"]⟩
theorem rule_5f2d3d3fe0f5_3 (e : Evidence) :
    (review check_5f2d3d3fe0f5_3 e = .supported ↔
      check_5f2d3d3fe0f5_3.actions ≠ [] ∧ e.scope check_5f2d3d3fe0f5_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_5f2d3d3fe0f5_3.actions, e.action s = .yes) ∧
    (review check_5f2d3d3fe0f5_3 e = .gap ↔
      check_5f2d3d3fe0f5_3.actions ≠ [] ∧ e.scope check_5f2d3d3fe0f5_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_5f2d3d3fe0f5_3.actions, e.action s = .no) :=
  outcomes check_5f2d3d3fe0f5_3 e
example : tests check_5f2d3d3fe0f5_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

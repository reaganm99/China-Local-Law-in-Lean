import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府主导、社会参与、个人自律、奖惩并行的原则，发挥公民主体作用，建立共建、共治、共享的长效机制。
核对同一事项的多项行动记录
-/
def check_d5f9d5512713_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府主导、社会参与、个人自律、奖惩并行的原则", "发挥公民主体作用", "建立共建、共治、共享的长效机制"]⟩
theorem rule_d5f9d5512713_3 (e : Evidence) :
    (review check_d5f9d5512713_3 e = .supported ↔
      check_d5f9d5512713_3.actions ≠ [] ∧ e.scope check_d5f9d5512713_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d5f9d5512713_3.actions, e.action s = .yes) ∧
    (review check_d5f9d5512713_3 e = .gap ↔
      check_d5f9d5512713_3.actions ≠ [] ∧ e.scope check_d5f9d5512713_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d5f9d5512713_3.actions, e.action s = .no) :=
  outcomes check_d5f9d5512713_3 e
example : tests check_d5f9d5512713_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

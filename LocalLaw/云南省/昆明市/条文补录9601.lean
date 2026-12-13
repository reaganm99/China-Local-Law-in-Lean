import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《昆明市村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5e3132500
原文节选
第三条（节选）　在村务公开中应当坚持党的领导，遵循全面、真实、及时、规范的原则，实行全过程公开。
核对同一事项的多项行动记录
-/
def check_b486ba50a4e7_3 : Rule :=
  ⟨"在村务公开中应当", ["坚持党的领导", "遵循全面、真实、及时、规范的原则", "实行全过程公开"]⟩
theorem rule_b486ba50a4e7_3 (e : Evidence) :
    (review check_b486ba50a4e7_3 e = .supported ↔
      check_b486ba50a4e7_3.actions ≠ [] ∧ e.scope check_b486ba50a4e7_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b486ba50a4e7_3.actions, e.action s = .yes) ∧
    (review check_b486ba50a4e7_3 e = .gap ↔
      check_b486ba50a4e7_3.actions ≠ [] ∧ e.scope check_b486ba50a4e7_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b486ba50a4e7_3.actions, e.action s = .no) :=
  outcomes check_b486ba50a4e7_3 e
example : tests check_b486ba50a4e7_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

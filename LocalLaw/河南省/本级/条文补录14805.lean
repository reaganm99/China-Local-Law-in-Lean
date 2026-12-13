import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二条（节选）　保护未成年人，应当坚持最有利于未成年人的原则，依法保障未成年人的生存权、发展权、受保护权、参与权等权利。
核对同一事项的多项行动记录
-/
def check_fdb00678f43a_2 : Rule :=
  ⟨"保护未成年人，应当", ["坚持最有利于未成年人的原则", "依法保障未成年人的生存权、发展权、受保护权、参与权等权利"]⟩
theorem rule_fdb00678f43a_2 (e : Evidence) :
    (review check_fdb00678f43a_2 e = .supported ↔
      check_fdb00678f43a_2.actions ≠ [] ∧ e.scope check_fdb00678f43a_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fdb00678f43a_2.actions, e.action s = .yes) ∧
    (review check_fdb00678f43a_2 e = .gap ↔
      check_fdb00678f43a_2.actions ≠ [] ∧ e.scope check_fdb00678f43a_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fdb00678f43a_2.actions, e.action s = .no) :=
  outcomes check_fdb00678f43a_2 e
example : tests check_fdb00678f43a_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

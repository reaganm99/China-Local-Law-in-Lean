import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第十四条（节选）　优质化州柚生产基地应当设立保护标志，标明生产种类、认定单位、建设单位等，接受社会监督。
核对同一事项的多项行动记录
-/
def check_b07f33457eb2_14 : Rule :=
  ⟨"优质化州柚生产基地应当", ["设立保护标志", "标明生产种类、认定单位、建设单位等", "接受社会监督"]⟩
theorem rule_b07f33457eb2_14 (e : Evidence) :
    (review check_b07f33457eb2_14 e = .supported ↔
      check_b07f33457eb2_14.actions ≠ [] ∧ e.scope check_b07f33457eb2_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b07f33457eb2_14.actions, e.action s = .yes) ∧
    (review check_b07f33457eb2_14 e = .gap ↔
      check_b07f33457eb2_14.actions ≠ [] ∧ e.scope check_b07f33457eb2_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b07f33457eb2_14.actions, e.action s = .no) :=
  outcomes check_b07f33457eb2_14 e
example : tests check_b07f33457eb2_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

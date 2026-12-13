import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六条（节选）　地方立法应当坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_a4984693d1e8_6 : Rule :=
  ⟨"地方立法应当", ["坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_a4984693d1e8_6 (e : Evidence) :
    (review check_a4984693d1e8_6 e = .supported ↔
      check_a4984693d1e8_6.actions ≠ [] ∧ e.scope check_a4984693d1e8_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a4984693d1e8_6.actions, e.action s = .yes) ∧
    (review check_a4984693d1e8_6 e = .gap ↔
      check_a4984693d1e8_6.actions ≠ [] ∧ e.scope check_a4984693d1e8_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a4984693d1e8_6.actions, e.action s = .no) :=
  outcomes check_a4984693d1e8_6 e
example : tests check_a4984693d1e8_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《张掖市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
原文节选
第四条（节选）　地方立法应当坚持党的领导，坚持科学立法、民主立法和依法立法，坚持和发展全过程人民民主，坚持有特色、可操作，确保地方性法规立得住、行得通、真管用。
核对同一事项的多项行动记录
-/
def check_0c81645cd16c_4 : Rule :=
  ⟨"地方立法应当", ["坚持党的领导", "坚持科学立法、民主立法和依法立法", "坚持和发展全过程人民民主", "坚持有特色、可操作", "确保地方性法规立得住、行得通、真管用"]⟩
theorem rule_0c81645cd16c_4 (e : Evidence) :
    (review check_0c81645cd16c_4 e = .supported ↔
      check_0c81645cd16c_4.actions ≠ [] ∧ e.scope check_0c81645cd16c_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c81645cd16c_4.actions, e.action s = .yes) ∧
    (review check_0c81645cd16c_4 e = .gap ↔
      check_0c81645cd16c_4.actions ≠ [] ∧ e.scope check_0c81645cd16c_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c81645cd16c_4.actions, e.action s = .no) :=
  outcomes check_0c81645cd16c_4 e
example : tests check_0c81645cd16c_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

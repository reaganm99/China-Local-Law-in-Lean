import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
原文节选
第四条（节选）　自治州人民代表大会及其常务委员会立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。
核对同一事项的多项行动记录
-/
def check_1d541eeecafa_4 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会立法应当", ["坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", "完善立法制度", "健全立法机制", "推进科学立法、民主立法、依法立法"]⟩
theorem rule_1d541eeecafa_4 (e : Evidence) :
    (review check_1d541eeecafa_4 e = .supported ↔
      check_1d541eeecafa_4.actions ≠ [] ∧ e.scope check_1d541eeecafa_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1d541eeecafa_4.actions, e.action s = .yes) ∧
    (review check_1d541eeecafa_4 e = .gap ↔
      check_1d541eeecafa_4.actions ≠ [] ∧ e.scope check_1d541eeecafa_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1d541eeecafa_4.actions, e.action s = .no) :=
  outcomes check_1d541eeecafa_4 e
example : tests check_1d541eeecafa_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第五条（节选）　自治州立法应当坚持以人民为中心，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_995ca5643240_5 : Rule :=
  ⟨"自治州立法应当", ["坚持以人民为中心", "坚持和发展全过程人民民主", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_995ca5643240_5 (e : Evidence) :
    (review check_995ca5643240_5 e = .supported ↔
      check_995ca5643240_5.actions ≠ [] ∧ e.scope check_995ca5643240_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_995ca5643240_5.actions, e.action s = .yes) ∧
    (review check_995ca5643240_5 e = .gap ↔
      check_995ca5643240_5.actions ≠ [] ∧ e.scope check_995ca5643240_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_995ca5643240_5.actions, e.action s = .no) :=
  outcomes check_995ca5643240_5 e
example : tests check_995ca5643240_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
原文节选
第八条（节选）　自治州立法应当坚持党委领导、人大主导、政府依托、各方参与的立法工作格局，完善立法制度，健全立法机制，推进科学立法、民主立法、依法立法。
核对同一事项的多项行动记录
-/
def check_995ca5643240_8 : Rule :=
  ⟨"自治州立法应当", ["坚持党委领导、人大主导、政府依托、各方参与的立法工作格局", "完善立法制度", "健全立法机制", "推进科学立法、民主立法、依法立法"]⟩
theorem rule_995ca5643240_8 (e : Evidence) :
    (review check_995ca5643240_8 e = .supported ↔
      check_995ca5643240_8.actions ≠ [] ∧ e.scope check_995ca5643240_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_995ca5643240_8.actions, e.action s = .yes) ∧
    (review check_995ca5643240_8 e = .gap ↔
      check_995ca5643240_8.actions ≠ [] ∧ e.scope check_995ca5643240_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_995ca5643240_8.actions, e.action s = .no) :=
  outcomes check_995ca5643240_8 e
example : tests check_995ca5643240_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

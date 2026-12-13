import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第五条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_3ff67212623f_5 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_3ff67212623f_5 (e : Evidence) :
    (review check_3ff67212623f_5 e = .supported ↔
      check_3ff67212623f_5.actions ≠ [] ∧ e.scope check_3ff67212623f_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3ff67212623f_5.actions, e.action s = .yes) ∧
    (review check_3ff67212623f_5 e = .gap ↔
      check_3ff67212623f_5.actions ≠ [] ∧ e.scope check_3ff67212623f_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3ff67212623f_5.actions, e.action s = .no) :=
  outcomes check_3ff67212623f_5 e
example : tests check_3ff67212623f_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第七条（节选）　地方立法应当坚持民主立法，尊重和保障人权，保障和促进社会公平正义。
核对同一事项的多项行动记录
-/
def check_3ff67212623f_7 : Rule :=
  ⟨"地方立法应当", ["坚持民主立法", "尊重和保障人权", "保障和促进社会公平正义"]⟩
theorem rule_3ff67212623f_7 (e : Evidence) :
    (review check_3ff67212623f_7 e = .supported ↔
      check_3ff67212623f_7.actions ≠ [] ∧ e.scope check_3ff67212623f_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3ff67212623f_7.actions, e.action s = .yes) ∧
    (review check_3ff67212623f_7 e = .gap ↔
      check_3ff67212623f_7.actions ≠ [] ∧ e.scope check_3ff67212623f_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3ff67212623f_7.actions, e.action s = .no) :=
  outcomes check_3ff67212623f_7 e
example : tests check_3ff67212623f_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

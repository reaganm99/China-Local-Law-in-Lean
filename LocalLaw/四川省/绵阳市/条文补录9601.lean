import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第五条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_72594047bd5b_5 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_72594047bd5b_5 (e : Evidence) :
    (review check_72594047bd5b_5 e = .supported ↔
      check_72594047bd5b_5.actions ≠ [] ∧ e.scope check_72594047bd5b_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_72594047bd5b_5.actions, e.action s = .yes) ∧
    (review check_72594047bd5b_5 e = .gap ↔
      check_72594047bd5b_5.actions ≠ [] ∧ e.scope check_72594047bd5b_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_72594047bd5b_5.actions, e.action s = .no) :=
  outcomes check_72594047bd5b_5 e
example : tests check_72594047bd5b_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《绵阳市历史文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01904338f99249c2
原文节选
第三条（节选）　历史文化遗址保护应当遵循应保尽保、分级管理、传承发展、社会参与的原则，确保历史文化遗址的历史真实性、风貌完整性和文化延续性。
核对同一事项的多项行动记录
-/
def check_c2bddb678f07_3 : Rule :=
  ⟨"历史文化遗址保护应当", ["遵循应保尽保、分级管理、传承发展、社会参与的原则", "确保历史文化遗址的历史真实性、风貌完整性和文化延续性"]⟩
theorem rule_c2bddb678f07_3 (e : Evidence) :
    (review check_c2bddb678f07_3 e = .supported ↔
      check_c2bddb678f07_3.actions ≠ [] ∧ e.scope check_c2bddb678f07_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c2bddb678f07_3.actions, e.action s = .yes) ∧
    (review check_c2bddb678f07_3 e = .gap ↔
      check_c2bddb678f07_3.actions ≠ [] ∧ e.scope check_c2bddb678f07_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c2bddb678f07_3.actions, e.action s = .no) :=
  outcomes check_c2bddb678f07_3 e
example : tests check_c2bddb678f07_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

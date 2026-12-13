import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动本行政区域高质量发展，保障以中国式现代化全面推进中华民族伟大复兴。
核对同一事项的多项行动记录
-/
def check_11d725c005da_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动本行政区域高质量发展", "保障以中国式现代化全面推进中华民族伟大复兴"]⟩
theorem rule_11d725c005da_4 (e : Evidence) :
    (review check_11d725c005da_4 e = .supported ↔
      check_11d725c005da_4.actions ≠ [] ∧ e.scope check_11d725c005da_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_11d725c005da_4.actions, e.action s = .yes) ∧
    (review check_11d725c005da_4 e = .gap ↔
      check_11d725c005da_4.actions ≠ [] ∧ e.scope check_11d725c005da_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_11d725c005da_4.actions, e.action s = .no) :=
  outcomes check_11d725c005da_4 e
example : tests check_11d725c005da_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

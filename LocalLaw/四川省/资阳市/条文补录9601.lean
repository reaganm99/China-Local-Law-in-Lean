import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_463c8cd5aa99_5 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_463c8cd5aa99_5 (e : Evidence) :
    (review check_463c8cd5aa99_5 e = .supported ↔
      check_463c8cd5aa99_5.actions ≠ [] ∧ e.scope check_463c8cd5aa99_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_463c8cd5aa99_5.actions, e.action s = .yes) ∧
    (review check_463c8cd5aa99_5 e = .gap ↔
      check_463c8cd5aa99_5.actions ≠ [] ∧ e.scope check_463c8cd5aa99_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_463c8cd5aa99_5.actions, e.action s = .no) :=
  outcomes check_463c8cd5aa99_5 e
example : tests check_463c8cd5aa99_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第六条（节选）　道路临时停车泊位和政府投资的公共停车设施应当坚持公益性原则，实行政府定价和政府指导价分类收费。
核对同一事项的多项行动记录
-/
def check_be2d2b58c510_6 : Rule :=
  ⟨"道路临时停车泊位和政府投资的公共停车设施应当", ["坚持公益性原则", "实行政府定价和政府指导价分类收费"]⟩
theorem rule_be2d2b58c510_6 (e : Evidence) :
    (review check_be2d2b58c510_6 e = .supported ↔
      check_be2d2b58c510_6.actions ≠ [] ∧ e.scope check_be2d2b58c510_6.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_be2d2b58c510_6.actions, e.action s = .yes) ∧
    (review check_be2d2b58c510_6 e = .gap ↔
      check_be2d2b58c510_6.actions ≠ [] ∧ e.scope check_be2d2b58c510_6.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_be2d2b58c510_6.actions, e.action s = .no) :=
  outcomes check_be2d2b58c510_6 e
example : tests check_be2d2b58c510_6 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

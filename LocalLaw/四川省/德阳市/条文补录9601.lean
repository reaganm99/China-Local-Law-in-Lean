import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_bf0f55f0c6b3_4 : Rule :=
  ⟨"地方立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_bf0f55f0c6b3_4 (e : Evidence) :
    (review check_bf0f55f0c6b3_4 e = .supported ↔
      check_bf0f55f0c6b3_4.actions ≠ [] ∧ e.scope check_bf0f55f0c6b3_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bf0f55f0c6b3_4.actions, e.action s = .yes) ∧
    (review check_bf0f55f0c6b3_4 e = .gap ↔
      check_bf0f55f0c6b3_4.actions ≠ [] ∧ e.scope check_bf0f55f0c6b3_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bf0f55f0c6b3_4.actions, e.action s = .no) :=
  outcomes check_bf0f55f0c6b3_4 e
example : tests check_bf0f55f0c6b3_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第三条（节选）　孝文化资源保护传承应当弘扬社会主义核心价值观，坚持保护传承有机统一，推动孝文化创造性转化、创新性发展。
核对同一事项的多项行动记录
-/
def check_14dd5fec70dc_3 : Rule :=
  ⟨"孝文化资源保护传承应当", ["弘扬社会主义核心价值观", "坚持保护传承有机统一", "推动孝文化创造性转化、创新性发展"]⟩
theorem rule_14dd5fec70dc_3 (e : Evidence) :
    (review check_14dd5fec70dc_3 e = .supported ↔
      check_14dd5fec70dc_3.actions ≠ [] ∧ e.scope check_14dd5fec70dc_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_14dd5fec70dc_3.actions, e.action s = .yes) ∧
    (review check_14dd5fec70dc_3 e = .gap ↔
      check_14dd5fec70dc_3.actions ≠ [] ∧ e.scope check_14dd5fec70dc_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_14dd5fec70dc_3.actions, e.action s = .no) :=
  outcomes check_14dd5fec70dc_3 e
example : tests check_14dd5fec70dc_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

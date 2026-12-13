import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展。
核对同一事项的多项行动记录
-/
def check_0c4bde179be1_4 : Rule :=
  ⟨"立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动高质量发展"]⟩
theorem rule_0c4bde179be1_4 (e : Evidence) :
    (review check_0c4bde179be1_4 e = .supported ↔
      check_0c4bde179be1_4.actions ≠ [] ∧ e.scope check_0c4bde179be1_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c4bde179be1_4.actions, e.action s = .yes) ∧
    (review check_0c4bde179be1_4 e = .gap ↔
      check_0c4bde179be1_4.actions ≠ [] ∧ e.scope check_0c4bde179be1_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c4bde179be1_4.actions, e.action s = .no) :=
  outcomes check_0c4bde179be1_4 e
example : tests check_0c4bde179be1_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

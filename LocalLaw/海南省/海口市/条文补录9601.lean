import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《海口市革命历史文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665add2053d7a
原文节选
第二十二条（节选）　在宣传教育、展览展示、创作传播、旅游介绍等活动中，对涉及革命历史文化以及革命历史文化遗存的内容和讲解词等应当尊重历史，确保准确、完整、权威。
核对同一事项的多项行动记录
-/
def check_b695aa2c037e_22 : Rule :=
  ⟨"在宣传教育、展览展示、创作传播、旅游介绍等活动中，对涉及革命历史文化以及革命历史文化遗存的内容和讲解词等应当", ["尊重历史", "确保准确、完整、权威"]⟩
theorem rule_b695aa2c037e_22 (e : Evidence) :
    (review check_b695aa2c037e_22 e = .supported ↔
      check_b695aa2c037e_22.actions ≠ [] ∧ e.scope check_b695aa2c037e_22.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b695aa2c037e_22.actions, e.action s = .yes) ∧
    (review check_b695aa2c037e_22 e = .gap ↔
      check_b695aa2c037e_22.actions ≠ [] ∧ e.scope check_b695aa2c037e_22.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b695aa2c037e_22.actions, e.action s = .no) :=
  outcomes check_b695aa2c037e_22 e
example : tests check_b695aa2c037e_22 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

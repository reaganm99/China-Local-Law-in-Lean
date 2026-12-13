import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《哈尔滨市冰雪运动及冰雪运动产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85bce1ac3872
原文节选
第四条（节选）　冰雪运动及冰雪运动产业的发展促进应当坚持中国共产党的领导，培育和践行社会主义核心价值观，遵循政府主导、社会参与、市场引领、科技赋能、融合发展的原则。
核对同一事项的多项行动记录
-/
def check_f34730251f66_4 : Rule :=
  ⟨"冰雪运动及冰雪运动产业的发展促进应当", ["坚持中国共产党的领导", "培育和践行社会主义核心价值观", "遵循政府主导、社会参与、市场引领、科技赋能、融合发展的原则"]⟩
theorem rule_f34730251f66_4 (e : Evidence) :
    (review check_f34730251f66_4 e = .supported ↔
      check_f34730251f66_4.actions ≠ [] ∧ e.scope check_f34730251f66_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f34730251f66_4.actions, e.action s = .yes) ∧
    (review check_f34730251f66_4 e = .gap ↔
      check_f34730251f66_4.actions ≠ [] ∧ e.scope check_f34730251f66_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f34730251f66_4.actions, e.action s = .no) :=
  outcomes check_f34730251f66_4 e
example : tests check_f34730251f66_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

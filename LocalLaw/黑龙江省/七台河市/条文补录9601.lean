import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《七台河市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164ac50a6846d0b
原文节选
第四条（节选）　公园的建设和管理应当突出公益性，坚持政府主导、科学规划、规范服务、公众参与、社会监督的原则。
核对同一事项的多项行动记录
-/
def check_8541475737e4_4 : Rule :=
  ⟨"公园的建设和管理应当", ["突出公益性", "坚持政府主导、科学规划、规范服务、公众参与、社会监督的原则"]⟩
theorem rule_8541475737e4_4 (e : Evidence) :
    (review check_8541475737e4_4 e = .supported ↔
      check_8541475737e4_4.actions ≠ [] ∧ e.scope check_8541475737e4_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_8541475737e4_4.actions, e.action s = .yes) ∧
    (review check_8541475737e4_4 e = .gap ↔
      check_8541475737e4_4.actions ≠ [] ∧ e.scope check_8541475737e4_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_8541475737e4_4.actions, e.action s = .no) :=
  outcomes check_8541475737e4_4 e
example : tests check_8541475737e4_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

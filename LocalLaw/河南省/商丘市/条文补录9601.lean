import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《商丘市农田机井沟渠管护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
原文节选
第三条（节选）　农田机井沟渠管护应当坚持政府主导、部门协作、农民参与、社会支持的原则，明确管护主体，制定管护制度，落实管护责任，保证农田机井沟渠正常使用。
核对同一事项的多项行动记录
-/
def check_436f31576348_3 : Rule :=
  ⟨"农田机井沟渠管护应当", ["坚持政府主导、部门协作、农民参与、社会支持的原则", "明确管护主体", "制定管护制度", "落实管护责任", "保证农田机井沟渠正常使用"]⟩
theorem rule_436f31576348_3 (e : Evidence) :
    (review check_436f31576348_3 e = .supported ↔
      check_436f31576348_3.actions ≠ [] ∧ e.scope check_436f31576348_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_436f31576348_3.actions, e.action s = .yes) ∧
    (review check_436f31576348_3 e = .gap ↔
      check_436f31576348_3.actions ≠ [] ∧ e.scope check_436f31576348_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_436f31576348_3.actions, e.action s = .no) :=
  outcomes check_436f31576348_3 e
example : tests check_436f31576348_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第三条（节选）　文明城市建设推进工作应当坚持党委领导、政府主导、部门负责、社会参与的原则，完善共建、共治、共享的长效机制，建设崇德向善、文化厚重、和谐宜居、人民满意的城市。
核对同一事项的多项行动记录
-/
def check_1e87e22ea954_3 : Rule :=
  ⟨"文明城市建设推进工作应当", ["坚持党委领导、政府主导、部门负责、社会参与的原则", "完善共建、共治、共享的长效机制", "建设崇德向善、文化厚重、和谐宜居、人民满意的城市"]⟩
theorem rule_1e87e22ea954_3 (e : Evidence) :
    (review check_1e87e22ea954_3 e = .supported ↔
      check_1e87e22ea954_3.actions ≠ [] ∧ e.scope check_1e87e22ea954_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1e87e22ea954_3.actions, e.action s = .yes) ∧
    (review check_1e87e22ea954_3 e = .gap ↔
      check_1e87e22ea954_3.actions ≠ [] ∧ e.scope check_1e87e22ea954_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1e87e22ea954_3.actions, e.action s = .no) :=
  outcomes check_1e87e22ea954_3 e
example : tests check_1e87e22ea954_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十三条（节选）　交通运输主管部门依法进行水路交通监督检查时，被检查者应当接受监督检查，如实提供有关情况和资料。
核对同一事项的多项行动记录
-/
def check_6a6d80b280cc_43 : Rule :=
  ⟨"交通运输主管部门依法进行水路交通监督检查时，被检查者应当", ["接受监督检查", "如实提供有关情况和资料"]⟩
theorem rule_6a6d80b280cc_43 (e : Evidence) :
    (review check_6a6d80b280cc_43 e = .supported ↔
      check_6a6d80b280cc_43.actions ≠ [] ∧ e.scope check_6a6d80b280cc_43.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6a6d80b280cc_43.actions, e.action s = .yes) ∧
    (review check_6a6d80b280cc_43 e = .gap ↔
      check_6a6d80b280cc_43.actions ≠ [] ∧ e.scope check_6a6d80b280cc_43.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6a6d80b280cc_43.actions, e.action s = .no) :=
  outcomes check_6a6d80b280cc_43 e
example : tests check_6a6d80b280cc_43 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

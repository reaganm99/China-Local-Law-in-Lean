import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《黑河市网格化管理服务条例》
https://flk.npc.gov.cn/detail?id=ff80818188321c0a01885623ccf45cda
原文节选
第三条（节选）　网格化管理服务应当坚持以人民为中心，遵循党委领导、政府主导、部门联动、各方参与的原则，构建共建共治共享基层治理格局。
核对同一事项的多项行动记录
-/
def check_0b076f2f1946_3 : Rule :=
  ⟨"网格化管理服务应当", ["坚持以人民为中心", "遵循党委领导、政府主导、部门联动、各方参与的原则", "构建共建共治共享基层治理格局"]⟩
theorem rule_0b076f2f1946_3 (e : Evidence) :
    (review check_0b076f2f1946_3 e = .supported ↔
      check_0b076f2f1946_3.actions ≠ [] ∧ e.scope check_0b076f2f1946_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0b076f2f1946_3.actions, e.action s = .yes) ∧
    (review check_0b076f2f1946_3 e = .gap ↔
      check_0b076f2f1946_3.actions ≠ [] ∧ e.scope check_0b076f2f1946_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0b076f2f1946_3.actions, e.action s = .no) :=
  outcomes check_0b076f2f1946_3 e
example : tests check_0b076f2f1946_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

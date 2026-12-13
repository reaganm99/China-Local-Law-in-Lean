import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第四条（节选）　制定法规应当坚持科学立法、民主立法、依法立法，坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局。
核对同一事项的多项行动记录
-/
def check_4bf95396d49a_4 : Rule :=
  ⟨"制定法规应当", ["坚持科学立法、民主立法、依法立法", "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局"]⟩
theorem rule_4bf95396d49a_4 (e : Evidence) :
    (review check_4bf95396d49a_4 e = .supported ↔
      check_4bf95396d49a_4.actions ≠ [] ∧ e.scope check_4bf95396d49a_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4bf95396d49a_4.actions, e.action s = .yes) ∧
    (review check_4bf95396d49a_4 e = .gap ↔
      check_4bf95396d49a_4.actions ≠ [] ∧ e.scope check_4bf95396d49a_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4bf95396d49a_4.actions, e.action s = .no) :=
  outcomes check_4bf95396d49a_4 e
example : tests check_4bf95396d49a_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement
